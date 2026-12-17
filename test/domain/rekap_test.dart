import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/domain/models.dart';
import 'package:timesheet_balang/domain/rekap.dart';
import 'package:timesheet_balang/domain/status.dart';

Entri aktivitas(DateTime tanggal,
        {String uraian = 'X',
        KategoriEntri kategori = KategoriEntri.kantor,
        int? mulai,
        int? selesai,
        String id = 'a'}) =>
    Entri(
      id: id,
      bulanId: 'b',
      stafId: 's',
      jenisEntri: JenisEntri.aktivitas,
      tanggal: tanggal,
      kategori: kategori,
      uraian: uraian,
      mulaiMenit: mulai,
      selesaiMenit: selesai,
      createdAt: DateTime(2026),
    );

Entri izin(DateTime tanggal, {String id = 'k'}) => Entri(
      id: id,
      bulanId: 'b',
      stafId: 's',
      jenisEntri: JenisEntri.ketidakhadiran,
      tanggal: tanggal,
      kategori: KategoriEntri.izin,
      keterangan: 'Keperluan keluarga',
      kelompokId: 'g',
      createdAt: DateTime(2026),
    );

void main() {
  final rabu = DateTime(2026, 12, 16);

  test('contoh wajib benar PRD backend 7: 420 menit, 1 hari kerja, 1 kantor, 1 lapangan', () {
    final rekap = hitungRekap([
      aktivitas(rabu, kategori: KategoriEntri.kantor, mulai: 540, selesai: 840),
      aktivitas(rabu, kategori: KategoriEntri.lapangan, mulai: 960, selesai: 1080),
    ]);
    expect(rekap.totalMenit, 420);
    expect(rekap.hariKerja, 1);
    expect(rekap.hariKantor, 1);
    expect(rekap.hariLapangan, 1);
    expect(rekap.jumlahAktivitas, 2);
  });

  test('aktivitas tanpa jam: tidak menambah menit, tetap menghitung hari kerja dan kategori', () {
    final rekap = hitungRekap([
      aktivitas(rabu, kategori: KategoriEntri.lapangan),
    ]);
    expect(rekap.totalMenit, 0);
    expect(rekap.hariKerja, 1);
    expect(rekap.hariLapangan, 1);
    expect(rekap.jumlahTanpaJam, 1);
  });

  test('ketidakhadiran tidak masuk hari kerja/kantor/lapangan dan total menit', () {
    final rekap = hitungRekap([
      aktivitas(DateTime(2026, 12, 15), mulai: 540, selesai: 600),
      izin(rabu),
    ]);
    expect(rekap.totalMenit, 60);
    expect(rekap.hariKerja, 1);
    expect(rekap.hariIzin, 1);
    expect(rekap.hariCuti, 0);
    expect(rekap.jumlahAktivitas, 1);
  });

  test('hari unik per kategori; satu tanggal bisa kantor dan lapangan sekaligus', () {
    final rekap = hitungRekap([
      aktivitas(DateTime(2026, 12, 14), kategori: KategoriEntri.kantor, mulai: 540, selesai: 600),
      aktivitas(DateTime(2026, 12, 14), kategori: KategoriEntri.lapangan),
      aktivitas(DateTime(2026, 12, 15), kategori: KategoriEntri.kantor, mulai: 540, selesai: 600),
    ]);
    expect(rekap.hariKerja, 2);
    expect(rekap.hariKantor, 2);
    expect(rekap.hariLapangan, 1);
  });

  test('transisi sah dan tidak sah', () {
    expect(transisiSah(StatusBulan.draf, StatusBulan.siapKirim), isTrue);
    expect(transisiSah(StatusBulan.siapKirim, StatusBulan.terkirim), isTrue);
    expect(transisiSah(StatusBulan.siapKirim, StatusBulan.siapKirim), isTrue); // bagikan lagi
    expect(transisiSah(StatusBulan.siapKirim, StatusBulan.draf), isTrue); // buka kembali
    expect(transisiSah(StatusBulan.terkirim, StatusBulan.draf), isTrue); // buka kembali
    expect(transisiSah(StatusBulan.draf, StatusBulan.terkirim), isFalse);
    expect(transisiSah(StatusBulan.terkirim, StatusBulan.siapKirim), isFalse);
    expect(transisiSah(StatusBulan.draf, StatusBulan.draf), isFalse);
  });
}