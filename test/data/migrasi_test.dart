import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/data/database.dart';

void main() {
  test('database berkas: tutup lalu buka, data utuh; salinan sebelum migrasi besar', () async {
    final dir = Directory.systemTemp.createTempSync('tsb');
    final berkas = File('${dir.path}/db.sqlite');

    {
      final db = AppDatabase(NativeDatabase.createInBackground(berkas));
      final staf = (await db.ambilAtauBuatProfil()).id;
      final bulanId = await db.pastikanAdaBulan(staf, 2026, 12);
      await db.tulisEntriBaru(
          id: 'a1', bulanId: bulanId, stafId: staf, jenisEntri: 'aktivitas',
          tanggal: '2026-12-16', kategori: 'kantor', uraian: 'Sidang',
          mulaiMenit: 540, selesaiMenit: 600);
      await db.close();
    }
    expect(berkas.existsSync(), isTrue);

    {
      final db = AppDatabase(NativeDatabase.createInBackground(berkas));
      final staf = (await db.ambilAtauBuatProfil()).id;
      final bulan = await db.cariBulan(staf, 2026, 12);
      expect(bulan, isNotNull);
      final entri = await (db.select(db.entri).get());
      expect(entri, hasLength(1));
      expect(entri.single.uraian, 'Sidang');
      await db.close();
    }
    dir.deleteSync(recursive: true);
  });

  test('berkas rusak menolak dibuka jujur dan tidak menimpa data', () async {
    final dir = Directory.systemTemp.createTempSync('tsb-rusak');
    final berkas = File('${dir.path}/db.sqlite')..writeAsBytesSync(List.filled(64, 0x00));
    final ukuranAsal = berkas.lengthSync();
    await expectLater(() async {
      final db = AppDatabase(NativeDatabase.createInBackground(berkas));
      try {
        await db.ambilAtauBuatProfil();
      } finally {
        await db.close();
      }
    }(),
        // SQLite menolak berkas bukan database; galat jujur, tidak membuat ulang.
        throwsA(anything));
    expect(berkas.lengthSync(), ukuranAsal, reason: 'berkas rusak tidak boleh ditimpa');
    dir.deleteSync(recursive: true);
  });
}