import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'dart:io';

import '../data/database.dart';
import '../domain/models.dart';
import '../services/export_service.dart';
import '../services/timesheet_service.dart';

/// Bulan terpilih, sama untuk ketiga tab. Bawaan bulan berjalan menurut tanggal HP.
final bulanTerpilihProvider = StateProvider<MonthKey>((ref) {
  final kini = DateTime.now();
  return MonthKey(kini.year, kini.month);
});

/// Database lokal HP; WAL, di direktori app (PRD backend 4.8).
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(driftDatabase(name: 'timesheet_balang'));
  ref.onDispose(() => db.close());
  return db;
});

/// Layanan aplikasi tunggal; bisa diganti versi uji lewat override.
final timesheetServiceProvider = Provider<TimesheetService>((ref) {
  return TimesheetService(ref.watch(databaseProvider));
});

/// Filter Beranda: Semua, Kantor, Lapangan, Cuti/Izin/Sakit.
enum FilterEntri { semua, kantor, lapangan, ketidakhadiran }

final filterProvider = StateProvider<FilterEntri>((ref) => FilterEntri.semua);
/// Pembuka menu bagikan Android; bisa diganti versi uji lewat override.
/// Hasil bagikan tidak pernah mengubah status sendiri (PRD backend 10.7).
final shareFilesProvider =
    Provider<Future<void> Function(List<File> berkas, String teks)>((ref) {
  return (berkas, teks) async {
    final hasil = await SharePlus.instance.share(ShareParams(
      files: [for (final b in berkas) XFile(b.path)],
      text: teks.isEmpty ? null : teks,
    ));
    // Hasil dibuang: menu bagikan bukan bukti terkirim.
    // ignore: unused_local_variable
    final _ = hasil;
  };
});

/// Penanda data berubah; Beranda memakainya untuk membaca ulang ringkasan.
final versiDataProvider = StateProvider<int>((ref) => 0);

/// Ringkasan bulan terpilih: bulan, entri, rekap (dibaca ulang saat data berubah).
final ringkasanBulanProvider = FutureProvider.family<BulanRingkasan, MonthKey>((ref, kunci) {
  ref.watch(versiDataProvider);
  return ref.watch(timesheetServiceProvider).ambilRingkasanBulan(kunci);
});

/// Layanan ekspor: berkas PDF/XLSX dari data beku (bisa diganti versi uji).
final exportServiceProvider = Provider<ExportService>((ref) {
  return ExportService(ref.watch(timesheetServiceProvider));
});
