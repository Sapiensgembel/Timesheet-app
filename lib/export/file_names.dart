import '../domain/models.dart';

/// Nama aman untuk berkas: spasi jadi hubung, karakter tak aman dibuang.
String namaAman(String nama) => nama
    .trim()
    .replaceAll(RegExp(r'\s+'), '-')
    .replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '');

/// Semua bulan: `Timesheet_<Nama>_<awal>_sd_<akhir>.<ext>` (PRD backend 10.5).
String namaBerkasSemuaBulan({
  required String nama,
  required MonthKey awal,
  required MonthKey akhir,
  required String ekstensi,
}) {
  final a = '${awal.tahun}-${awal.bulan.toString().padLeft(2, '0')}';
  final b = '${akhir.tahun}-${akhir.bulan.toString().padLeft(2, '0')}';
  return 'Timesheet_${namaAman(nama)}_${a}_sd_$b.$ekstensi';
}

/// Pola PRD backend 10.5: revisi 1 tanpa akhiran, `-revN` sesudahnya.
String namaBerkasBulan({
  required String nama,
  required MonthKey bulan,
  required int revisi,
  required String ekstensi,
}) {
  final periode = '${bulan.tahun}-${bulan.bulan.toString().padLeft(2, '0')}';
  final akhiran = revisi > 1 ? '-rev$revisi' : '';
  return 'Timesheet_${namaAman(nama)}_$periode$akhiran.$ekstensi';
}
