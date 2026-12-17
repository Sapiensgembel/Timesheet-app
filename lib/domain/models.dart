/// Domain murni Dart. Tidak mengimpor Flutter, Drift, atau paket berkas.
library;

/// Kunci bulan timesheet: tahun 2000-2100, bulan 1-12.
class MonthKey {
  final int tahun;
  final int bulan;

  const MonthKey(this.tahun, this.bulan)
      : assert(tahun >= 2000 && tahun <= 2100),
        assert(bulan >= 1 && bulan <= 12);

  /// Geser beberapa bulan; Desember ke Januari menaikkan tahun.
  MonthKey geser(int delta) {
    var total = tahun * 12 + (bulan - 1) + delta;
    return MonthKey(total ~/ 12, total % 12 + 1);
  }

  DateTime get tanggalAwal => DateTime(tahun, bulan);
  int get jumlahHari => DateTime(tahun, bulan + 1, 0).day;
  bool contains(DateTime t) => t.year == tahun && t.month == bulan;

  @override
  bool operator ==(Object other) =>
      other is MonthKey && other.tahun == tahun && other.bulan == bulan;

  @override
  int get hashCode => Object.hash(tahun, bulan);

  @override
  String toString() => 'MonthKey($tahun, $bulan)';
}

enum StatusBulan { draf, siapKirim, terkirim }

enum JenisEntri { aktivitas, ketidakhadiran }

enum KategoriEntri { kantor, lapangan, cuti, izin, sakit }

/// Entri gabungan aktivitas dan ketidakhadiran (PRD backend 4.6).
/// Tanggal adalah tanggal kalender; jam adalah menit dari tengah malam.
class Entri {
  final String id;
  final String bulanId;
  final String stafId;
  final JenisEntri jenisEntri;
  final DateTime tanggal;
  final KategoriEntri kategori;
  final String uraian;
  final String lokasi;
  final String keterangan;
  final String? kelompokId;
  final int? mulaiMenit;
  final int? selesaiMenit;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Entri({
    required this.id,
    required this.bulanId,
    required this.stafId,
    required this.jenisEntri,
    required this.tanggal,
    required this.kategori,
    this.uraian = '',
    this.lokasi = '',
    this.keterangan = '',
    this.kelompokId,
    this.mulaiMenit,
    this.selesaiMenit,
    required this.createdAt,
    DateTime? updatedAt,
  })  : assert(jenisEntri == JenisEntri.aktivitas || kelompokId != null),
        updatedAt = updatedAt ?? createdAt;

  bool get berjam => mulaiMenit != null && selesaiMenit != null;
  int? get totalMenit => berjam ? selesaiMenit! - mulaiMenit! : null;
  bool get akhirPekan =>
      tanggal.weekday == DateTime.saturday || tanggal.weekday == DateTime.sunday;

  Entri salin({
    String? uraian,
    String? lokasi,
    String? keterangan,
    KategoriEntri? kategori,
    int? mulaiMenit,
    int? selesaiMenit,
    bool hapusJam = false,
    DateTime? waktuUbah,
  }) =>
      Entri(
        id: id,
        bulanId: bulanId,
        stafId: stafId,
        jenisEntri: jenisEntri,
        tanggal: tanggal,
        kategori: kategori ?? this.kategori,
        uraian: uraian ?? this.uraian,
        lokasi: lokasi ?? this.lokasi,
        keterangan: keterangan ?? this.keterangan,
        kelompokId: kelompokId,
        mulaiMenit: hapusJam ? null : (mulaiMenit ?? this.mulaiMenit),
        selesaiMenit: hapusJam ? null : (selesaiMenit ?? this.selesaiMenit),
        createdAt: createdAt,
        updatedAt: waktuUbah ?? updatedAt,
      );
}

/// Profil staf satu HP (PRD backend 4.2).
class Profil {
  final String id;
  final String nama;
  final String jabatan;
  final String namaProgram;
  final String lokasiKerja;
  final String namaPimpinan;
  final String? fotoPath;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Profil({
    required this.id,
    this.nama = '',
    this.jabatan = '',
    this.namaProgram = '',
    this.lokasiKerja = '',
    this.namaPimpinan = 'Junaedi Hambali',
    this.fotoPath,
    required this.createdAt,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? createdAt;
}

/// Bulan timesheet + snapshot terkunci (PRD backend 4.3).
class Bulan {
  final String id;
  final String stafId;
  final int tahun;
  final int bulan;
  final StatusBulan status;
  final String catatan;
  final int revisi;
  final Map<String, String>? snapshot; // kunci: nama, jabatan, namaProgram, lokasiKerja, namaPimpinan, catatan
  final DateTime? lockedAt;
  final DateTime? sentConfirmedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Bulan({
    required this.id,
    required this.stafId,
    required this.tahun,
    required this.bulan,
    this.status = StatusBulan.draf,
    this.catatan = '',
    this.revisi = 1,
    this.snapshot,
    this.lockedAt,
    this.sentConfirmedAt,
    required this.createdAt,
    DateTime? updatedAt,
  })  : assert(revisi >= 1),
        updatedAt = updatedAt ?? createdAt;

  MonthKey get kunci => MonthKey(tahun, bulan);
  bool get terkunci => status != StatusBulan.draf;
}

/// Rekap bulan dari entri (PRD backend 7). Semua dari menit persis dan tanggal unik.
class RekapBulan {
  final int totalMenit;
  final int hariKerja;
  final int hariLapangan;
  final int hariKantor;
  final int hariCuti;
  final int hariIzin;
  final int hariSakit;
  final int jumlahAktivitas;
  final int jumlahTanpaJam;

  const RekapBulan({
    required this.totalMenit,
    required this.hariKerja,
    required this.hariLapangan,
    required this.hariKantor,
    required this.hariCuti,
    required this.hariIzin,
    required this.hariSakit,
    required this.jumlahAktivitas,
    required this.jumlahTanpaJam,
  });

  static const kosong = RekapBulan(
      totalMenit: 0,
      hariKerja: 0,
      hariLapangan: 0,
      hariKantor: 0,
      hariCuti: 0,
      hariIzin: 0,
      hariSakit: 0,
      jumlahAktivitas: 0,
      jumlahTanpaJam: 0);
}