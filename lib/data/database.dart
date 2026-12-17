/// Skema Drift versi 1 mengikuti PRD backend 4.8. Satu tabel entri gabungan.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

export 'package:drift/drift.dart' show DatabaseConnection;

part 'database.g.dart';

/// Kolom waktu disimpan epoch milidetik UTC (PRD backend 4.1).
class Profils extends Table {
  TextColumn get id => text()();
  TextColumn get nama => text().withDefault(const Constant(''))();
  TextColumn get jabatan => text().withDefault(const Constant(''))();
  TextColumn get namaProgram => text().withDefault(const Constant(''))();
  TextColumn get lokasiKerja => text().withDefault(const Constant(''))();
  TextColumn get namaPimpinan =>
      text().withDefault(const Constant('Junaedi Hambali'))();
  TextColumn get fotoPath => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Bulans extends Table {
  TextColumn get id => text()();
  TextColumn get stafId => text()();
  IntColumn get tahun => integer()();
  IntColumn get bulan => integer()();
  TextColumn get status => text().withDefault(const Constant('draf'))();
  TextColumn get catatan => text().withDefault(const Constant(''))();
  IntColumn get revisi => integer().withDefault(const Constant(1))();
  TextColumn get snapshotNama => text().nullable()();
  TextColumn get snapshotJabatan => text().nullable()();
  TextColumn get snapshotNamaProgram => text().nullable()();
  TextColumn get snapshotLokasiKerja => text().nullable()();
  TextColumn get snapshotNamaPimpinan => text().nullable()();
  TextColumn get snapshotCatatan => text().nullable()();
  IntColumn get lockedAt => integer().nullable()();
  IntColumn get sentConfirmedAt => integer().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {stafId, tahun, bulan}
      ];
}

class Entri extends Table {
  TextColumn get id => text()();
  TextColumn get bulanId => text()();
  TextColumn get stafId => text()();
  TextColumn get jenisEntri => text()(); // aktivitas | ketidakhadiran
  TextColumn get tanggal => text()(); // YYYY-MM-DD
  TextColumn get kategori => text()(); // kantor|lapangan|cuti|izin|sakit
  TextColumn get uraian => text().nullable()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get lokasi => text().nullable()();
  TextColumn get kelompokId => text().nullable()();
  IntColumn get mulaiMenit => integer().nullable()();
  IntColumn get selesaiMenit => integer().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class RiwayatStatus extends Table {
  TextColumn get id => text()();
  TextColumn get bulanId => text()();
  TextColumn get stafId => text()();
  TextColumn get peristiwa => text()();
  IntColumn get revisi => integer()();
  TextColumn get detail => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Profils, Bulans, Entri, RiwayatStatus])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          // Indeks unik parsial: satu tanggal satu ketidakhadiran (PRD 4.8).
          await customStatement(
              'CREATE UNIQUE INDEX idx_ketidakhadiran_tanggal ON entri (staf_id, tanggal) WHERE jenis_entri = \'ketidakhadiran\'');
          await customStatement(
              'CREATE INDEX idx_entri_bulan_tanggal ON entri (bulan_id, tanggal)');
          await customStatement(
              'CREATE INDEX idx_entri_staf_tanggal ON entri (staf_id, tanggal)');
          await customStatement(
              'CREATE INDEX idx_entri_kelompok ON entri (kelompok_id)');
          await customStatement(
              'CREATE INDEX idx_riwayat_bulan ON riwayat_status (bulan_id, created_at)');
        },
        beforeOpen: (m) async {
          await customStatement('PRAGMA foreign_keys = ON');
          // shortcut: WAL hanya berlaku pada database berkas, bukan memori uji.
          await customStatement('PRAGMA journal_mode = WAL');
        },
      );

  /// Profil tunggal; dibuat kosong bila belum ada.
  Future<Profil> ambilAtauBuatProfil() async {
    final ada = await select(profils).getSingleOrNull();
    if (ada != null) return ada;
    final kini = DateTime.now().millisecondsSinceEpoch;
    final baris = ProfilsCompanion.insert(id: _uuid(), createdAt: kini, updatedAt: kini);
    await into(profils).insert(baris);
    return (await select(profils).getSingle());
  }

  /// Pastikan baris bulan ada (dibuat Draf kosong bila belum). [PRD 4.3]
  Future<String> pastikanAdaBulan(String stafId, int tahun, int bulan) async {
    final ada = await cariBulan(stafId, tahun, bulan);
    if (ada != null) return ada.id;
    final kini = DateTime.now().millisecondsSinceEpoch;
    final id = _uuid();
    await into(bulans).insert(BulansCompanion.insert(
        id: id, stafId: stafId, tahun: tahun, bulan: bulan, createdAt: kini, updatedAt: kini));
    return id;
  }

  Future<Bulan?> cariBulan(String stafId, int tahun, int bulan) async {
    final q = select(bulans)
      ..where((b) =>
          b.stafId.equals(stafId) & b.tahun.equals(tahun) & b.bulan.equals(bulan));
    return q.getSingleOrNull();
  }

  /// Semua bulan yang mempunyai baris, terurut kronologis.
  Future<List<Bulan>> daftarBulan(String stafId) async {
    final q = select(bulans)
      ..where((b) => b.stafId.equals(stafId))
      ..orderBy([(b) => OrderingTerm.asc(b.tahun), (b) => OrderingTerm.asc(b.bulan)]);
    return q.get();
  }

  /// Menulis entri baru langsung (dipakai layanan dalam transaksinya sendiri).
  Future<void> tulisEntriBaru({
    required String id,
    required String bulanId,
    required String stafId,
    required String jenisEntri,
    required String tanggal,
    required String kategori,
    String? uraian,
    String? keterangan,
    String? lokasi,
    String? kelompokId,
    int? mulaiMenit,
    int? selesaiMenit,
  }) async {
    final kini = DateTime.now().millisecondsSinceEpoch;
    await into(entri).insert(EntriCompanion.insert(
      id: id,
      bulanId: bulanId,
      stafId: stafId,
      jenisEntri: jenisEntri,
      tanggal: tanggal,
      kategori: kategori,
      uraian: Value(uraian),
      keterangan: Value(keterangan),
      lokasi: Value(lokasi),
      kelompokId: Value(kelompokId),
      mulaiMenit: Value(mulaiMenit),
      selesaiMenit: Value(selesaiMenit),
      createdAt: kini,
      updatedAt: kini,
    ));
  }

  static const _uuidGen = Uuid();
  String _uuid() => _uuidGen.v4();
}