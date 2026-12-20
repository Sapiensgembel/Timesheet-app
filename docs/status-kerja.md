# Status kerja Timesheet Balang Flutter

Tanggal: 2026-12-20. Alat uji: `flutter analyze` (tanpa error/warning), `flutter test` (40 hijau).

## Selesai

| Tugas | Isi | Bukti |
| --- | --- | --- |
| Domain | models, rekap, status, validasi (bentrok, tengah malam, prov wajib) | `lib/domain/*`, `test/domain/*` |
| Storage | Drift + migrasi + alur buruk berkas rusak (tidak menimpa) | `lib/data/database.dart`, `test/data/*` |
| Layanan | aktivitas, ketidakhadiran, status, kunci transaksional | `lib/services/timesheet_service.dart` |
| Ekspor | nama berkas, PDF/XLSX per bulan & semua bulan, service | `lib/export/*`, `lib/services/export_service.dart` (commit c571bec) |
| UI entri | pilihan tambah, lembar aktivitas, lembar cuti/izin/sakit, konfirmasi hapus 2 tahap | `lib/features/entri/*` (commit e1fee3d) |
| Bagikan | `shareFilesProvider` via SharePlus (hasil tidak mengubah status) | `lib/app/providers.dart` |
| Kunci–kirim | panel kunci, bagikan lagi, tandai terkirim, buka kembali | `lib/features/kirim/kunci_panel.dart` (commit 5679d11) |
| Beranda | rekap, filter, daftar entri bisa diubah, tombol per status, tombol + tersambung | `lib/features/beranda/beranda_page.dart`, `test/widget/beranda_aksi_test.dart` |

## Belum selesai (urut)

1. **Kalender (Tugas 7)**: grid bulan, titik entri, ketuk tanggal → pilihan tambah.
2. **Profil (Tugas 8)**: formulir 5 kolom wajib + nama pimpinan bawaan, simpan.
3. **UI ekspor semua bulan + data demo** (Tugas 17–18): panel ekspor (PDF & XLSX,
   centang min. satu), `ui/demo_data.dart` dari contoh emas.
4. **Backup & impor** (Tugas 19): copy-file backup, impor atomik per bulan.
5. **Build web + deskripsi (Tugas 20–22)**: CI web/APK, README/deskripsi UI/UX.

## Batasan

- Tidak ada Android SDK/emulator di mesin ini: build APK/web lewat GitHub Actions
  atau komputer malong.
- Font PDF: contoh emas menuntut font yang punya Unicode; tidak dikemas (Task 18).
- Keystore & kunci tidak boleh masuk repo/chat.

## Langkah berikutnya

1. Kalender: grid + ketuk tanggal membuka `tampilkanPilihanTambah` dengan tanggal itu.
2. Profil: formulir + validasi 5 kolom; panel kunci sudah menolak bila kosong.
3. Panel ekspor semua bulan (memakai `eksporSemuaBulan`) di tab Profil.
4. Backup/impor lalu commit per tugas (`feat:`/`fix:`).
