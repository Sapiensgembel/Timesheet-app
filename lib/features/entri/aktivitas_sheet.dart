import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../app/providers.dart';
import '../../domain/errors.dart';
import '../../domain/models.dart';
import '../../domain/validation.dart';
import '../../shared/format_id.dart';
import '../../shared/widgets.dart';

/// Lembar tambah/ubah aktivitas (PRD UI/UX 9.2).
/// Satu pesan galat utama pada satu waktu; Simpan selalu bisa ditekan pada Draf.
Future<void> tampilkanLembarAktivitas(
  BuildContext context, {
  required MonthKey bulan,
  Entri? entri,
  DateTime? tanggalAwal,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => ProviderScope(
      overrides: [
        _entriProvider.overrideWith((ref) => _AktivitasNotifier(_aktivitasStateAwal(entri, tanggalAwal, bulan))),
      ],
      child: const _LembarAktivitas(),
    ),
  );
}

final _entriProvider =
    StateNotifierProvider<_AktivitasNotifier, _AktivitasState>((ref) => throw UnimplementedError());

_AktivitasState _aktivitasStateAwal(Entri? entri, DateTime? tanggalAwal, MonthKey bulan) {
  if (entri != null) {
    return _AktivitasState(
      entri: entri,
      tanggal: entri.tanggal,
      uraian: entri.uraian,
      kategori: entri.kategori,
      lokasi: entri.lokasi,
      mulai: entri.mulaiMenit,
      selesai: entri.selesaiMenit,
    );
  }
  final berjalan = DateTime.now();
  final dalamBulan = bulan.contains(berjalan);
  return _AktivitasState(
    tanggal: tanggalAwal ??
        (dalamBulan ? berjalan : DateTime(bulan.tahun, bulan.bulan, 1)),
  );
}

class _AktivitasState {
  final Entri? entri;
  final DateTime tanggal;
  final String uraian;
  final KategoriEntri kategori;
  final String lokasi;
  final int? mulai;
  final int? selesai;
  final String galat;
  final bool menyimpan;

  const _AktivitasState({
    this.entri,
    required this.tanggal,
    this.uraian = '',
    this.kategori = KategoriEntri.kantor,
    this.lokasi = '',
    this.mulai,
    this.selesai,
    this.galat = '',
    this.menyimpan = false,
  });

  _AktivitasState salin({
    DateTime? tanggal,
    String? uraian,
    KategoriEntri? kategori,
    String? lokasi,
    int? mulai,
    bool mulaiNull = false,
    int? selesai,
    bool selesaiNull = false,
    String? galat,
    bool? menyimpan,
  }) =>
      _AktivitasState(
        entri: entri,
        tanggal: tanggal ?? this.tanggal,
        uraian: uraian ?? this.uraian,
        kategori: kategori ?? this.kategori,
        lokasi: lokasi ?? this.lokasi,
        mulai: mulaiNull ? null : (mulai ?? this.mulai),
        selesai: selesaiNull ? null : (selesai ?? this.selesai),
        galat: galat ?? '',
        menyimpan: menyimpan ?? this.menyimpan,
      );
}

class _AktivitasNotifier extends StateNotifier<_AktivitasState> {
  _AktivitasNotifier(_AktivitasState awal) : super(awal);
  void ubah(_AktivitasState s) => state = s;
}

class _LembarAktivitas extends ConsumerStatefulWidget {
  const _LembarAktivitas();

  @override
  ConsumerState<_LembarAktivitas> createState() => _LembarAktivitasState();
}

class _LembarAktivitasState extends ConsumerState<_LembarAktivitas> {
  bool _konfirmasiHapus = false;

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(_entriProvider);
    final notifier = ref.read(_entriProvider.notifier);
    final bulan = MonthKey(s.tanggal.year, s.tanggal.month);
    final durasi = (s.mulai != null && s.selesai != null)
        ? formatDurasiMenit(s.selesai! - s.mulai!)
        : null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(s.entri == null ? 'Tambah aktivitas' : 'Ubah aktivitas',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            // Tanggal: hanya dalam bulan terpilih.
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Tanggal'),
              subtitle: Text(formatTanggalPanjang(s.tanggal)),
              onTap: () async {
                final pilih = await showDatePicker(
                  context: context,
                  initialDate: s.tanggal,
                  firstDate: bulan.tanggalAwal,
                  lastDate: DateTime(bulan.tahun, bulan.bulan, bulan.jumlahHari),
                );
                if (pilih != null) notifier.ubah(s.salin(tanggal: pilih));
              },
            ),
            TextField(
              maxLines: 3,
              maxLength: batasUraian,
              controller: TextEditingController(text: s.uraian)
                ..selection = TextSelection.collapsed(offset: s.uraian.length),
              decoration: const InputDecoration(
                  labelText: 'Uraian aktivitas', hintText: 'Apa yang dikerjakan?'),
              onChanged: (v) => notifier.ubah(s.salin(uraian: v)),
            ),
            const SizedBox(height: 8),
            SegmentedButton<KategoriEntri>(
              segments: const [
                ButtonSegment(value: KategoriEntri.kantor, label: Text('Kantor')),
                ButtonSegment(value: KategoriEntri.lapangan, label: Text('Lapangan')),
              ],
              selected: {s.kategori},
              onSelectionChanged: (p) => notifier.ubah(s.salin(kategori: p.first)),
            ),
            const SizedBox(height: 8),
            TextField(
              maxLength: batasLokasi,
              controller: TextEditingController(text: s.lokasi)
                ..selection = TextSelection.collapsed(offset: s.lokasi.length),
              decoration: const InputDecoration(
                  labelText: 'Lokasi', hintText: 'Contoh: Dusun Lembang Loe'),
              onChanged: (v) => notifier.ubah(s.salin(lokasi: v)),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _pilihJam(context, 'Jam mulai', s.mulai, (menit) {
                    notifier.ubah(s.salin(mulai: menit));
                  }, () => notifier.ubah(s.salin(mulaiNull: true))),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _pilihJam(context, 'Jam selesai', s.selesai, (menit) {
                    notifier.ubah(s.salin(selesai: menit));
                  }, () => notifier.ubah(s.salin(selesaiNull: true))),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Durasi: ${durasi ?? '—'}',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            if (s.galat.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(s.galat, style: const TextStyle(color: Color(0xFFD64A3B))),
            ],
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
                    onPressed: s.menyimpan ? null : () => _simpan(context, ref, s),
                    child: s.menyimpan
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Simpan'),
                  ),
                ),
              ],
            ),
            if (s.entri != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => _hapus(context, ref, s),
                child: Text(
                  _konfirmasiHapus ? 'Ketuk sekali lagi untuk menghapus' : 'Hapus aktivitas',
                  style: const TextStyle(color: Color(0xFFD64A3B)),
                ),
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Future<void> _simpan(BuildContext context, WidgetRef ref, _AktivitasState s) async {
    final notifier = ref.read(_entriProvider.notifier);
    final svc = ref.read(timesheetServiceProvider);
    final bulan = MonthKey(s.tanggal.year, s.tanggal.month);
    notifier.ubah(s.salin(menyimpan: true));
    final r = s.entri == null
        ? await svc.tambahAktivitas(
            bulan: bulan,
            tanggal: s.tanggal,
            uraian: s.uraian,
            kategori: s.kategori,
            lokasi: s.lokasi,
            mulaiMenit: s.mulai,
            selesaiMenit: s.selesai,
          )
        : await svc.ubahAktivitas(
            s.entri!.id,
            uraian: s.uraian,
            kategori: s.kategori,
            lokasi: s.lokasi,
            mulaiMenit: s.mulai,
            selesaiMenit: s.selesai,
            hapusJam: s.mulai == null,
          );
    if (!mounted) return;
    switch (r) {
      case Ok<Entri>():
      case Ok<void>():
        ref.read(versiDataProvider.notifier).state++;
        Navigator.pop(context);
        toastOk(context, s.entri == null ? 'Aktivitas ditambahkan' : 'Aktivitas diperbarui');
      case Err(:final galat):
        notifier.ubah(s.salin(galat: galat.pesan, menyimpan: false));
    }
  }

  Future<void> _hapus(BuildContext context, WidgetRef ref, _AktivitasState s) async {
    if (!_konfirmasiHapus) {
      setState(() => _konfirmasiHapus = true);
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted) setState(() => _konfirmasiHapus = false);
      });
      return;
    }
    final r = await ref.read(timesheetServiceProvider).hapusAktivitas(s.entri!.id);
    if (!context.mounted) return;
    switch (r) {
      case Ok<void>():
        ref.read(versiDataProvider.notifier).state++;
        Navigator.pop(context);
        toastOk(context, 'Aktivitas dihapus');
      case Err(:final galat):
        ref.read(_entriProvider.notifier).ubah(s.salin(galat: galat.pesan));
    }
  }

  Widget _pilihJam(BuildContext context, String label, int? menit, ValueChanged<int> onPilih,
      VoidCallback onHapus) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label),
          subtitle: Text(menit == null ? '—' : formatJamMenit(menit)),
          onTap: () async {
            final t = await showTimePicker(
              context: context,
              initialTime: TimeOfDay(hour: (menit ?? 540) ~/ 60, minute: (menit ?? 540) % 60),
            );
            if (t != null) onPilih(t.hour * 60 + t.minute);
          },
        ),
        if (menit != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(onPressed: onHapus, child: const Text('Hapus jam')),
          ),
      ],
    );
  }
}
