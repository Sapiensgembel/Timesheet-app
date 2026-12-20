import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../domain/models.dart';
import '../../shared/format_id.dart';
import '../../shared/widgets.dart';
import '../entri/aktivitas_sheet.dart';
import '../entri/ketidakhadiran_sheet.dart';
import '../kirim/kunci_panel.dart';

/// Beranda: ringkasan bulan, daftar kegiatan, tombol kunci/kirim menurut status.
class BerandaPage extends ConsumerWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bulan = ref.watch(bulanTerpilihProvider);
    final async = ref.watch(ringkasanBulanProvider(bulan));
    final filter = ref.watch(filterProvider);

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Data belum bisa dibaca.\n$e')),
      data: (r) {
        final status = r.bulan?.status ?? StatusBulan.draf;
        final daftar = r.entri.where((e) => _cocok(e, filter)).toList();
        return ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 96),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text('Timesheet kamu',
                      style: TextStyle(
                          fontSize: 28, fontWeight: FontWeight.w800, color: WarnaBalang.putih)),
                ),
                ChipStatus(_labelStatus(status)),
              ],
            ),
            const SizedBox(height: 10),
            PemilihBulan(
              bulan: bulan,
              onUbah: (b) => ref.read(bulanTerpilihProvider.notifier).state = b,
            ),
            const SizedBox(height: 14),
            _Ringkasan(rekap: r.rekap),
            const SizedBox(height: 14),
            _Aksi(status: status, bulan: bulan),
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final f in FilterEntri.values) ...[
                    ChoiceChip(
                      label: Text(_labelFilter(f)),
                      selected: filter == f,
                      onSelected: (_) => ref.read(filterProvider.notifier).state = f,
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (daftar.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: Text(
                  'Belum ada kegiatan bulan ini. Ketuk tombol + untuk menambah.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: WarnaBalang.putih.withValues(alpha: 0.85)),
                ),
              )
            else
              for (final e in daftar)
                KartuEntri(
                  e,
                  onKetuk: status == StatusBulan.draf
                      ? () => e.jenisEntri == JenisEntri.ketidakhadiran
                          ? tampilkanLembarKetidakhadiran(context, bulan: bulan, entri: e)
                          : tampilkanLembarAktivitas(context, bulan: bulan, entri: e)
                      : () => toastOk(context, 'Bulan terkunci. Buka kembali untuk mengubah.'),
                ),
          ],
        );
      },
    );
  }

  bool _cocok(Entri e, FilterEntri f) => switch (f) {
        FilterEntri.semua => true,
        FilterEntri.kantor => e.kategori == KategoriEntri.kantor,
        FilterEntri.lapangan => e.kategori == KategoriEntri.lapangan,
        FilterEntri.ketidakhadiran => e.jenisEntri == JenisEntri.ketidakhadiran,
      };

  String _labelFilter(FilterEntri f) => switch (f) {
        FilterEntri.semua => 'Semua',
        FilterEntri.kantor => 'Kantor',
        FilterEntri.lapangan => 'Lapangan',
        FilterEntri.ketidakhadiran => 'Cuti/Izin/Sakit',
      };
}

String _labelStatus(StatusBulan s) => switch (s) {
      StatusBulan.draf => 'Draf',
      StatusBulan.siapKirim => 'Siap kirim',
      StatusBulan.terkirim => 'Terkirim',
    };

class _Ringkasan extends StatelessWidget {
  final RekapBulan rekap;

  const _Ringkasan({required this.rekap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: WarnaBalang.glassTebal,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(formatDurasiMenit(rekap.totalMenit),
              style: const TextStyle(
                  fontSize: 26, fontWeight: FontWeight.w800, color: WarnaBalang.cyanGelap)),
          Text('${rekap.hariKerja} hari kerja · ${rekap.jumlahAktivitas} kegiatan',
              style: const TextStyle(fontSize: 13, color: WarnaBalang.cyanGelap)),
          const SizedBox(height: 8),
          Text(
            'Lapangan ${rekap.hariLapangan} · Kantor ${rekap.hariKantor} · '
            'Cuti ${rekap.hariCuti} · Izin ${rekap.hariIzin} · Sakit ${rekap.hariSakit}',
            style: const TextStyle(fontSize: 12, color: WarnaBalang.cyanGelap),
          ),
        ],
      ),
    );
  }
}

/// Tombol utama menurut status (PRD UI/UX 7.4).
class _Aksi extends ConsumerWidget {
  final StatusBulan status;
  final MonthKey bulan;

  const _Aksi({required this.status, required this.bulan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (status) {
      StatusBulan.draf => FilledButton.icon(
          onPressed: () => tampilkanPanelKunci(context, ref, bulan),
          icon: const Icon(Icons.lock_outline),
          label: const Text('Kunci & kirim'),
        ),
      StatusBulan.siapKirim => Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => bagikanLagi(context, ref, bulan),
                icon: const Icon(Icons.share_outlined),
                label: const Text('Bagikan lagi'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () => tandaiTerkirim(context, ref, bulan),
                child: const Text('Sudah terkirim'),
              ),
            ),
          ],
        ),
      StatusBulan.terkirim => Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => bagikanLagi(context, ref, bulan),
                icon: const Icon(Icons.share_outlined),
                label: const Text('Bagikan lagi'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () => bukaKembaliBulan(context, ref, bulan),
                child: const Text('Buka kembali'),
              ),
            ),
          ],
        ),
    };
  }
}
