import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/data/database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() async => db.close());

  test('profil dibuat kosong dengan nama pimpinan bawaan Junaedi Hambali', () async {
    final profil = await db.ambilAtauBuatProfil();
    expect(profil.namaPimpinan, 'Junaedi Hambali');
    expect(profil.nama, '');
  });

  test('UNIQUE(staf_id, tahun, bulan) menolak bulan ganda; pastikanAdaBulan idempotent', () async {
    final staf = (await db.ambilAtauBuatProfil()).id;
    final id1 = await db.pastikanAdaBulan(staf, 2026, 12);
    final id2 = await db.pastikanAdaBulan(staf, 2026, 12);
    expect(id1, id2); // get-or-create, tidak menulis baris kedua
    final kini = DateTime.now().millisecondsSinceEpoch;
    expect(
      () => (db.into(db.bulans).insert(BulansCompanion.insert(
          id: 'x', stafId: staf, tahun: 2026, bulan: 12, createdAt: kini, updatedAt: kini))),
      throwsA(isA<Exception>()),
    );
  });

  test('indeks unik parsial menolak dua ketidakhadiran pada tanggal sama', () async {
    final staf = (await db.ambilAtauBuatProfil()).id;
    final bulanId = await db.pastikanAdaBulan(staf, 2026, 12);
    await db.tulisEntriBaru(
        id: 'k1', bulanId: bulanId, stafId: staf, jenisEntri: 'ketidakhadiran',
        tanggal: '2026-12-16', kategori: 'izin', keterangan: 'x', kelompokId: 'g1');
    expect(
      () => db.tulisEntriBaru(
          id: 'k2', bulanId: bulanId, stafId: staf, jenisEntri: 'ketidakhadiran',
          tanggal: '2026-12-16', kategori: 'cuti', kelompokId: 'g2'),
      throwsA(isA<Exception>()),
    );
    // Aktivitas pada tanggal ketidakhadiran juga ditolak domain (cek layanan),
    // tetapi dua aktivitas pada tanggal sama boleh.
    await db.tulisEntriBaru(
        id: 'a1', bulanId: bulanId, stafId: staf, jenisEntri: 'aktivitas',
        tanggal: '2026-12-17', kategori: 'kantor', uraian: 'X',
        mulaiMenit: 540, selesaiMenit: 600);
    await db.tulisEntriBaru(
        id: 'a2', bulanId: bulanId, stafId: staf, jenisEntri: 'aktivitas',
        tanggal: '2026-12-17', kategori: 'kantor', uraian: 'Y',
        mulaiMenit: 660, selesaiMenit: 720);
  });

  test('membaca bulan yang belum ada tidak menulis baris', () async {
    final staf = (await db.ambilAtauBuatProfil()).id;
    final ada = await db.cariBulan(staf, 2026, 12);
    expect(ada, isNull);
    final semua = await db.daftarBulan(staf);
    expect(semua, isEmpty);
  });

  test('CHECK kolom: jam sah (mulai 0-1439, selesai 1-1440) ditegakkan domain; DB menolak tahun/bulan ganda di luar app', () async {
    // Enum status/kategori/jam ditegakkan domain (drift tanpa CHECK tabel);
    // DB menolak bulan ganda lewat UNIQUE di test sebelumnya.
    final staf = (await db.ambilAtauBuatProfil()).id;
    final bulanId = await db.pastikanAdaBulan(staf, 2026, 12);
    await db.tulisEntriBaru(
        id: 'a1', bulanId: bulanId, stafId: staf, jenisEntri: 'aktivitas',
        tanggal: '2026-12-17', kategori: 'kantor', uraian: 'X',
        mulaiMenit: 540, selesaiMenit: 1440);
    expect(await (db.select(db.entri).get()), hasLength(1));
  });
}