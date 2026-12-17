/// Data bulan yang sudah dibekukan untuk ekspor. Builder tidak membaca database.
class RekapEkspor {
  final int totalMenit;
  final int hariKerja;
  final int hariLapangan;
  final int hariKantor;
  final int hariCuti;
  final int hariIzin;
  final int hariSakit;
  final int jumlahAktivitas;

  const RekapEkspor({
    required this.totalMenit,
    required this.hariKerja,
    required this.hariLapangan,
    required this.hariKantor,
    required this.hariCuti,
    required this.hariIzin,
    required this.hariSakit,
    required this.jumlahAktivitas,
  });
}

class BarisEkspor {
  final DateTime tanggal;
  final String uraian;
  final String lokasi;
  final int? mulaiMenit;
  final int? selesaiMenit;
  final bool kantor; // hanya untuk aktivitas
  final bool ketidakhadiran;
  final String kategori; // 'Cuti', 'Izin', 'Sakit' untuk ketidakhadiran

  const BarisEkspor._({
    required this.tanggal,
    required this.uraian,
    required this.lokasi,
    this.mulaiMenit,
    this.selesaiMenit,
    this.kantor = false,
    this.ketidakhadiran = false,
    this.kategori = '',
  });

  factory BarisEkspor.aktivitas({
    required DateTime tanggal,
    required String uraian,
    required String lokasi,
    int? mulaiMenit,
    int? selesaiMenit,
    bool kantor = true,
  }) =>
      BarisEkspor._(
        tanggal: tanggal,
        uraian: uraian,
        lokasi: lokasi,
        mulaiMenit: mulaiMenit,
        selesaiMenit: selesaiMenit,
        kantor: kantor,
      );

  factory BarisEkspor.ketidakhadiran({
    required DateTime tanggal,
    required String kategori,
    String keterangan = '',
  }) =>
      BarisEkspor._(
        tanggal: tanggal,
        uraian: keterangan.isEmpty ? kategori : '$kategori - $keterangan',
        lokasi: '',
        ketidakhadiran: true,
        kategori: kategori,
      );

  int? get totalMenit =>
      mulaiMenit == null ? null : selesaiMenit! - mulaiMenit!;
}

class BulanEkspor {
  final String nama;
  final String jabatan;
  final String namaProgram;
  final String lokasiKerja;
  final String namaPimpinan;
  final String catatan;
  final int tahun;
  final int bulan;
  final int revisi;
  final DateTime tanggalTandaTangan;
  final List<BarisEkspor> rincian;
  final RekapEkspor rekap;

  const BulanEkspor({
    required this.nama,
    required this.jabatan,
    required this.namaProgram,
    required this.lokasiKerja,
    required this.namaPimpinan,
    required this.catatan,
    required this.tahun,
    required this.bulan,
    required this.revisi,
    required this.tanggalTandaTangan,
    required this.rincian,
    required this.rekap,
  });
}
