/// Rekap dari entri: menit persis dan tanggal unik (PRD backend 7).
library;

import 'models.dart';

Set<DateTime> _tanggalUnik(Iterable<Entri> entri) =>
    entri.map((e) => DateTime(e.tanggal.year, e.tanggal.month, e.tanggal.day)).toSet();

/// Hitung rekap satu bulan dari daftar entrinya.
RekapBulan hitungRekap(List<Entri> entri) {
  final aktivitas = entri.where((e) => e.jenisEntri == JenisEntri.aktivitas).toList();
  final ketidakhadiran = entri.where((e) => e.jenisEntri == JenisEntri.ketidakhadiran);

  final totalMenit =
      aktivitas.fold<int>(0, (j, e) => j + (e.totalMenit ?? 0));

  int hariKategori(KategoriEntri k) =>
      _tanggalUnik(aktivitas.where((e) => e.kategori == k)).length;
  int hariIzinKategori(KategoriEntri k) =>
      _tanggalUnik(ketidakhadiran.where((e) => e.kategori == k)).length;

  return RekapBulan(
    totalMenit: totalMenit,
    // Hari kerja: tanggal unik dengan aktivitas apa pun, berjam atau tidak (5.3).
    hariKerja: _tanggalUnik(aktivitas).length,
    hariLapangan: hariKategori(KategoriEntri.lapangan),
    hariKantor: hariKategori(KategoriEntri.kantor),
    hariCuti: hariIzinKategori(KategoriEntri.cuti),
    hariIzin: hariIzinKategori(KategoriEntri.izin),
    hariSakit: hariIzinKategori(KategoriEntri.sakit),
    jumlahAktivitas: aktivitas.length,
    jumlahTanpaJam: aktivitas.where((e) => !e.berjam).length,
  );
}