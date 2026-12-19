import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../data/database.dart';
import '../domain/models.dart';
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