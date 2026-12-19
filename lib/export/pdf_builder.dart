import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'export_models.dart';
import 'format_ekspor.dart';

/// PDF A4 portrait, satu bulan per dokumen, mengikuti struktur contoh emas.
Future<List<int>> buatPdfBulan(BulanEkspor bulan) async {
  final doc = pw.Document();
  doc.addPage(bulanPage(bulan));
  return doc.save();
}

/// Semua bulan: satu dokumen, satu bulan mulai halaman baru (PRD 10.4).
Future<List<int>> buatPdfSemuaBulan(List<BulanEkspor> bulanan) async {
  final doc = pw.Document();
  for (final b in bulanan) {
    doc.addPage(bulanPage(b));
  }
  return doc.save();
}

pw.MultiPage bulanPage(BulanEkspor bulan) {
  final periode = 'PERIODE: ${namaBulan(bulan.bulan).toUpperCase()} ${bulan.tahun}';
  final tanda = 'Bantaeng, ${bulan.tanggalTandaTangan.day} '
      '${namaBulan(bulan.tanggalTandaTangan.month)} ${bulan.tanggalTandaTangan.year}';

  pw.Widget teks(String s, {double size = 9, bool bold = false}) => pw.Text(
        s,
        style: pw.TextStyle(
          fontSize: size,
          fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
        textAlign: pw.TextAlign.center,
      );

  final rincian = bulan.rincian.asMap().entries.map((e) {
    final r = e.value;
    return pw.TableRow(children: [
      teks('${e.key + 1}'),
      teks(formatTanggalPendek(r.tanggal)),
      pw.Container(
        alignment: pw.Alignment.centerLeft,
        child: pw.Text(r.uraian, style: const pw.TextStyle(fontSize: 9)),
      ),
      teks(r.lokasi.isEmpty ? '-' : r.lokasi),
      teks(r.mulaiMenit == null ? '-' : formatJam(r.mulaiMenit!)),
      teks(r.selesaiMenit == null ? '-' : formatJam(r.selesaiMenit!)),
      teks(r.totalMenit == null ? '-' : formatDesimalJam(r.totalMenit!)),
      ]);
  }).toList();

  pw.Widget pasanganRekap(String kiri, String nilaiKiri, String kanan, String nilaiKanan) =>
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.black, width: .5),
        children: [
          pw.TableRow(children: [
            teks(kiri, bold: true),
            teks(nilaiKiri),
            teks(kanan, bold: true),
            teks(nilaiKanan),
          ]),
        ],
      );

  return pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(50, 33, 18, 33),
      build: (c) => [
        teks('BALANG INSTITUTE', size: 14, bold: true),
        teks('TIMESHEET / LEMBAR PENCATATAN WAKTU KERJA', size: 12, bold: true),
        teks(periode, size: 10, bold: true),
        pw.SizedBox(height: 8),
        pw.Table(
          border: pw.TableBorder.all(),
          children: [
            pw.TableRow(children: [
              teks('Nama', bold: true),
              teks(bulan.nama),
              teks('Jabatan', bold: true),
              teks(bulan.jabatan),
            ]),
            pw.TableRow(children: [
              teks('Nama Program', bold: true),
              teks(bulan.namaProgram),
              teks('Lokasi Kerja', bold: true),
              teks(bulan.lokasiKerja),
            ]),
          ],
        ),
        pw.SizedBox(height: 8),
        pw.Container(
          alignment: pw.Alignment.centerLeft,
          child: pw.Text('A. RINCIAN AKTIVITAS DAN WAKTU KERJA',
              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
        ),
        pw.Table(
          border: pw.TableBorder.all(),
          children: [
            pw.TableRow(children: [
              teks('No.', bold: true),
              teks('Hari/Tanggal', bold: true),
              teks('Uraian Aktivitas/Pekerjaan', bold: true),
              teks('Lokasi', bold: true),
              teks('Jam Mulai', bold: true),
              teks('Jam Selesai', bold: true),
              teks('Total Jam', bold: true),
            ]),
            ...rincian,
          ],
        ),
        pw.SizedBox(height: 8),
        pw.Container(
          alignment: pw.Alignment.centerLeft,
          child: pw.Text('B. REKAPITULASI WAKTU KERJA',
              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
        ),
        pasanganRekap('Total hari kerja', '${bulan.rekap.hariKerja}',
            'Total jam kerja', formatDesimalJam(bulan.rekap.totalMenit)),
        pasanganRekap('Hari kerja lapangan', '${bulan.rekap.hariLapangan}',
            'Hari kerja kantor', '${bulan.rekap.hariKantor}'),
        pasanganRekap('Cuti', '${bulan.rekap.hariCuti}', 'Izin', '${bulan.rekap.hariIzin}'),
        pasanganRekap('Sakit', '${bulan.rekap.hariSakit}', 'Keterangan', bulan.catatan.isEmpty ? '-' : bulan.catatan),
        pw.SizedBox(height: 8),
        pw.Container(
          alignment: pw.Alignment.centerLeft,
          child: pw.Text('C. CATATAN / KETERANGAN TAMBAHAN',
              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
        ),
        pw.Text(bulan.catatan, style: const pw.TextStyle(fontSize: 9)),
        pw.SizedBox(height: 24),
        teks(tanda, size: 11),
        pw.SizedBox(height: 4),
        pw.Row(children: [
          pw.Expanded(child: teks('Dibuat oleh,', size: 11)),
          pw.Expanded(child: teks('Mengetahui,', size: 11)),
        ]),
        pw.Row(children: [
          pw.Expanded(child: teks('yang bersangkutan', size: 11)),
          pw.Expanded(child: teks('Pimpinan Lembaga', size: 11)),
        ]),
        pw.SizedBox(height: 48),
        pw.Row(children: [
          pw.Expanded(child: teks('(........................................)', size: 11)),
          pw.Expanded(child: teks('( ${bulan.namaPimpinan} )', size: 11, bold: true)),
        ]),
      ],
  );
}

