// Tool spike Task 2: buat PDF dan XLSX contoh ke berkas untuk dibagikan malong.
// Jalankan: dart run tool/spike_export.dart <dir-output>
// ignore_for_file: avoid_print
import 'dart:io';

import 'package:timesheet_balang/domain/models.dart';
import 'package:timesheet_balang/export/export_models.dart';
import 'package:timesheet_balang/export/file_names.dart';
import 'package:timesheet_balang/export/pdf_builder.dart';
import 'package:timesheet_balang/export/xlsx_builder.dart';

BulanEkspor bulanContoh() => BulanEkspor(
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
      rincian: [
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
      ],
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

Future<void> main(List<String> args) async {
  final dir = args.isNotEmpty ? args[0] : '.';
  final bulan = bulanContoh();
  final pdf = await buatPdfBulan(bulan);
  final xlsx = buatXlsxBulan(bulan);
  final k = const MonthKey(2026, 12);
  final fPdf =
      File('$dir/${namaBerkasBulan(nama: bulan.nama, bulan: k, revisi: 1, ekstensi: 'pdf')}');
  final fXlsx =
      File('$dir/${namaBerkasBulan(nama: bulan.nama, bulan: k, revisi: 1, ekstensi: 'xlsx')}');
  await fPdf.writeAsBytes(pdf);
  await fXlsx.writeAsBytes(xlsx);
  print('PDF: ${fPdf.path}');
  print('XLSX: ${fXlsx.path}');
}
