/// Format tampilan ekspor, dibaca dari contoh emas (docs/spike-format-balang.md).
library;

const namaBulanIndonesia = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
];

String namaBulan(int bulan) => namaBulanIndonesia[bulan - 1];

/// Contoh emas memakai titik dua (format sel h:mm), bukan titik.
String formatJam(int menit) {
  final j = menit ~/ 60;
  final m = menit % 60;
  return '$j:${m.toString().padLeft(2, '0')}';
}

/// Desimal jam satu angka mengikuti format sel 0.0 contoh emas.
String formatDesimalJam(int menit) => (menit / 60).toStringAsFixed(1);

String formatTanggalPendek(DateTime t) =>
    '${t.day} ${namaBulan(t.month).substring(0, 3)}';
