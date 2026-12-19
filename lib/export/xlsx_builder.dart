import 'package:excel/excel.dart' as xl;

import 'export_models.dart';
import 'format_ekspor.dart';

/// XLSX meniru tata letak contoh emas (docs/spike-format-balang.md).
/// shortcut: font/border/number-format contoh emas menyusul di hardening Task 18.
List<int> buatXlsxBulan(BulanEkspor bulan) {
  final x = xl.Excel.createExcel();
  final lama = x.getDefaultSheet()!;
  final nama = '${namaBulan(bulan.bulan)} ${bulan.tahun}';
  x.rename(lama, nama);
  _isiSheet(x[nama], bulan);
  final bytes = x.save();
  return bytes!;
}

/// Semua bulan: satu workbook, satu sheet per bulan kronologis (PRD 10.3).
List<int> buatXlsxSemuaBulan(List<BulanEkspor> bulanan) {
  final x = xl.Excel.createExcel();
  final lama = x.getDefaultSheet()!;
  for (var i = 0; i < bulanan.length; i++) {
    final nama = '${namaBulan(bulanan[i].bulan)} ${bulanan[i].tahun}';
    if (i == 0) x.rename(lama, nama);
    // operator [] otomatis membuat sheet kosong bila belum ada.
    _isiSheet(x[nama], bulanan[i]);
  }
  final bytes = x.save();
  return bytes!;
}

void _isiSheet(xl.Sheet s, BulanEkspor bulan) {

  xl.CellValue t(String v) => xl.TextCellValue(v);
  xl.CellValue n(num v) =>
      v % 1 == 0 ? xl.IntCellValue(v.toInt()) : xl.DoubleCellValue(v.toDouble());

  final List<List<xl.CellValue?>> baris = [];
  final List<List<int>> merges = []; // [rowIndex, col1, col2]
  List<xl.CellValue?> kosong() => List.filled(7, null);

  void isi(int r, List<xl.CellValue?> cells) {
    while (baris.length <= r) {
      baris.add(kosong());
    }
    for (var c = 0; c < cells.length; c++) {
      if (cells[c] != null) baris[r][c] = cells[c];
    }
  }

  // Kop (baris 1-3), merge A:G.
  isi(0, [t('BALANG INSTITUTE')]); merges.add([0, 0, 6]);
  isi(1, [t('TIMESHEET / LEMBAR PENCATATAN WAKTU KERJA')]); merges.add([1, 0, 6]);
  isi(2, [t('PERIODE: ${namaBulan(bulan.bulan).toUpperCase()} ${bulan.tahun}')]);
  merges.add([2, 0, 6]);

  // Identitas (baris 5-6): label A:B, nilai C; label D, nilai E:G.
  isi(4, [t('Nama'), null, t(bulan.nama), t('Jabatan'), t(bulan.jabatan), null, null]);
  merges.addAll([
    [4, 0, 1], [4, 4, 6],
  ]);
  isi(5, [t('Nama Program'), null, t(bulan.namaProgram), t('Lokasi Kerja'), t(bulan.lokasiKerja), null, null]);
  merges.addAll([
    [5, 0, 1], [5, 4, 6],
  ]);

  // A. Rincian: judul baris 8, header baris 9, data baris 10-40 (31 baris nomor).
  isi(7, [t('A. RINCIAN AKTIVITAS DAN WAKTU KERJA')]);
  isi(8, [
    for (final h in ['No.', 'Hari/Tanggal', 'Uraian Aktivitas/Pekerjaan', 'Lokasi', 'Jam Mulai', 'Jam Selesai', 'Total Jam']) t(h),
  ]);
  for (var i = 0; i < 31; i++) {
    if (i < bulan.rincian.length) {
      final r = bulan.rincian[i];
      isi(9 + i, [
        n(i + 1),
        t('${r.tanggal.day}-${namaBulan(r.tanggal.month).substring(0, 3)}-${r.tanggal.year % 100}'),
        t(r.uraian),
        t(r.lokasi.isEmpty ? '-' : r.lokasi),
        t(r.mulaiMenit == null ? '-' : formatJam(r.mulaiMenit!)),
        t(r.selesaiMenit == null ? '-' : formatJam(r.selesaiMenit!)),
        r.totalMenit == null ? t('-') : n(r.totalMenit! / 60),
      ]);
    } else {
      isi(9 + i, [n(i + 1)]);
    }
  }

  // B. Rekapitulasi: judul baris 44, pasangan baris 45-49.
  isi(43, [t('B. REKAPITULASI WAKTU KERJA')]);
  isi(44, [t('Total hari kerja'), null, n(bulan.rekap.hariKerja), t('Total jam kerja'), null, n(bulan.rekap.totalMenit / 60), null]);
  merges.addAll([
    [44, 0, 1], [44, 3, 4], [44, 5, 6],
  ]);
  isi(45, [t('Hari kerja lapangan'), null, n(bulan.rekap.hariLapangan), t('Hari kerja kantor'), null, n(bulan.rekap.hariKantor), null]);
  merges.addAll([
    [45, 0, 1], [45, 3, 4], [45, 5, 6],
  ]);
  isi(46, [t('Cuti'), null, n(bulan.rekap.hariCuti), t('Keterangan'), null, t(bulan.catatan), null]);
  merges.addAll([
    [46, 0, 1], [46, 3, 4], [46, 5, 6],
  ]);
  isi(47, [t('Izin'), null, n(bulan.rekap.hariIzin)]); merges.add([47, 0, 1]);
  isi(48, [t('Sakit'), null, n(bulan.rekap.hariSakit)]); merges.add([48, 0, 1]);

  // C. Catatan.
  isi(50, [t('C. CATATAN / KETERANGAN TAMBAHAN')]);
  isi(51, [t(bulan.catatan)]);

  // Blok tanda tangan.
  final tgl = bulan.tanggalTandaTangan;
  isi(53, [t('Bantaeng, ${tgl.day} ${namaBulan(tgl.month)} ${tgl.year}')]); merges.add([53, 0, 6]);
  isi(54, [t('Dibuat oleh,'), null, null, t('Mengetahui,'), null, null, null]);
  merges.addAll([
    [54, 0, 2], [54, 3, 6],
  ]);
  isi(55, [t('yang bersangkutan'), null, null, t('Pimpinan Lembaga'), null, null, null]);
  merges.addAll([
    [55, 0, 2], [55, 3, 6],
  ]);
  isi(57, [t('(........................................)'), null, null, t('( ${bulan.namaPimpinan} )'), null, null, null]);
  merges.addAll([
    [57, 0, 2], [57, 3, 6],
  ]);

  // Tulis semua baris dulu, baru merge (merge menaikkan maxRows; harus terakhir).
  for (final r in baris) {
    s.appendRow(r);
  }
  for (final m in merges) {
    s.merge(
      xl.CellIndex.indexByColumnRow(columnIndex: m[1], rowIndex: m[0]),
      xl.CellIndex.indexByColumnRow(columnIndex: m[2], rowIndex: m[0]),
    );
  }
}
