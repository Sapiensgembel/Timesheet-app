import 'dart:io';

import 'package:excel/excel.dart' as excel_lib;
import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/domain/models.dart';
import 'package:timesheet_balang/export/export_models.dart';
import 'package:timesheet_balang/export/file_names.dart';
import 'package:timesheet_balang/export/pdf_builder.dart';
import 'package:timesheet_balang/export/xlsx_builder.dart';

BulanEkspor bulanContoh() {
  final rincian = [
    BarisEkspor.aktivitas(
      tanggal: DateTime(2026, 12, 16),
      uraian: 'Sidang pengumpulan bukti',
      lokasi: 'PN Bantaeng',
      mulaiMenit: 9 * 60,
      selesaiMenit: 14 * 60,
      kantor: true,
    ),
    BarisEkspor.aktivitas(
      tanggal: DateTime(2026, 12, 16),
      uraian: 'Koordinasi tim lapangan',
      lokasi: 'Lembang Loe',
      mulaiMenit: 16 * 60,
      selesaiMenit: 18 * 60,
      kantor: false,
    ),
    BarisEkspor.aktivitas(
      tanggal: DateTime(2026, 12, 17),
      uraian: 'Tulis laporan tanpa jam',
      lokasi: '',
    ),
    BarisEkspor.ketidakhadiran(
      tanggal: DateTime(2026, 12, 18),
      kategori: 'Izin',
      keterangan: 'Keperluan keluarga',
    ),
  ];
  return BulanEkspor(
    nama: 'Qalbi Qadrianto',
    jabatan: 'Staf Riset',
    namaProgram: 'Program Burung',
    lokasiKerja: 'Bantaeng',
    namaPimpinan: 'Junaedi Hambali',
    catatan: '',
    tahun: 2026,
    bulan: 12,
    revisi: 1,
    tanggalTandaTangan: DateTime(2026, 12, 17),
    rincian: rincian,
    rekap: RekapEkspor(
      totalMenit: 420,
      hariKerja: 2,
      hariLapangan: 1,
      hariKantor: 1,
      hariCuti: 0,
      hariIzin: 1,
      hariSakit: 0,
      jumlahAktivitas: 3,
    ),
  );
}

/// Nilai sel Comparable: teks diambil dari TextSpan, angka langsung.
dynamic sel(dynamic cell) {
  final v = cell?.value;
  if (v is excel_lib.TextCellValue) return v.value.text;
  if (v is excel_lib.IntCellValue || v is excel_lib.DoubleCellValue) return v.value;
  return v is String ? v : null;
}

void main() {
  test('nama berkas revisi 1 tanpa akhiran, revisi 2 dengan -rev2', () {
    expect(
      namaBerkasBulan(
          nama: 'Qalbi Qadrianto',
          bulan: const MonthKey(2026, 12),
          revisi: 1,
          ekstensi: 'xlsx'),
      'Timesheet_Qalbi-Qadrianto_2026-12.xlsx',
    );
    expect(
      namaBerkasBulan(
          nama: 'Qalbi Qadrianto',
          bulan: const MonthKey(2026, 12),
          revisi: 2,
          ekstensi: 'pdf'),
      'Timesheet_Qalbi-Qadrianto_2026-12-rev2.pdf',
    );
  });

  test('PDF diawali byte %PDF', () async {
    final bytes = await buatPdfBulan(bulanContoh());
    expect(bytes.sublist(0, 4), [0x25, 0x50, 0x44, 0x46]); // %PDF
  });

  test('XLSX dapat dibuka kembali; total rekap statis dan baris Izin tanda pisah', () {
    final bytes = buatXlsxBulan(bulanContoh());
    final tmp = File('/opt/data/cache/scratch/spike-test.xlsx')
      ..writeAsBytesSync(bytes);

    final excel = excel_lib.Excel.decodeBytes(tmp.readAsBytesSync());
    final sheet = excel.tables.values.first;
    final rows = sheet.rows;

    // Kop persis contoh emas.
    expect(sel(rows[0][0]), 'BALANG INSTITUTE');
    expect(sel(rows[2][0]), 'PERIODE: DESEMBER 2026');

    // Identitas terisi: Nama di C5, Jabatan di E5 (mengikuti merge contoh emas).
    expect(sel(rows[4][2]), 'Qalbi Qadrianto');
    expect(sel(rows[4][4]), 'Staf Riset');

    // Header tabel.
    expect(sel(rows[8][0]), 'No.');
    expect(sel(rows[8][6]), 'Total Jam');

    // Baris 1: aktivitas 09:00-14:00, total statis 5.0.
    expect(sel(rows[9][4]), '9:00');
    expect(sel(rows[9][5]), '14:00');
    expect(sel(rows[9][6]), 5.0);

    // Baris Izin: uraian jenis + keterangan, tanda pisah di lokasi dan jam.
    final izin =
        rows.firstWhere((r) => sel(r[2]) == 'Izin - Keperluan keluarga');
    expect(sel(izin[3]), '-');
    expect(sel(izin[4]), '-');
    expect(sel(izin[5]), '-');
    expect(sel(izin[6]), '-');

    // Rekap: total jam statis 7.0, rekap terpisah Cuti/Izin/Sakit.
    expect(sel(rows[44][5]), 7.0);
    expect(sel(rows.firstWhere((r) => sel(r[0]) == 'Cuti')[2]), 0);
    expect(sel(rows.firstWhere((r) => sel(r[0]) == 'Izin')[2]), 1);
    expect(sel(rows.firstWhere((r) => sel(r[0]) == 'Sakit')[2]), 0);
  });
}
