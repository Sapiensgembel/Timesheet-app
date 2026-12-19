/// Layanan ekspor: membaca data beku (snapshot + entri + rekap) dan membuat
/// PDF/XLSX. Tidak mengubah status (PRD backend 10).
library;

import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../domain/errors.dart';
import '../domain/models.dart';
import '../export/export_models.dart';
import '../export/file_names.dart';
import '../export/pdf_builder.dart';
import '../export/xlsx_builder.dart';
import 'timesheet_service.dart';

class ExportService {
  final TimesheetService timesheet;

  ExportService(this.timesheet);

  /// BulanEkspor untuk satu bulan: snapshot bila terkunci, profil saat ini bila Draf.
  Future<BulanEkspor> _bulanEkspor(Bulan bulan) async {
    final profil = await timesheet.ambilProfil();
    final snap = bulan.snapshot;
    final entri = (await timesheet.ambilRingkasanBulan(bulan.kunci)).entri;
    final rekap = (await timesheet.ambilRingkasanBulan(bulan.kunci)).rekap;
    final tanggalTtd = bulan.lockedAt ?? DateTime.now();
    return BulanEkspor(
      nama: snap?['nama'] ?? profil.nama,
      jabatan: snap?['jabatan'] ?? profil.jabatan,
      namaProgram: snap?['namaProgram'] ?? profil.namaProgram,
      lokasiKerja: snap?['lokasiKerja'] ?? profil.lokasiKerja,
      namaPimpinan: snap?['namaPimpinan'] ?? profil.namaPimpinan,
      catatan: snap?['catatan'] ?? bulan.catatan,
      tahun: bulan.tahun,
      bulan: bulan.bulan,
      revisi: bulan.revisi,
      tanggalTandaTangan: tanggalTtd,
      rincian: [for (final e in entri) _baris(e)],
      rekap: RekapEkspor(
        totalMenit: rekap.totalMenit,
        hariKerja: rekap.hariKerja,
        hariLapangan: rekap.hariLapangan,
        hariKantor: rekap.hariKantor,
        hariCuti: rekap.hariCuti,
        hariIzin: rekap.hariIzin,
        hariSakit: rekap.hariSakit,
        jumlahAktivitas: rekap.jumlahAktivitas,
      ),
    );
  }

  BarisEkspor _baris(Entri e) => e.jenisEntri == JenisEntri.ketidakhadiran
      ? BarisEkspor.ketidakhadiran(tanggal: e.tanggal, kategori: _jenisLabel(e.kategori), keterangan: e.keterangan)
      : BarisEkspor.aktivitas(
          tanggal: e.tanggal,
          uraian: e.uraian,
          lokasi: e.lokasi,
          mulaiMenit: e.mulaiMenit,
          selesaiMenit: e.selesaiMenit,
          kantor: e.kategori == KategoriEntri.kantor,
        );

  /// Buat berkas satu bulan di direktori sementara (PRD backend 9.3).
  Future<Result<List<File>>> buatBerkasBulan(MonthKey kunci,
      {required bool pdf, required bool xlsx}) async {
    if (!pdf && !xlsx) {
      return const Err(GalatDomain(KodeGalat.berkasTidakDipilih, 'Pilih minimal satu berkas.'));
    }
    try {
      final ringkasan = await timesheet.ambilRingkasanBulan(kunci);
      if (ringkasan.bulan == null) {
        return const Err(GalatDomain(KodeGalat.bulanKosong,
            'Belum ada aktivitas atau cuti/izin/sakit pada bulan ini. Isi dulu sebelum diekspor.'));
      }
      final bulan = await _bulanEkspor(ringkasan.bulan!);
      final dir = await getTemporaryDirectory();
      final hasil = <File>[];
      if (pdf) {
        final nama = namaBerkasBulan(nama: bulan.nama, bulan: kunci, revisi: bulan.revisi, ekstensi: 'pdf');
        final f = File('${dir.path}/$nama');
        await f.writeAsBytes(await buatPdfBulan(bulan));
        hasil.add(f);
      }
      if (xlsx) {
        final nama = namaBerkasBulan(nama: bulan.nama, bulan: kunci, revisi: bulan.revisi, ekstensi: 'xlsx');
        final f = File('${dir.path}/$nama');
        await f.writeAsBytes(buatXlsxBulan(bulan));
        hasil.add(f);
      }
      return Ok(hasil);
    } catch (_) {
      return const Err(GalatDomain(KodeGalat.eksporGagal,
          'Berkas gagal dibuat. Data tetap terkunci dan aman. Coba Bagikan lagi.'));
    }
  }

  /// Ekspor semua bulan: satu PDF dan/atau satu XLSX multi-sheet (PRD 14).
  Future<Result<List<File>>> eksporSemuaBulan({required bool pdf, required bool xlsx}) async {
    if (!pdf && !xlsx) {
      return const Err(GalatDomain(KodeGalat.berkasTidakDipilih, 'Pilih minimal satu berkas.'));
    }
    try {
      final bulanan = await timesheet.daftarBulan();
      final denganEntri = <BulanEkspor>[];
      for (final b in bulanan) {
        final r = await timesheet.ambilRingkasanBulan(b.kunci);
        if (r.entri.isNotEmpty) denganEntri.add(await _bulanEkspor(b));
      }
      if (denganEntri.isEmpty) {
        return const Err(GalatDomain(KodeGalat.bulanKosong, 'Belum ada bulan yang dapat diekspor.'));
      }
      final dir = await getTemporaryDirectory();
      final awal = denganEntri.first;
      final akhir = denganEntri.last;
      final kAwal = MonthKey(awal.tahun, awal.bulan);
      final kAkhir = MonthKey(akhir.tahun, akhir.bulan);
      final hasil = <File>[];
      final namaPdf = namaBerkasSemuaBulan(nama: awal.nama, awal: kAwal, akhir: kAkhir, ekstensi: 'pdf');
      final namaXlsx = namaBerkasSemuaBulan(nama: awal.nama, awal: kAwal, akhir: kAkhir, ekstensi: 'xlsx');
      if (pdf) {
        final f = File('${dir.path}/$namaPdf');
        await f.writeAsBytes(await buatPdfSemuaBulan(denganEntri));
        hasil.add(f);
      }
      if (xlsx) {
        final f = File('${dir.path}/$namaXlsx');
        await f.writeAsBytes(buatXlsxSemuaBulan(denganEntri));
        hasil.add(f);
      }
      return Ok(hasil);
    } catch (_) {
      return const Err(GalatDomain(KodeGalat.eksporGagal, 'Berkas ekspor belum berhasil dibuat. Coba lagi.'));
    }
  }
}

String _jenisLabel(KategoriEntri k) => switch (k) {
      KategoriEntri.cuti => 'Cuti',
      KategoriEntri.izin => 'Izin',
      _ => 'Sakit',
    };
