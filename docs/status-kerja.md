# Status kerja Timesheet Balang Flutter

Tanggal: 2026-12-20. Alat uji: `flutter analyze` (tanpa error/warning), `flutter test` (37 hijau).

## Selesai

| Tugas | Isi | Bukti |
| --- | --- | --- |
| Domain | models, rekap, status, validasi (bentrok, tengah malam, prov wajib) | `lib/domain/*`, `test/domain/*` |
| Storage | Drift + migrasi + alur buruk berkas rusak (tidak menimpa) | `lib/data/database.dart`, `test/data/*` |
| Layanan | aktivitas, ketidakhadiran, status, kunci transaksional | `lib/services/timesheet_service.dart` |
| Ekspor | nama berkas, PDF/XLSX per bulan & semua bulan, service | `lib/export/*`, `lib/services/export_service.dart` (commit c571bec) |
| UI entri | pilihan tambah, lembar aktivitas, lembar cuti/izin/sakit, konfirmasi hapus 2 tahap | `lib/features/entri/*` (commit e1fee3d) |
| Bagikan | `shareFilesProvider` via SharePlus (hasil tidak mengubah status) | `lib/app/providers.dart` |

## Belum selesai (urut)

1. **Panel kunci (Tugas 15)**: panel kunci bulan, konfirmasi, menu bagikan lagi,
   tombol "buka kembali" setelah terkirim, riwayat versi snapshot.
2. **Beranda/Kalender/Profil jadi satu navigasi** (Tugas 16): sesuaikan `app_shell`
   dengan panel kirim baru; Tombol tambah memanggil `tampilkanPilihanTambah`.
3. **UI ekspor semua bulan + data demo** (Tugas 17–18): `ui/demo_data.dart`,
   panel ekspor (PDF & XLSX, centang min. satu), sandbox test export 3 user.
4. **Backup & impor** (Tugas 19): copy-file backup, impor atomik per bulan.
5. **Build web + deskripsi (Tugas 20–22)**: CI web/APK, README/deskripsi UI/UX.

## Batasan

- Tidak ada Android SDK/emulator di mesin ini: build APK/web lewat GitHub Actions
  atau komputer malong.
- Font PDF: contoh emas menuntut font yang punya Unicode; tidak dikemas (Task 18).
- Keystore & kunci tidak boleh masuk repo/chat.

## Langkah berikutnya

1. Tulis `kunci_panel.dart` + `ekspor_semua_panel.dart`, lalui `flutter analyze`+`flutter test`.
2. Hubungkan `app.dart`: tombol + pilihan + panel; tambah uji widget.
3. `ui/demo_data.dart` dari `Timesheet Nurdiana.xlsx` (sudah ditafsir).
4. Backup/impor + uji integrasi; commit per tugas (`feat:`/`fix:`).
