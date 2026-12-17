import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/data/database.dart' hide Entri, Bulan, Profil;
import 'package:timesheet_balang/domain/errors.dart';
import 'package:timesheet_balang/domain/models.dart';
import 'package:timesheet_balang/services/timesheet_service.dart';

void main() {
  late AppDatabase db;
  late TimesheetService svc;
  const bulan = MonthKey(2026, 12);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    svc = TimesheetService(db);
  });
  tearDown(() async => db.close());

  Future<String> staf() async => (await db.ambilAtauBuatProfil()).id;

  test('tambah aktivitas sah tersimpan; rekap benar', () async {
    final r = await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'Sidang',
        kategori: KategoriEntri.kantor,
        mulaiMenit: 540,
        selesaiMenit: 840);
    expect(r, isA<Ok<Entri>>());
    final ringkasan = await svc.ambilRingkasanBulan(bulan);
    expect(ringkasan.rekap.totalMenit, 300);
    expect(ringkasan.entri, hasLength(1));
  });

  test('bentrok dan tanggal ketidakhadiran ditolak tanpa menulis', () async {
    await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'Sidang',
        kategori: KategoriEntri.kantor,
        mulaiMenit: 540,
        selesaiMenit: 840);
    final bentrok = await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'Bentrok',
        kategori: KategoriEntri.lapangan,
        mulaiMenit: 600,
        selesaiMenit: 700);
    expect((bentrok as Err<Entri>).galat.kode, KodeGalat.waktuBentrok);
    expect((await svc.ambilRingkasanBulan(bulan)).entri, hasLength(1));
  });

  test('ubah tidak bentrok dengan diri sendiri; hapus menghilangkan entri', () async {
    final Ok(:nilai) = await svc.tambahAktivitas(
            bulan: bulan,
            tanggal: DateTime(2026, 12, 16),
            uraian: 'Sidang',
            kategori: KategoriEntri.kantor,
            mulaiMenit: 540,
            selesaiMenit: 840)
        as Ok<Entri>;
    final ubah = await svc.ubahAktivitas(nilai.id,
        uraian: 'Sidang lanjutan', mulaiMenit: 550, selesaiMenit: 850);
    expect(ubah, isA<Ok<Entri>>());
    final hapus = await svc.hapusAktivitas(nilai.id);
    expect(hapus, isA<Ok<void>>());
    expect((await svc.ambilRingkasanBulan(bulan)).entri, isEmpty);
  });

  test('tulis pada bulan terkunci ditolak bulan_terkunci dalam transaksi yang sama', () async {
    final stafId = await staf();
    await svc.simpanProfil(nama: 'Q', jabatan: 'Q', namaProgram: 'Q', lokasiKerja: 'Q', namaPimpinan: 'Q');
    await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.izin,
        mulai: DateTime(2026, 12, 21),
        selesai: DateTime(2026, 12, 21),
        keterangan: 'Keperluan keluarga');
    await svc.kunciBulan(bulan);
    final tolak = await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'X',
        kategori: KategoriEntri.kantor);
    expect((tolak as Err<Entri>).galat.kode, KodeGalat.bulanTerkunci);
    // Kunci mengunci seluruh bulan: status tersimpan.
    final b = await db.cariBulan(stafId, 2026, 12);
    expect(b!.status, 'siap_kirim');
  });

  test('bulan kosong tidak dapat dikunci', () async {
    final r = await svc.kunciBulan(bulan);
    expect((r as Err<Bulan>).galat.kode, KodeGalat.bulanKosong);
  });

  test('profil belum lengkap memblokir penguncian dengan daftar kolom', () async {
    await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'X',
        kategori: KategoriEntri.kantor);
    final r = await svc.kunciBulan(bulan);
    final galat = (r as Err<Bulan>).galat;
    expect(galat.kode, KodeGalat.profilBelumLengkap);
    final kolom = (galat.detail as List<String>);
    expect(kolom, containsAll(['nama', 'jabatan', 'nama program', 'lokasi kerja']));
  });

  test('kunci membekukan snapshot; konfirmasi ya menjadi Terkirim; buka kembali; revisi naik', () async {
    final stafId = await staf();
    await svc.simpanProfil(
        nama: 'Qalbi Qadrianto',
        jabatan: 'Staf Riset',
        namaProgram: 'Program Burung',
        lokasiKerja: 'Bantaeng',
        namaPimpinan: 'Junaedi Hambali');
    await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'X',
        kategori: KategoriEntri.kantor);
    await svc.simpanCatatanBulan(bulan, 'Catatan uji');
    await svc.kunciBulan(bulan);

    // Ubah profil sesudah kunci: snapshot tidak berubah.
    await svc.simpanProfil(
        nama: 'Qalbi Qadrianto',
        jabatan: 'Staf Riset Senior',
        namaProgram: 'Program Burung',
        lokasiKerja: 'Bantaeng',
        namaPimpinan: 'Junaedi Hambali');
    var b = await db.cariBulan(stafId, 2026, 12);
    expect(b!.snapshotJabatan, 'Staf Riset');
    expect(b.snapshotCatatan, 'Catatan uji');
    expect(b.status, 'siap_kirim');

    // Jawaban belum: tetap Siap kirim.
    await svc.konfirmasiTerkirim(bulan, sudahTerkirim: false);
    b = await db.cariBulan(stafId, 2026, 12);
    expect(b!.status, 'siap_kirim');

    // Jawaban ya: Terkirim dengan waktu konfirmasi.
    await svc.konfirmasiTerkirim(bulan, sudahTerkirim: true);
    b = await db.cariBulan(stafId, 2026, 12);
    expect(b!.status, 'terkirim');
    expect(b.sentConfirmedAt, isNotNull);

    // Buka kembali: Draf, snapshot dibuang, revisi tetap 1.
    await svc.bukaKembali(bulan);
    b = await db.cariBulan(stafId, 2026, 12);
    expect(b!.status, 'draf');
    expect(b.snapshotNama, isNull);
    expect(b.revisi, 1);

    // Kunci ulang: revisi 2.
    await svc.kunciBulan(bulan);
    b = await db.cariBulan(stafId, 2026, 12);
    expect(b!.revisi, 2);

    // Riwayat tercatat.
    final riwayat = await (db.select(db.riwayatStatus).get());
    final peristiwa = riwayat.map((r) => r.peristiwa).toList();
    expect(peristiwa, containsAll(['dikunci', 'terkirim_dikonfirmasi', 'dibuka_kembali']));
  });

  test('ketidakhadiran: rentang Sen-Jum, lintas bulan terpecah, akhir pekan ditolak, bentrok ditolak', () async {
    // 24 Des 2026 Kamis s.d. 28 Des Senin: hanya Kamis+Senin (akhir pekan dilewati).
    final r = await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.cuti,
        mulai: DateTime(2026, 12, 24),
        selesai: DateTime(2026, 12, 28),
        keterangan: '');
    final Ok(:nilai) = r as Ok<List<Entri>>;
    expect(nilai.map((e) => e.tanggal.day), [24, 25, 28]);
    expect(nilai.first.kelompokId, nilai.last.kelompokId);

    // Rentang lintas bulan diuji lewat pintu kedua: Januari 2027 saja
    // supaya tidak bertrok dengan hitungan izin Desember di bawah.
    final lintas = await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.izin,
        mulai: DateTime(2027, 1, 1),
        selesai: DateTime(2027, 1, 4),
        keterangan: 'Keluarga');
    final Ok lintasOk = lintas as Ok<List<Entri>>;
    expect(lintasOk.nilai.map((e) => e.tanggal.month).toSet(), {1});
    expect(lintasOk.nilai.map((e) => e.tanggal.day), [1, 4]);

    // Rentang hanya akhir pekan ditolak seluruhnya.
    final akhirPekan = await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.cuti,
        mulai: DateTime(2026, 12, 5),
        selesai: DateTime(2026, 12, 6),
        keterangan: '');
    expect((akhirPekan as Err<List<Entri>>).galat.kode, KodeGalat.rentangAkhirPekan);

    // Keterangan wajib Izin.
    final wajib = await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.izin,
        mulai: DateTime(2026, 12, 30),
        selesai: DateTime(2026, 12, 30),
        keterangan: ' ');
    expect((wajib as Err<List<Entri>>).galat.kode, KodeGalat.keteranganWajib);

    // Bentrok tanggal dengan aktivitas: seluruh rentang ditolak.
    await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 23),
        uraian: 'Kerja',
        kategori: KategoriEntri.kantor);
    final bentrok = await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.sakit,
        mulai: DateTime(2026, 12, 22),
        selesai: DateTime(2026, 12, 23),
        keterangan: 'Demam');
    expect((bentrok as Err<List<Entri>>).galat.kode, KodeGalat.tanggalBentrokAktivitas);
  });

  test('ubah/hapus ketidakhadiran per tanggal dan seluruh kelompok', () async {
    await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.cuti,
        mulai: DateTime(2026, 12, 24),
        selesai: DateTime(2026, 12, 28),
        keterangan: '');
    final ringkasan = await svc.ambilRingkasanBulan(bulan);
    final kelompokId = ringkasan.entri.first.kelompokId!;
    final satu = ringkasan.entri.first;

    // Ubah satu tanggal saja.
    final ubah = await svc.ubahKetidakhadiran(satu.id, jenis: KategoriEntri.izin, keterangan: 'Keperluan');
    expect(ubah, isA<Ok<void>>());
    final sesudah = (await svc.ambilRingkasanBulan(bulan)).entri;
    expect(sesudah.where((e) => e.kategori == KategoriEntri.izin), hasLength(1));

    // Ubah seluruh kelompok kembali Cuti.
    await svc.ubahKelompokKetidakhadiran(kelompokId, jenis: KategoriEntri.cuti, keterangan: '');
    final semua = (await svc.ambilRingkasanBulan(bulan)).entri;
    expect(semua.where((e) => e.kategori == KategoriEntri.cuti), hasLength(3));

    // Hapus satu tanggal.
    await svc.hapusKetidakhadiran(semua.first.id);
    expect((await svc.ambilRingkasanBulan(bulan)).entri, hasLength(2));

    // Hapus seluruh kelompok.
    await svc.hapusKelompokKetidakhadiran(kelompokId);
    expect((await svc.ambilRingkasanBulan(bulan)).entri, isEmpty);
  });

  test('rentang lintas bulan dipecah per bulan dengan satu kelompok', () async {
    final r = await svc.tambahKetidakhadiran(
        jenis: KategoriEntri.izin,
        mulai: DateTime(2026, 12, 30),
        selesai: DateTime(2027, 1, 4),
        keterangan: 'Keluarga');
    final Ok(:nilai) = r as Ok<List<Entri>>;
    expect(nilai.map((e) => '${e.tanggal.year}-${e.tanggal.month}').toSet().length, 2);
    expect(nilai.map((e) => e.tanggal.day), [30, 31, 1, 4]);
    expect(nilai.map((e) => e.kelompokId).toSet(), hasLength(1));
    final des = await svc.ambilRingkasanBulan(bulan);
    expect(des.rekap.hariIzin, 2);
    final jan = await svc.ambilRingkasanBulan(const MonthKey(2027, 1));
    expect(jan.rekap.hariIzin, 2);
  });

  test('catatan bulan: milik bulan, baca-saja sesudah kunci', () async {
    await svc.simpanProfil(
        nama: 'Q', jabatan: 'Q', namaProgram: 'Q', lokasiKerja: 'Q', namaPimpinan: 'Junaedi Hambali');
    await svc.tambahAktivitas(
        bulan: bulan,
        tanggal: DateTime(2026, 12, 16),
        uraian: 'X',
        kategori: KategoriEntri.kantor);
    await svc.simpanCatatanBulan(bulan, 'Catatan Des');
    await svc.kunciBulan(bulan);
    final tolak = await svc.simpanCatatanBulan(bulan, 'Coba ubah');
    expect((tolak as Err<void>).galat.kode, KodeGalat.bulanTerkunci);
    final stafId = await staf();
    expect((await db.cariBulan(stafId, 2026, 12))!.catatan, 'Catatan Des');
  });

  test('kolom profil kosong; trim; nama pimpinan bawaan', () async {
    final profil = await svc.ambilProfil();
    expect(profil.namaPimpinan, 'Junaedi Hambali');
    await svc.simpanProfil(nama: '  ', jabatan: 'J', namaProgram: 'P', lokasiKerja: 'L', namaPimpinan: 'Pak Ban');
    final sesudah = await svc.ambilProfil();
    expect(sesudah.nama, ''); // hanya spasi = kosong
    expect(sesudah.namaPimpinan, 'Pak Ban');
    expect(await svc.kolomProfilKosong(), contains('nama'));
  });
}

String? kolomProfilKosongText(TimesheetService svc) => null;