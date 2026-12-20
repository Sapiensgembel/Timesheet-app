/// Galat terstruktur PRD backend 8.4: kode stabil + pesan Indonesia persis.
/// shortcut: pesan berisi placeholder [bulan dsb.] diisi layanan/tampilan.
enum KodeGalat {
  bulanTerkunci('bulan_terkunci'),
  bulanKosong('bulan_kosong'),
  profilBelumLengkap('profil_belum_lengkap'),
  uraianKosong('uraian_kosong'),
  uraianTerlaluPanjang('uraian_terlalu_panjang'),
  lokasiTerlaluPanjang('lokasi_terlalu_panjang'),
  keteranganTerlaluPanjang('keterangan_terlalu_panjang'),
  tanggalDiLuarBulan('tanggal_di_luar_bulan'),
  jamTidakLengkap('jam_tidak_lengkap'),
  jamTerbalik('jam_terbalik'),
  waktuBentrok('waktu_bentrok'),
  tanggalKetidakhadiran('tanggal_ketidakhadiran'),
  tanggalBentrokAktivitas('tanggal_bentrok_aktivitas'),
  tanggalBentrokKetidakhadiran('tanggal_bentrok_ketidakhadiran'),
  keteranganWajib('keterangan_wajib'),
  tanggalSelesaiSebelumMulai('tanggal_selesai_sebelum_mulai'),
  rentangAkhirPekan('rentang_akhir_pekan'),
  rentangMenyentuhBulanTerkunci('rentang_menyentuh_bulan_terkunci'),
  rentangTerlaluPanjang('rentang_terlalu_panjang'),
  transisiStatusTidakSah('transisi_status_tidak_sah'),
  berkasTidakDipilih('berkas_tidak_dipilih'),
  eksporGagal('ekspor_gagal'),
  backupTidakValid('backup_tidak_valid'),
  penyimpananGagal('penyimpanan_gagal');

  final String nilai;
  const KodeGalat(this.nilai);

  @override
  String toString() => nilai;
}

class GalatDomain implements Exception {
  final KodeGalat kode;
  final String pesan; // pesan pengguna Bahasa Indonesia, siap tampil
  final Object? detail; // aman untuk tampilan: kolom kosong, tanggal bentrok

  const GalatDomain(this.kode, this.pesan, {this.detail});

  @override
  String toString() => 'GalatDomain($kode): $pesan';
}

/// Result terstruktur layanan.
sealed class Result<T> {
  const Result();

  /// Galat bila Err, null bila Ok. Extension agar nggak perlu narrowing generik.
  GalatDomain? get galat => this is Err ? (this as Err<T>).galat : null;

  /// Nilai bila Ok.
  T? get nilai => this is Ok<T> ? (this as Ok<T>).nilai : null;
}

class Ok<T> extends Result<T> {
  final T nilai;
  const Ok(this.nilai);
}

class Err<T> extends Result<T> {
  final GalatDomain galat;
  const Err(this.galat);
}