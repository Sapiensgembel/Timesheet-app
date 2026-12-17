/// Layanan aplikasi Timesheet Balang: aturan domain ditegakkan di sini,
/// dalam transaksi Drift yang sama dengan penulisannya (PRD backend bagian 9).
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart' as uuid_pkg;

import '../data/database.dart' as data;
import '../domain/errors.dart';
import '../domain/models.dart';
import '../domain/rekap.dart';
import '../domain/status.dart';
import '../domain/validation.dart';

/// Ringkasan bulan untuk tampilan.
class BulanRingkasan {
  final Bulan? bulan;
  final List<Entri> entri;
  final RekapBulan rekap;

  const BulanRingkasan(this.bulan, this.entri, this.rekap);
}

/// Ringkasan panel konfirmasi kunci (PRD backend 9.3).
class PanelKunci {
  final int jumlahAktivitas;
  final int totalMenit;
  final int hariLapangan;
  final int hariKantor;
  final int hariCuti;
  final int hariIzin;
  final int hariSakit;
  final int jumlahTanpaJam;
  final String catatan;
  final int revisi;
  final List<String> kolomKosong;

  const PanelKunci({
    required this.jumlahAktivitas,
    required this.totalMenit,
    required this.hariLapangan,
    required this.hariKantor,
    required this.hariCuti,
    required this.hariIzin,
    required this.hariSakit,
    required this.jumlahTanpaJam,
    required this.catatan,
    required this.revisi,
    required this.kolomKosong,
  });
}

const _pesanTerkunci =
    'Timesheet bulan ini sudah dikunci dan tidak bisa diubah. Buka kembali dulu bila perlu diperbaiki.';

class TimesheetService {
  final data.AppDatabase db;
  TimesheetService(this.db);

  static final _uuidGen = uuid_pkg.Uuid();

  // ---------- Profil ----------

  Future<Profil> ambilProfil() async => _profilDomain(await db.ambilAtauBuatProfil());

  Future<void> simpanProfil({
    required String nama,
    required String jabatan,
    required String namaProgram,
    required String lokasiKerja,
    required String namaPimpinan,
  }) async {
    final profil = await db.ambilAtauBuatProfil();
    final q = db.update(db.profils)..where((p) => p.id.equals(profil.id));
    await q.write(data.ProfilsCompanion(
      nama: Value(nama.trim()),
      jabatan: Value(jabatan.trim()),
      namaProgram: Value(namaProgram.trim()),
      lokasiKerja: Value(lokasiKerja.trim()),
      namaPimpinan: Value(namaPimpinan.trim()),
      updatedAt: Value(_kini()),
    ));
  }

  /// Kolom profil wajib yang belum terisi, lowercase untuk pesan (PRD 8.2).
  Future<List<String>> kolomProfilKosong() async {
    final p = await db.ambilAtauBuatProfil();
    final kolom = {
      'nama': p.nama,
      'jabatan': p.jabatan,
      'nama program': p.namaProgram,
      'lokasi kerja': p.lokasiKerja,
      'nama pimpinan': p.namaPimpinan,
    };
    return [for (final e in kolom.entries) if (e.value.trim().isEmpty) e.key];
  }

  // ---------- Bulan dan entri ----------

  /// Ringkasan bulan terpilih; bulan tanpa baris tidak menulis apa pun.
  Future<BulanRingkasan> ambilRingkasanBulan(MonthKey kunci) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    final entri = await _entriDomainBulan(stafId, kunci);
    return BulanRingkasan(
        baris == null ? null : _bulanDomain(baris), _urutkan(entri), hitungRekap(entri));
  }

  Future<List<Bulan>> daftarBulan() async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    return (await db.daftarBulan(stafId)).map(_bulanDomain).toList();
  }

  // ---------- Aktivitas ----------

  Future<Result<Entri>> tambahAktivitas({
    required MonthKey bulan,
    required DateTime tanggal,
    required String uraian,
    required KategoriEntri kategori,
    String lokasi = '',
    int? mulaiMenit,
    int? selesaiMenit,
  }) async {
    return _tulisDenganCekDraf(bulan, () async {
      final stafId = (await db.ambilAtauBuatProfil()).id;
      final bulanId = await db.pastikanAdaBulan(stafId, bulan.tahun, bulan.bulan);
      final entriBulan = await _entriDomainBulan(stafId, bulan);
      final galat = validasiAktivitas(
        bulan: bulan,
        tanggal: tanggal,
        uraian: uraian,
        kategori: kategori,
        lokasi: lokasi,
        mulaiMenit: mulaiMenit,
        selesaiMenit: selesaiMenit,
        entriBulan: entriBulan,
      );
      if (galat != null) return Err(galat);
      final id = _uuid();
      await db.tulisEntriBaru(
        id: id,
        bulanId: bulanId,
        stafId: stafId,
        jenisEntri: 'aktivitas',
        tanggal: _iso(tanggal),
        kategori: kategori.name,
        uraian: uraian.trim(),
        lokasi: lokasi.trim(),
        mulaiMenit: mulaiMenit,
        selesaiMenit: selesaiMenit,
      );
      return Ok(_entriDomain((await _entriById(id))!));
    });
  }

  Future<Result<Entri>> ubahAktivitas(
    String id, {
    String? uraian,
    KategoriEntri? kategori,
    String? lokasi,
    int? mulaiMenit,
    int? selesaiMenit,
    bool hapusJam = false,
  }) async {
    final baris = await _entriById(id);
    if (baris == null) return _galatEntriTidakAda<Entri>();
    final tanggal = _parseTanggal(baris.tanggal);
    final kunci = MonthKey(tanggal.year, tanggal.month);
    return _tulisDenganCekDraf(kunci, () async {
      final stafId = (await db.ambilAtauBuatProfil()).id;
      final galat = validasiAktivitas(
        bulan: kunci,
        tanggal: tanggal,
        uraian: uraian ?? baris.uraian ?? '',
        kategori: kategori ?? _kategoriDomain(baris.kategori),
        lokasi: lokasi ?? baris.lokasi ?? '',
        mulaiMenit: hapusJam ? null : (mulaiMenit ?? baris.mulaiMenit),
        selesaiMenit: hapusJam ? null : (selesaiMenit ?? baris.selesaiMenit),
        idDiri: id,
        entriBulan: await _entriDomainBulan(stafId, kunci),
      );
      if (galat != null) return Err(galat);
      final q = db.update(db.entri)..where((e) => e.id.equals(id));
      await q.write(data.EntriCompanion(
        uraian: Value((uraian ?? baris.uraian ?? '').trim()),
        kategori: Value((kategori ?? _kategoriDomain(baris.kategori)).name),
        lokasi: Value((lokasi ?? baris.lokasi ?? '').trim()),
        mulaiMenit: Value(hapusJam ? null : (mulaiMenit ?? baris.mulaiMenit)),
        selesaiMenit: Value(hapusJam ? null : (selesaiMenit ?? baris.selesaiMenit)),
        updatedAt: Value(_kini()),
      ));
      return Ok(_entriDomain((await _entriById(id))!));
    });
  }

  Future<Result<void>> hapusAktivitas(String id) async {
    final baris = await _entriById(id);
    if (baris == null) return _galatEntriTidakAda<void>();
    final tanggal = _parseTanggal(baris.tanggal);
    return _tulisDenganCekDraf(MonthKey(tanggal.year, tanggal.month), () async {
      await (db.delete(db.entri)..where((e) => e.id.equals(id))).go();
      return const Ok(null);
    });
  }

  // ---------- Ketidakhadiran ----------

  /// Rentang dipecah per tanggal Senin-Jumat, lintas bulan, satu transaksi.
  Future<Result<List<Entri>>> tambahKetidakhadiran({
    required KategoriEntri jenis,
    required DateTime mulai,
    required DateTime selesai,
    required String keterangan,
  }) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final tanggal = kembangkanRentangKetidakhadiran(mulai, selesai);
    final kunciTersentuh = tanggal.map((t) => MonthKey(t.year, t.month)).toSet();
    final entriSemua = <Entri>[];
    for (final k in kunciTersentuh) {
      final baris = await db.cariBulan(stafId, k.tahun, k.bulan);
      if (baris != null && baris.status != 'draf') {
        return Err(GalatDomain(
            KodeGalat.rentangMenyentuhBulanTerkunci,
            'Rentang ini masuk ke bulan yang sudah dikunci. Seluruh rentang dibatalkan.',
            detail: k));
      }
      entriSemua.addAll(await _entriDomainBulan(stafId, k));
    }
    final galat = validasiRentangKetidakhadiran(
        jenis: jenis, mulai: mulai, selesai: selesai, keterangan: keterangan, entriSemua: entriSemua);
    if (galat != null) return Err(galat);
    final kelompokId = _uuid();
    final hasil = <Entri>[];
    await db.transaction(() async {
      for (final t in tanggal) {
        final bulanId = await db.pastikanAdaBulan(stafId, t.year, t.month);
        final id = _uuid();
        await db.tulisEntriBaru(
          id: id,
          bulanId: bulanId,
          stafId: stafId,
          jenisEntri: 'ketidakhadiran',
          tanggal: _iso(t),
          kategori: jenis.name,
          keterangan: keterangan.trim(),
          kelompokId: kelompokId,
        );
        hasil.add(_entriDomain((await _entriById(id))!));
      }
    });
    return Ok(hasil);
  }

  Future<Result<void>> ubahKetidakhadiran(String id,
      {required KategoriEntri jenis, required String keterangan}) async {
    final baris = await _entriById(id);
    if (baris == null) return _galatEntriTidakAda<void>();
    return _tulisKetidakhadiran(id, () async {
      final galat = validasiRentangKetidakhadiran(
          jenis: jenis,
          mulai: _parseTanggal(baris.tanggal),
          selesai: _parseTanggal(baris.tanggal),
          keterangan: keterangan,
          entriSemua: const []);
      if (galat != null) return Err(galat);
      final q = db.update(db.entri)..where((e) => e.id.equals(id));
      await q.write(data.EntriCompanion(
          kategori: Value(jenis.name), keterangan: Value(keterangan.trim()), updatedAt: Value(_kini())));
      return const Ok(null);
    });
  }

  Future<Result<void>> ubahKelompokKetidakhadiran(String kelompokId,
      {required KategoriEntri jenis, required String keterangan}) async {
    final barisan =
        await (db.select(db.entri)..where((e) => e.kelompokId.equals(kelompokId))).get();
    if (barisan.isEmpty) return _galatEntriTidakAda<void>();
    final tgl0 = _parseTanggal(barisan.first.tanggal);
    final galat = validasiRentangKetidakhadiran(
        jenis: jenis, mulai: tgl0, selesai: tgl0, keterangan: keterangan, entriSemua: const []);
    if (galat != null) return Err(galat);
    for (final baris in barisan) {
      final r = await _tulisKetidakhadiran(baris.id, () async {
        final q = db.update(db.entri)..where((e) => e.id.equals(baris.id));
        await q.write(data.EntriCompanion(
            kategori: Value(jenis.name), keterangan: Value(keterangan.trim()), updatedAt: Value(_kini())));
        return const Ok(null);
      });
      if (r is Err) return r;
    }
    return const Ok(null);
  }

  Future<Result<void>> hapusKetidakhadiran(String id) async {
    if (await _entriById(id) == null) return _galatEntriTidakAda<void>();
    return _tulisKetidakhadiran(id, () async {
      await (db.delete(db.entri)..where((e) => e.id.equals(id))).go();
      return const Ok(null);
    });
  }

  Future<Result<void>> hapusKelompokKetidakhadiran(String kelompokId) async {
    final barisan =
        await (db.select(db.entri)..where((e) => e.kelompokId.equals(kelompokId))).get();
    for (final baris in barisan) {
      final r = await hapusKetidakhadiran(baris.id);
      if (r is Err) return r;
    }
    return const Ok(null);
  }

  // ---------- Catatan bulan ----------

  Future<Result<void>> simpanCatatanBulan(MonthKey kunci, String catatan) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    if (baris != null && baris.status != 'draf') return _galatTerkunci<void>();
    final bulanId = await db.pastikanAdaBulan(stafId, kunci.tahun, kunci.bulan);
    final q = db.update(db.bulans)..where((b) => b.id.equals(bulanId));
    await q.write(data.BulansCompanion(catatan: Value(catatan), updatedAt: Value(_kini())));
    return const Ok(null);
  }

  // ---------- Panel kunci dan mesin status (PRD backend 8) ----------

  Future<PanelKunci> siapkanPanelKunci(MonthKey kunci) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final r = await ambilRingkasanBulan(kunci);
    final bulanBaris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    return PanelKunci(
      jumlahAktivitas: r.rekap.jumlahAktivitas,
      totalMenit: r.rekap.totalMenit,
      hariLapangan: r.rekap.hariLapangan,
      hariKantor: r.rekap.hariKantor,
      hariCuti: r.rekap.hariCuti,
      hariIzin: r.rekap.hariIzin,
      hariSakit: r.rekap.hariSakit,
      jumlahTanpaJam: r.rekap.jumlahTanpaJam,
      catatan: bulanBaris?.catatan ?? '',
      revisi: bulanBaris?.revisi ?? 1,
      kolomKosong: await kolomProfilKosong(),
    );
  }

  /// Kunci bulan dalam SATU transaksi (PRD backend 8.2). Tidak membuat berkas.
  Future<Result<Bulan>> kunciBulan(MonthKey kunci) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    if (baris != null && baris.status != 'draf') return _galatTerkunci<Bulan>();
    return db.transaction(() async {
      final entri = await _entriDomainBulan(stafId, kunci);
      if (entri.isEmpty) {
        return Err<Bulan>(const GalatDomain(KodeGalat.bulanKosong,
            'Belum ada aktivitas atau cuti/izin/sakit pada bulan ini. Isi dulu sebelum dikunci.'));
      }
      final kolom = await kolomProfilKosong();
      if (kolom.isNotEmpty) {
        return Err<Bulan>(GalatDomain(
            KodeGalat.profilBelumLengkap, 'Lengkapi dulu di Profil kolom yang belum diisi.',
            detail: kolom));
      }
      final profil = await db.ambilAtauBuatProfil();
      final bulanBaris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
      final bulanId = await db.pastikanAdaBulan(stafId, kunci.tahun, kunci.bulan);
      final revisiBaru =
          (bulanBaris!.lockedAt == null) ? bulanBaris.revisi : bulanBaris.revisi + 1;
      final kini = _kini();
      final q = db.update(db.bulans)..where((b) => b.id.equals(bulanId));
      await q.write(data.BulansCompanion(
        status: const Value('siap_kirim'),
        revisi: Value(revisiBaru),
        snapshotNama: Value(profil.nama),
        snapshotJabatan: Value(profil.jabatan),
        snapshotNamaProgram: Value(profil.namaProgram),
        snapshotLokasiKerja: Value(profil.lokasiKerja),
        snapshotNamaPimpinan: Value(profil.namaPimpinan),
        snapshotCatatan: Value(bulanBaris.catatan),
        lockedAt: Value(kini),
        sentConfirmedAt: const Value(null),
        updatedAt: Value(kini),
      ));
      await _catat(bulanId, stafId, 'dikunci', revisiBaru);
      return Ok<Bulan>(_bulanDomain((await db.cariBulan(stafId, kunci.tahun, kunci.bulan))!));
    });
  }

  Future<Result<Bulan>> konfirmasiTerkirim(MonthKey kunci, {required bool sudahTerkirim}) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    if (baris == null || baris.status != 'siap_kirim') {
      return const Err(GalatDomain(
          KodeGalat.transisiStatusTidakSah, 'Status bulan ini tidak memungkinkan konfirmasi terkirim.'));
    }
    return db.transaction(() async {
      if (sudahTerkirim) {
        if (!transisiSah(StatusBulan.siapKirim, StatusBulan.terkirim)) {
          return const Err<Bulan>(GalatDomain(KodeGalat.transisiStatusTidakSah,
              'Status bulan ini tidak memungkinkan konfirmasi terkirim.'));
        }
        final kini = _kini();
        final q = db.update(db.bulans)..where((b) => b.id.equals(baris.id));
        await q.write(data.BulansCompanion(
            status: const Value('terkirim'), sentConfirmedAt: Value(kini), updatedAt: Value(kini)));
        await _catat(baris.id, stafId, 'terkirim_dikonfirmasi', baris.revisi);
      } else {
        await _catat(baris.id, stafId, 'belum_terkirim', baris.revisi);
      }
      return Ok<Bulan>(_bulanDomain((await db.cariBulan(stafId, kunci.tahun, kunci.bulan))!));
    });
  }

  Future<Result<Bulan>> bukaKembali(MonthKey kunci) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    if (baris == null || baris.status == 'draf') {
      return const Err(GalatDomain(
          KodeGalat.transisiStatusTidakSah, 'Hanya bulan terkunci yang dapat dibuka kembali.'));
    }
    return db.transaction(() async {
      final kini = _kini();
      final q = db.update(db.bulans)..where((b) => b.id.equals(baris.id));
      await q.write(data.BulansCompanion(
        status: const Value('draf'),
        snapshotNama: const Value(null),
        snapshotJabatan: const Value(null),
        snapshotNamaProgram: const Value(null),
        snapshotLokasiKerja: const Value(null),
        snapshotNamaPimpinan: const Value(null),
        snapshotCatatan: const Value(null),
        sentConfirmedAt: Value<int?>(null),
        updatedAt: Value(kini),
      ));
      await _catat(baris.id, stafId, 'dibuka_kembali', baris.revisi);
      return Ok<Bulan>(_bulanDomain((await db.cariBulan(stafId, kunci.tahun, kunci.bulan))!));
    });
  }

  /// Peristiwa dibagikan dicatat saat menu bagikan dibuka; bukan bukti terkirim.
  Future<void> catatDibagikan(MonthKey kunci, {required bool pdf, required bool xlsx}) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    if (baris == null) return;
    final format = [if (pdf) 'pdf', if (xlsx) 'xlsx'].join('+');
    await _catat(baris.id, stafId, 'dibagikan', baris.revisi, detail: format.isEmpty ? null : format);
  }

  // ---------- Pemantauan status dalam transaksi yang sama ----------

  Future<Result<T>> _tulisDenganCekDraf<T>(MonthKey kunci, Future<Result<T>> Function() tulis) async {
    final stafId = (await db.ambilAtauBuatProfil()).id;
    final baris = await db.cariBulan(stafId, kunci.tahun, kunci.bulan);
    if (baris != null && baris.status != 'draf') return _galatTerkunci<T>();
    return tulis();
  }

  Future<Result<T>> _tulisKetidakhadiran<T>(String entriId, Future<Result<T>> Function() tulis) async {
    final baris = await _entriById(entriId);
    final bulanId = baris!.bulanId;
    final bulanBaris = await (db.select(db.bulans)..where((b) => b.id.equals(bulanId))).getSingle();
    if (bulanBaris.status != 'draf') return _galatTerkunci<T>();
    return tulis();
  }

  Err<T> _galatTerkunci<T>() => Err(const GalatDomain(KodeGalat.bulanTerkunci, _pesanTerkunci));

  Err<T> _galatEntriTidakAda<T>() =>
      const Err(GalatDomain(KodeGalat.penyimpananGagal, 'Entri tidak ditemukan.'));

  Future<void> _catat(String bulanId, String stafId, String peristiwa, int revisi,
      {String? detail}) async {
    final id = _uuid();
    final kini = _kini();
    final d = detail == null ? 'NULL' : "'$detail'";
    await db.customStatement(
        'INSERT INTO riwayat_status (id, bulan_id, staf_id, peristiwa, revisi, detail, created_at) '
        "VALUES ('$id', '$bulanId', '$stafId', '$peristiwa', $revisi, $d, $kini)");
  }

  // ---------- Pemetaan baris DB ke domain ----------

  Future<List<Entri>> _entriDomainBulan(String stafId, MonthKey kunci) async {
    final q = db.select(db.entri)
      ..where((e) => e.stafId.equals(stafId) &
          e.tanggal.like('${kunci.tahun}-${kunci.bulan.toString().padLeft(2, '0')}-%'));
    final barisan = await q.get();
    return _urutkan(barisan.map(_entriDomain).toList());
  }

  Future<data.EntriData?> _entriById(String id) async {
    final q = db.select(db.entri)..where((e) => e.id.equals(id));
    return q.getSingleOrNull();
  }

  List<Entri> _urutkan(List<Entri> entri) {
    int skor(Entri e) =>
        e.jenisEntri == JenisEntri.ketidakhadiran ? 3 : (e.berjam ? 0 : 1);
    entri.sort((a, b) {
      final ta = DateTime(a.tanggal.year, a.tanggal.month, a.tanggal.day);
      final tb = DateTime(b.tanggal.year, b.tanggal.month, b.tanggal.day);
      final c = ta.compareTo(tb);
      if (c != 0) return c;
      final s = skor(a).compareTo(skor(b));
      if (s != 0) return s;
      final j = (a.mulaiMenit ?? 0).compareTo(b.mulaiMenit ?? 0);
      if (j != 0) return j;
      return a.createdAt.compareTo(b.createdAt);
    });
    return entri;
  }

  Entri _entriDomain(data.EntriData baris) => Entri(
        id: baris.id,
        bulanId: baris.bulanId,
        stafId: baris.stafId,
        jenisEntri:
            baris.jenisEntri == 'aktivitas' ? JenisEntri.aktivitas : JenisEntri.ketidakhadiran,
        tanggal: _parseTanggal(baris.tanggal),
        kategori: _kategoriDomain(baris.kategori),
        uraian: baris.uraian ?? '',
        lokasi: baris.lokasi ?? '',
        keterangan: baris.keterangan ?? '',
        kelompokId: baris.kelompokId,
        mulaiMenit: baris.mulaiMenit,
        selesaiMenit: baris.selesaiMenit,
        createdAt: _msDate(baris.createdAt),
        updatedAt: _msDate(baris.updatedAt),
      );

  Profil _profilDomain(data.Profil baris) => Profil(
        id: baris.id,
        nama: baris.nama,
        jabatan: baris.jabatan,
        namaProgram: baris.namaProgram,
        lokasiKerja: baris.lokasiKerja,
        namaPimpinan: baris.namaPimpinan,
        fotoPath: baris.fotoPath,
        createdAt: _msDate(baris.createdAt),
        updatedAt: _msDate(baris.updatedAt),
      );

  Bulan _bulanDomain(data.Bulan baris) => Bulan(
        id: baris.id,
        stafId: baris.stafId,
        tahun: baris.tahun,
        bulan: baris.bulan,
        status: _statusDomain(baris.status),
        catatan: baris.catatan,
        revisi: baris.revisi,
        snapshot: baris.snapshotNama == null
            ? null
            : {
                'nama': baris.snapshotNama ?? '',
                'jabatan': baris.snapshotJabatan ?? '',
                'namaProgram': baris.snapshotNamaProgram ?? '',
                'lokasiKerja': baris.snapshotLokasiKerja ?? '',
                'namaPimpinan': baris.snapshotNamaPimpinan ?? '',
                'catatan': baris.snapshotCatatan ?? '',
              },
        lockedAt: baris.lockedAt == null ? null : _msDate(baris.lockedAt!),
        sentConfirmedAt: baris.sentConfirmedAt == null ? null : _msDate(baris.sentConfirmedAt!),
        createdAt: _msDate(baris.createdAt),
        updatedAt: _msDate(baris.updatedAt),
      );
}

// ---------- Pembantu statis murni ----------

KategoriEntri _kategoriDomain(String s) =>
    {for (final k in KategoriEntri.values) k.name: k}[s] ?? KategoriEntri.kantor;

StatusBulan _statusDomain(String s) => {
      'draf': StatusBulan.draf,
      'siap_kirim': StatusBulan.siapKirim,
      'terkirim': StatusBulan.terkirim,
    }[s] ??
    StatusBulan.draf;

DateTime _parseTanggal(String iso) {
  final p = iso.split('-');
  return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
}

DateTime _msDate(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);

String _iso(DateTime t) =>
    '${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';

int _kini() => DateTime.now().millisecondsSinceEpoch;

String _uuid() => TimesheetService._uuidGen.v4();