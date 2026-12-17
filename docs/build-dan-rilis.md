# Build dan rilis Timesheet Balang

## Keputusan Task 1 (17 Desember 2026)

- Akar repo: `workspace/timesheet-balang/` (path di mesin build: `/opt/data/workspace/timesheet-balang/`).
- Build APK: GitHub Actions (workflow `.github/workflows/android.yml`) atau komputer malong dengan perintah yang sama. Remote repo hanya bila malong menyediakan akun/repo — jangan membuat akun atau remote atas nama malong.
- Keystore: dibuat sekali oleh malong, salinannya dipegang malong di tempat aman. Keystore, `key.properties`, dan kata sandi tidak masuk repo, backup timesheet, atau chat. Langkah signing di CI dikomentari sampai secrets tersedia.
- Toolchain terpasang saat scaffold: Flutter 3.50.3 stable, Dart 3.14.3 (lihat `pubspec.lock` untuk versi paket terkunci).
- Nama app `Timesheet Balang`, applicationId `id.balang.timesheet`, minSdk 26.

## Perintah baku

```bash
flutter analyze
flutter test
flutter build apk --release
```

## Distribusi v1

APK internal langsung, bukan Play Store. Setiap rilis punya nomor versi, kode versi naik, dan catatan perubahan Bahasa Indonesia. APK rilis dibangun dari commit yang sama dengan yang diuji.

## Yang masih ditunggu dari malong

1. Akun/repo remote untuk CI (opsional; tanpa itu build di komputer malong).
2. Keystore rilis + secrets CI.
3. Bukti pasang APK di Redmi Note 13 5G Android 15 (Task 1 Step 5 dan Task 19).
