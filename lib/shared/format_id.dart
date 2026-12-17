/// Format tanggal, jam, durasi Bahasa Indonesia untuk tampilan app.
/// shortcut: tanpa paket intl, cukup untuk kebutuhan v1; naikkan bila format makin rumit.
library;

const _namaBulan = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
];

/// Nama bulan Indonesia; bulan 1-12.
String namaBulan(int bulan) => _namaBulan[bulan - 1];

const _namaHari = [
  'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu',
];

/// Nama hari Indonesia; DateTime.weekday 1=Senin sampai 7=Minggu.
String namaHari(DateTime t) => _namaHari[t.weekday - 1];

/// Format jam titik untuk tampilan app: 540 -> "09.00" (PRD UI/UX 16).
String formatJamMenit(int menit) {
  final j = menit ~/ 60;
  final m = menit % 60;
  return '${j.toString().padLeft(2, '0')}.${m.toString().padLeft(2, '0')}';
}

/// Durasi dari menit persis: 450 -> "7 jam 30 menit"; 0 -> "0 jam".
String formatDurasiMenit(int menit) {
  final j = menit ~/ 60;
  final m = menit % 60;
  if (menit == 0) return '0 jam';
  if (j == 0) return '$m menit';
  if (m == 0) return '$j jam';
  return '$j jam $m menit';
}

/// Desimal pendamping dua angka koma: 830 -> "13,83 jam".
String formatDesimalJam(int menit) {
  return (menit / 60).toStringAsFixed(2).replaceAll('.', ',');
}

/// Tanggal panjang: "Rabu, 3 Desember 2026".
String formatTanggalPanjang(DateTime t) =>
    '${namaHari(t)}, ${t.day} ${namaBulan(t.month)} ${t.year}';

/// Tanggal singkat kartu: "Rabu, 3 Des".
String formatTanggalSingkat(DateTime t) =>
    '${namaHari(t)}, ${t.day} ${namaBulan(t.month).substring(0, 3)}';