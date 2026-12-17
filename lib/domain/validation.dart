/// Validasi domain PRD backend 5 dan 6. Murni Dart, tanpa tulis apa pun.
library;

import 'errors.dart';
import 'models.dart';

const batasUraian = 500;
const batasLokasi = 200;
const batasKeterangan = 500;
const batasRentangHari = 366;

/// Validasi aktivitas sebelum ditulis. Urutan pemeriksaan PRD UI/UX 9.2:
/// satu galat utama pada satu waktu. [entriBulan] entri bulan pemilik.
GalatDomain? validasiAktivitas({
  required MonthKey bulan,
  required DateTime tanggal,
  required String uraian,
  required KategoriEntri kategori,
  String lokasi = '',
  int? mulaiMenit,
  int? selesaiMenit,
  String? idDiri,
  required List<Entri> entriBulan,
}) {
  final uraianTrim = uraian.trim();
  if (uraianTrim.isEmpty) {
    return const GalatDomain(KodeGalat.uraianKosong,
        'Isi uraian aktivitas terlebih dahulu.');
  }
  if (uraianTrim.length > batasUraian) {
    return const GalatDomain(KodeGalat.uraianTerlaluPanjang,
        'Uraian aktivitas maksimal 500 karakter.');
  }
  if (!bulan.contains(tanggal)) {
    return GalatDomain(KodeGalat.tanggalDiLuarBulan,
        'Tanggal harus berada di bulan yang terpilih.',
        detail: bulan);
  }
  if (kategori != KategoriEntri.kantor && kategori != KategoriEntri.lapangan) {
    return const GalatDomain(KodeGalat.transisiStatusTidakSah,
        'Jenis kerja harus Kantor atau Lapangan.');
  }
  final lokasiTrim = lokasi.trim();
  if (lokasiTrim.length > batasLokasi) {
    return const GalatDomain(KodeGalat.lokasiTerlaluPanjang,
        'Lokasi maksimal 200 karakter.');
  }
  if ((mulaiMenit == null) != (selesaiMenit == null)) {
    return const GalatDomain(KodeGalat.jamTidakLengkap,
        'Isi jam mulai dan jam selesai, atau kosongkan keduanya.');
  }
  if (mulaiMenit != null && selesaiMenit != null && selesaiMenit <= mulaiMenit) {
    return const GalatDomain(KodeGalat.jamTerbalik,
        'Jam selesai harus setelah jam mulai. Aktivitas lewat tengah malam belum didukung.');
  }
  // Tanggal ketidakhadiran melarang aktivitas.
  for (final e in entriBulan) {
    if (e.jenisEntri == JenisEntri.ketidakhadiran && _samaTanggal(e.tanggal, tanggal)) {
      return const GalatDomain(KodeGalat.tanggalKetidakhadiran,
          'Tanggal ini sudah tercatat sebagai Cuti/Izin/Sakit. Hapus entri itu dulu bila kamu tetap bekerja pada tanggal ini.');
    }
  }
  // Bentrok jam dengan aktivitas berjam lain pada tanggal sama.
  if (mulaiMenit != null && selesaiMenit != null) {
    for (final e in entriBulan) {
      if (e.id == idDiri || e.jenisEntri != JenisEntri.aktivitas || !e.berjam) continue;
      if (!_samaTanggal(e.tanggal, tanggal)) continue;
      final tumpangTindih = mulaiMenit < e.selesaiMenit! && e.mulaiMenit! < selesaiMenit;
      if (tumpangTindih) {
        return GalatDomain(KodeGalat.waktuBentrok,
            'Waktu bertabrakan dengan "${e.uraian}" pada tanggal ini.');
      }
    }
  }
  return null;
}

/// Pengembangan rentang menjadi tanggal Senin sampai Jumat saja (PRD 6.1).
List<DateTime> kembangkanRentangKetidakhadiran(DateTime mulai, DateTime selesai) {
  final hasil = <DateTime>[];
  for (var t = DateTime(mulai.year, mulai.month, mulai.day);
      !t.isAfter(DateTime(selesai.year, selesai.month, selesai.day));
      t = t.add(const Duration(days: 1))) {
    if (t.weekday != DateTime.saturday && t.weekday != DateTime.sunday) hasil.add(t);
  }
  return hasil;
}

/// Validasi rentang ketidakhadiran (PRD 6.1). [entriSemua] entri semua bulan yang tersentuh.
GalatDomain? validasiRentangKetidakhadiran({
  required KategoriEntri jenis,
  required DateTime mulai,
  required DateTime selesai,
  required String keterangan,
  required List<Entri> entriSemua,
  String? idDiri,
}) {
  if (selesai.isBefore(DateTime(mulai.year, mulai.month, mulai.day))) {
    return const GalatDomain(KodeGalat.tanggalSelesaiSebelumMulai,
        'Tanggal selesai tidak boleh sebelum tanggal mulai.');
  }
  if (selesai.difference(mulai).inDays > batasRentangHari) {
    return const GalatDomain(KodeGalat.rentangTerlaluPanjang,
        'Rentang terlalu panjang. Persempit tanggal.');
  }
  final keteranganTrim = keterangan.trim();
  if (keteranganTrim.length > batasKeterangan) {
    return const GalatDomain(KodeGalat.keteranganTerlaluPanjang,
        'Keterangan maksimal 500 karakter.');
  }
  if (jenis == KategoriEntri.izin && keteranganTrim.isEmpty) {
    return const GalatDomain(KodeGalat.keteranganWajib,
        'Isi keterangan izin terlebih dahulu.');
  }
  if (jenis == KategoriEntri.sakit && keteranganTrim.isEmpty) {
    return const GalatDomain(KodeGalat.keteranganWajib,
        'Isi keterangan sakit terlebih dahulu.');
  }
  final tanggal = kembangkanRentangKetidakhadiran(mulai, selesai);
  if (tanggal.isEmpty) {
    return const GalatDomain(KodeGalat.rentangAkhirPekan,
        'Rentang ini hanya berisi Sabtu dan Minggu, yang tidak dihitung sebagai hari cuti/izin/sakit.');
  }
  // Bentrok dengan entri yang sudah ada: sebut tanggal pertama.
  for (final t in tanggal) {
    for (final e in entriSemua) {
      if (e.id == idDiri) continue;
      if (!_samaTanggal(e.tanggal, t)) continue;
      if (e.jenisEntri == JenisEntri.aktivitas) {
        return GalatDomain(KodeGalat.tanggalBentrokAktivitas,
            'Sudah ada aktivitas kerja pada tanggal itu. Persempit rentang atau hapus aktivitas itu dulu.',
            detail: t);
      }
      return GalatDomain(KodeGalat.tanggalBentrokKetidakhadiran,
          'Tanggal itu sudah tercatat sebagai ketidakhadiran lain.',
          detail: t);
    }
  }
  return null;
}

bool _samaTanggal(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;