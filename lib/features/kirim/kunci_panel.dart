import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../domain/errors.dart';
import '../../domain/models.dart';
import '../../shared/format_id.dart';
import '../../shared/widgets.dart';
import '../../services/timesheet_service.dart';

/// Alur kirim PRD backend 10.6: kunci + bekukan snapshot dulu, buat berkas,
/// buka menu bagikan, baru tanya "sudah terkirim". Menu bagikan tidak pernah
/// mengubah status sendiri.

Future<void> tampilkanPanelKunci(BuildContext context, WidgetRef ref, MonthKey bulan) async {
  final svc = ref.read(timesheetServiceProvider);
  final panel = await svc.siapkanPanelKunci(bulan);
  if (!context.mounted) return;
  if (panel.jumlahAktivitas == 0) {
    await _info(context, 'Belum ada kegiatan', 'Isi minimal satu kegiatan bulan ini sebelum dikunci.');
    return;
  }
  if (panel.kolomKosong.isNotEmpty) {
    await _info(context, 'Lengkapi profil dulu',
        'Isi dulu: ${panel.kolomKosong.join(', ')}. Buka tab Profil untuk melengkapinya.');
    return;
  }
  if (!context.mounted) return;
  final pilihan = await showModalBottomSheet<(bool, bool)>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _PanelKunci(panel: panel, namaBulan: '${namaBulan(bulan.bulan)} ${bulan.tahun}'),
  );
  if (pilihan == null || !context.mounted) return;
  await _kunciDanBagikan(context, ref, bulan, pdf: pilihan.$1, xlsx: pilihan.$2);
}

/// Bagikan lagi: bulan sudah terkunci/siap kirim, berkas dibuat ulang lalu dibagikan.
Future<void> bagikanLagi(BuildContext context, WidgetRef ref, MonthKey bulan) async {
  final pilihan = await showModalBottomSheet<(bool, bool)>(
    context: context,
    builder: (_) => const _PilihBerkas(),
  );
  if (pilihan == null || !context.mounted) return;
  final r = await ref.read(exportServiceProvider).buatBerkasBulan(bulan, pdf: pilihan.$1, xlsx: pilihan.$2);
  switch (r) {
    case Ok(:final nilai):
      await _bagikan(context, ref, bulan, nilai, pdf: pilihan.$1, xlsx: pilihan.$2);
    case Err(:final galat):
      if (context.mounted) await _info(context, 'Berkas gagal dibuat', galat.pesan);
  }
}

/// Pengguna menyatakan sudah mengirim berkas sendiri.
Future<void> tandaiTerkirim(BuildContext context, WidgetRef ref, MonthKey bulan) async {
  final ya = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Sudah dikirim?'),
      content: const Text('Status berubah jadi Terkirim dan bulan ini tetap terkunci.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Belum')),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Ya, sudah')),
      ],
    ),
  );
  if (ya != true || !context.mounted) return;
  _tanggapi(context, ref, await ref.read(timesheetServiceProvider).konfirmasiTerkirim(bulan, sudahTerkirim: true));
}

/// Buka kembali bulan Terkirim menjadi Draf (revisi naik).
Future<void> bukaKembaliBulan(BuildContext context, WidgetRef ref, MonthKey bulan) async {
  final ya = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Buka kembali bulan ini?'),
      content: const Text('Bulan kembali Draf, revisi naik satu. Berkas yang sudah dibagikan tidak berubah.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Buka kembali')),
      ],
    ),
  );
  if (ya != true || !context.mounted) return;
  _tanggapi(context, ref, await ref.read(timesheetServiceProvider).bukaKembali(bulan));
}

Future<void> _kunciDanBagikan(BuildContext context, WidgetRef ref, MonthKey bulan,
    {required bool pdf, required bool xlsx}) async {
  final svc = ref.read(timesheetServiceProvider);
  final kunci = await svc.kunciBulan(bulan);
  switch (kunci) {
    case Err(:final galat):
      if (context.mounted) await _info(context, 'Bulan belum terkunci', galat.pesan);
      return;
    case Ok():
      break;
  }
  ref.read(versiDataProvider.notifier).state++;
  if (!context.mounted) return;
  final berkas = await ref.read(exportServiceProvider).buatBerkasBulan(bulan, pdf: pdf, xlsx: xlsx);
  switch (berkas) {
    case Err(:final galat):
      // Bulan tetap terkunci; pengguna boleh coba bagikan lagi (PRD backend 10.6).
      if (context.mounted) {
        await _info(context, 'Berkas gagal dibuat',
            '${galat.pesan}\n\nBulan sudah terkunci dan data aman. Pakai "Bagikan lagi" untuk mencoba ulang.');
      }
    case Ok(:final nilai):
      await _bagikan(context, ref, bulan, nilai, pdf: pdf, xlsx: xlsx);
  }
}

Future<void> _bagikan(BuildContext context, WidgetRef ref, MonthKey bulan, List<File> berkas,
    {required bool pdf, required bool xlsx}) async {
  await ref.read(shareFilesProvider)(berkas, 'Timesheet ${namaBulan(bulan.bulan)} ${bulan.tahun}');
  await ref.read(timesheetServiceProvider).catatDibagikan(bulan, pdf: pdf, xlsx: xlsx);
  if (!context.mounted) return;
  final sudah = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Sudah terkirim?'),
      content: const Text('Tandai Terkirim setelah berkas benar-benar dikirim ke pimpinan.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Nanti')),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Sudah terkirim')),
      ],
    ),
  );
  if (sudah == null || !context.mounted) return;
  final r = await ref.read(timesheetServiceProvider).konfirmasiTerkirim(bulan, sudahTerkirim: sudah);
  if (!context.mounted) return;
  if (r is Err) {
    await _info(context, 'Status belum berubah', r.galat!.pesan);
  } else {
    toastOk(context, sudah ? 'Ditandai Terkirim' : 'Disimpan sebagai Siap kirim');
  }
}

void _tanggapi(BuildContext context, WidgetRef ref, Result<Bulan> r) {
  switch (r) {
    case Ok():
      ref.read(versiDataProvider.notifier).state++;
      toastOk(context, 'Status diperbarui');
    case Err(:final galat):
      toastOk(context, galat.pesan);
  }
}

Future<void> _info(BuildContext context, String judul, String isi) => showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(judul),
        content: Text(isi),
        actions: [FilledButton(onPressed: () => Navigator.pop(c), child: const Text('Mengerti'))],
      ),
    );

class _PanelKunci extends StatefulWidget {
  final PanelKunci panel;
  final String namaBulan;

  const _PanelKunci({required this.panel, required this.namaBulan});

  @override
  State<_PanelKunci> createState() => _PanelKunciState();
}

class _PanelKunciState extends State<_PanelKunci> {
  bool _pdf = true;
  bool _xlsx = true;

  @override
  Widget build(BuildContext context) {
    final p = widget.panel;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Kunci ${widget.namaBulan}?',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${p.jumlahAktivitas} kegiatan · ${formatDurasiMenit(p.totalMenit)}',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(
                'Lapangan ${p.hariLapangan} hari · Kantor ${p.hariKantor} hari\n'
                'Cuti ${p.hariCuti} · Izin ${p.hariIzin} · Sakit ${p.hariSakit}',
                style: const TextStyle(fontSize: 14)),
            if (p.jumlahTanpaJam > 0) ...[
              const SizedBox(height: 4),
              Text('${p.jumlahTanpaJam} kegiatan tanpa jam — akan tercatat 0 menit.',
                  style: const TextStyle(fontSize: 13)),
            ],
            const SizedBox(height: 10),
            const Text('Berkas yang dibuat:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            CheckboxListTile(
              value: _pdf,
              onChanged: (v) => setState(() => _pdf = v ?? _pdf),
              title: const Text('PDF'),
              dense: true,
              contentPadding: EdgeInsets.zero,
            ),
            CheckboxListTile(
              value: _xlsx,
              onChanged: (v) => setState(() => _xlsx = v ?? _xlsx),
              title: const Text('Excel'),
              dense: true,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 4),
            const Text('Setelah dikunci, bulan ini tidak bisa diubah sampai dibuka kembali.',
                style: TextStyle(fontSize: 12)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: (!_pdf && !_xlsx) ? null : () => Navigator.pop(context, (_pdf, _xlsx)),
                    child: const Text('Kunci & kirim'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PilihBerkas extends StatefulWidget {
  const _PilihBerkas();

  @override
  State<_PilihBerkas> createState() => _PilihBerkasState();
}

class _PilihBerkasState extends State<_PilihBerkas> {
  bool _pdf = true;
  bool _xlsx = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Bagikan lagi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            CheckboxListTile(
              value: _pdf,
              onChanged: (v) => setState(() => _pdf = v ?? _pdf),
              title: const Text('PDF'),
              dense: true,
              contentPadding: EdgeInsets.zero,
            ),
            CheckboxListTile(
              value: _xlsx,
              onChanged: (v) => setState(() => _xlsx = v ?? _xlsx),
              title: const Text('Excel'),
              dense: true,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: (!_pdf && !_xlsx) ? null : () => Navigator.pop(context, (_pdf, _xlsx)),
              child: const Text('Buat berkas & bagikan'),
            ),
          ],
        ),
      ),
    );
  }
}
