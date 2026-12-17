import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/domain/errors.dart';
import 'package:timesheet_balang/domain/models.dart';
import 'package:timesheet_balang/domain/validation.dart';

void main() {
  const bulan = MonthKey(2026, 12);


  Entri aktivitas({
    DateTime? tanggal,
    String uraian = 'Sidang',
    KategoriEntri kategori = KategoriEntri.kantor,
    int? mulai,
    int? selesai,
    String id = 'e1',
  }) =>
      Entri(
        id: id,
        bulanId: 'b1',
        stafId: 's1',
        jenisEntri: JenisEntri.aktivitas,
        tanggal: tanggal ?? _rabu,
        kategori: kategori,
        uraian: uraian,
        mulaiMenit: mulai,
        selesaiMenit: selesai,
        createdAt: DateTime(2026),
      );

  test('uraian kosong ditolak uraian_kosong', () {
    final galat = validasiAktivitas(
      bulan: bulan,
      tanggal: _rabu,
      uraian: '  ',
      kategori: KategoriEntri.kantor,
      entriBulan: const [],
    );
    expect(galat?.kode, KodeGalat.uraianKosong);
  });

  test('tanggal di luar bulan ditolak tanggal_di_luar_bulan', () {
    final galat = validasiAktivitas(
      bulan: bulan,
      tanggal: DateTime(2026, 11, 30),
      uraian: 'X',
      kategori: KategoriEntri.kantor,
      entriBulan: const [],
    );
    expect(galat?.kode, KodeGalat.tanggalDiLuarBulan);
  });

  test('satu jam saja ditolak jam_tidak_lengkap; jam terbalik ditolak jam_terbalik', () {
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'X',
          kategori: KategoriEntri.kantor,
          mulaiMenit: 540,
          entriBulan: const [])?.kode,
      KodeGalat.jamTidakLengkap,
    );
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'X',
          kategori: KategoriEntri.kantor,
          mulaiMenit: 900,
          selesaiMenit: 540,
          entriBulan: const [])?.kode,
      KodeGalat.jamTerbalik,
    );
  });

  test('bentrok ditolak; bersentuhan tepat di ujung diterima; ubah diri sendiri tidak bentrok', () {
    final lain = [
      aktivitas(mulai: 540, selesai: 840), // 09.00-14.00
    ];
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'Y',
          kategori: KategoriEntri.kantor,
          mulaiMenit: 780,
          selesaiMenit: 960,
          entriBulan: lain)?.kode,
      KodeGalat.waktuBentrok,
    );
    // 14.00-16.00 bersentuhan di ujung: boleh.
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'Y',
          kategori: KategoriEntri.kantor,
          mulaiMenit: 840,
          selesaiMenit: 960,
          entriBulan: lain),
      isNull,
    );
    // Mengubah diri sendiri tidak dihitung bentrok.
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'Y',
          kategori: KategoriEntri.kantor,
          mulaiMenit: 540,
          selesaiMenit: 840,
          idDiri: 'e1',
          entriBulan: lain),
      isNull,
    );
  });

  test('tanggal ketidakhadiran menolak aktivitas (tanggal_ketidakhadiran)', () {
    final izin = [
      Entri(
        id: 'k1',
        bulanId: 'b1',
        stafId: 's1',
        jenisEntri: JenisEntri.ketidakhadiran,
        tanggal: _rabu,
        kategori: KategoriEntri.izin,
        keterangan: 'Keperluan keluarga',
        kelompokId: 'g1',
        createdAt: DateTime(2026),
      ),
    ];
    final galat = validasiAktivitas(
      bulan: bulan,
      tanggal: _rabu,
      uraian: 'Y',
      kategori: KategoriEntri.kantor,
      mulaiMenit: 540,
      selesaiMenit: 600,
      entriBulan: izin,
    );
    expect(galat?.kode, KodeGalat.tanggalKetidakhadiran);
  });

  test('kembangkan rentang: Jumat-Senin hanya Jumat dan Senin; Sabtu-Minggu kosong', () {
    // 3 Des 2026 Kamis; 4 Jumat; 5-6 akhir pekan; 7 Senin.
    final hasil = kembangkanRentangKetidakhadiran(
        DateTime(2026, 12, 4), DateTime(2026, 12, 7));
    expect(hasil, [DateTime(2026, 12, 4), DateTime(2026, 12, 7)]);

    final akhirPekan = kembangkanRentangKetidakhadiran(
        DateTime(2026, 12, 5), DateTime(2026, 12, 6));
    expect(akhirPekan, isEmpty);
  });

  test('validasi ketidakhadiran: sebelum mulai, keterangan wajib izin/sakit, rentang > 366 hari', () {
    expect(
      validasiRentangKetidakhadiran(
          jenis: KategoriEntri.izin,
          mulai: DateTime(2026, 12, 7),
          selesai: DateTime(2026, 12, 4),
          keterangan: 'x',
          entriSemua: const [])?.kode,
      KodeGalat.tanggalSelesaiSebelumMulai,
    );
    expect(
      validasiRentangKetidakhadiran(
          jenis: KategoriEntri.izin,
          mulai: DateTime(2026, 12, 4),
          selesai: DateTime(2026, 12, 7),
          keterangan: '',
          entriSemua: const [])?.kode,
      KodeGalat.keteranganWajib,
    );
    // Cuti boleh tanpa keterangan.
    expect(
      validasiRentangKetidakhadiran(
          jenis: KategoriEntri.cuti,
          mulai: DateTime(2026, 12, 4),
          selesai: DateTime(2026, 12, 4),
          keterangan: '',
          entriSemua: const []),
      isNull,
    );
    expect(
      validasiRentangKetidakhadiran(
          jenis: KategoriEntri.cuti,
          mulai: DateTime(2026, 1, 1),
          selesai: DateTime(2028, 1, 1),
          keterangan: '',
          entriSemua: const [])?.kode,
      KodeGalat.rentangTerlaluPanjang,
    );
    expect(
      validasiRentangKetidakhadiran(
          jenis: KategoriEntri.cuti,
          mulai: DateTime(2026, 12, 5),
          selesai: DateTime(2026, 12, 6),
          keterangan: '',
          entriSemua: const [])?.kode,
      KodeGalat.rentangAkhirPekan,
    );
  });

  test('batas panjang uraian 500, lokasi 200', () {
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'x' * 501,
          kategori: KategoriEntri.kantor,
          entriBulan: const [])?.kode,
      KodeGalat.uraianTerlaluPanjang,
    );
    expect(
      validasiAktivitas(
          bulan: bulan,
          tanggal: _rabu,
          uraian: 'x',
          lokasi: 'y' * 201,
          kategori: KategoriEntri.kantor,
          entriBulan: const [])?.kode,
      KodeGalat.lokasiTerlaluPanjang,
    );
  });
}

final _rabu = DateTime(2026, 12, 16);