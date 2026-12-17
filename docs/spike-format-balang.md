# Spike format Balang — catatan contoh emas

Sumber: `Timesheet_Nurdiana.xlsx` (terbaca `openpyxl`, 17 Desember 2026). Semua nilai di bawah dibaca langsung dari berkas; tidak ada yang dikarang. Contoh emas berisi dua sheet dengan tata letak sama (`Timesheet (2)` dan `Timesheet`); catatan memakai `Timesheet (2)` kecuali disebut lain.

## Kop (baris 1-3, masing-masing merge A:G, center)

- Baris 1: `BALANG INSTITUTE` — Arial 14 bold
- Baris 2: `TIMESHEET / LEMBAR PENCATATAN WAKTU KERJA` — Arial 12 bold
- Baris 3: `PERIODE: AGUSTUS 2026` — Arial 10 bold. Tidak ada logo/gambar di berkas.

## Identitas (baris 5-6)

- A5:B5 (merge, left) label `Nama`; E5:G5 (merge) sel nilai — kosong di contoh.
- D5 label `Jabatan`; F5:G5 sel nilai (tidak merge) — kosong di contoh.
- A6:B6 (merge) label `Nama Program`; E6:G6 (merge) sel nilai — kosong.
- D6 label `Lokasi Kerja`; F6:G6 sel nilai (tidak merge) — kosong.
- Font label Arial 9 bold. Ekspor app mengisi sel nilai dari snapshot/profil.

## A. Rincian (judul baris 8: `A. RINCIAN AKTIVITAS DAN WAKTU KERJA`, Arial 10 bold)

Header baris 9, Arial 9 bold, center, border hair: kolom A `No.`, B `Hari/Tanggal`, C `Uraian Aktivitas/Pekerjaan`, D `Lokasi`, E `Jam Mulai`, F `Jam Selesai`, G `Total Jam`.

Baris data 10-42 (31 baris pra-nomor; nomor di kolom A, Arial 9 center):

- Hari/Tanggal: nilai datetime, format sel `d-mmm-yy` (hari tidak ditulis).
- Uraian: teks Arial 9, left.
- Lokasi: teks Arial 9, center/top.
- Jam: nilai `datetime.time`, format sel `h:mm` → **titik dua, bukan titik** (koreksi usulan `HH.MM`; ekspor memakai `H:MM`/`HH:MM` titik dua mengikuti contoh).
- Total Jam: contoh memakai rumus `=IF(OR(E="",F=""),"",MOD(F-E,1)*24)` format `0.0` → desimal jam satu angka. **Penyimpangan disengaja**: app menulis nilai statis (angka, bukan rumus) dari menit persis.

## B. Rekapitulasi (judul baris 44: `B. REKAPITULASI WAKTU KERJA`, Arial 10 bold)

Tata letak label kiri A:B (merge), nilai C; label kanan D:E (merge), nilai F:G (merge):

- `Total hari kerja` / nilai `=COUNTIF(B10:B42,"<>")` → app: nilai statis hari unik.
- `Total jam kerja` / nilai `=SUM(G10:G42)` → app: nilai statis dari menit persis, format `0.0` (PRD: dua desimal koma pada tampilan).
- `Hari kerja lapangan` / nilai manual `1`; `Hari kerja kantor` / nilai manual `2` → app: dihitung dari tanggal unik (penyimpangan disengaga #2).
- `Cuti/izin/ketidakhadiran (jika ada)` / nilai `0`; pasangan kanan `Keterangan` / `0`. **Penyimpangan disengaja #1**: app memecah menjadi baris Cuti, Izin, Sakit terpisah.

## C. Catatan (judul baris 49: `C. CATATAN / KETERANGAN TAMBAHAN`, Arial 10 bold; merge A49:G49)

Baris catatan kosong di contoh (merge A53:G53 area kosong).

## Blok tanda tangan

- Baris 53: `Bantaeng, ................. 20......` Arial 11, center → app mengisi kota `Bantaeng` dan tanggal (tanggal penguncian untuk bulan terkunci, tanggal ekspor untuk Draf).
- Baris 55: `Dibuat oleh,` (A:C merge) dan `Mengetahui,` (D:G merge) Arial 11 center.
- Baris 56: `yang bersangkutan` dan `Pimpinan Lembaga` Arial 11 center.
- Baris 62: `(........................................)` dan `( Junaedi Hambali )` bold Arial 11.

## Kolom, tinggi baris, cetak

- Lebar kolom: A 5.0, B 18.3, C 48.0, D 20.0, E 11.3 (F, G default; H 9.1 tidak terpakai).
- Tinggi baris penting: header kop 21.95/20.1/18.0; identitas 21; header tabel 30; baris data 24-48 sesuai isi.
- Cetak: portrait, kertas A4 (paperSize 9), skala 70, margin 0.69/0.25/0.45/0.45 inci, print area `A1:G62`.

## Keputusan paket

`pdf` dan `excel` dipakai untuk builder spike. Lolos uji baca-ulang programatis (openpyxl) di container ini; uji buka di Excel/LibreOffice dan bagikan WhatsApp dari HP nyata menunggu malong (Task 2 Step 4).
