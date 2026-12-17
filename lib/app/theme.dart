import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../shared/format_id.dart';

/// Token warna PRD UI/UX 18.1.
class WarnaBalang {
  static const cyan = Color(0xFF00B4F0);
  static const cyanPucat = Color(0xFFD9F4FD);
  static const cyanGelap = Color(0xFF00506B);
  static const putih = Color(0xFFFFFFFF);
  static const merahGalat = Color(0xFFD64A3B);
  // Glass: putih 55 persen untuk kartu tebal (18.1).
  static const glassTebal = Color(0x8CFFFFFF);
}

ThemeData temaBalang() {
  final dasar = ThemeData(
    useMaterial3: true,
    fontFamily: 'PlusJakartaSans', // shortcut: font belum dibundel (asset malong); fallback sistem
    colorScheme: ColorScheme.fromSeed(
      seedColor: WarnaBalang.cyan,
      primary: WarnaBalang.cyan,
    ),
  );
  return dasar.copyWith(
    scaffoldBackgroundColor: WarnaBalang.cyan,
    textTheme: dasar.textTheme.apply(
      bodyColor: WarnaBalang.cyanGelap,
      displayColor: WarnaBalang.cyanGelap,
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
    ),
  );
}

/// Navigasi bawah pill glass: Beranda, Kalender, Profil, tombol tambah bulat.
/// shortcut: blur BackdropFilter menyusul bila patah-patah di HP uji (PRD 18.3), pakai warna solid.
class NavigasiBawah extends StatelessWidget {
  final int indeks;
  final ValueChanged<int> onPilih;
  final VoidCallback? onTambah;
  final bool tambahAktif;

  const NavigasiBawah({
    super.key,
    required this.indeks,
    required this.onPilih,
    required this.onTambah,
    this.tambahAktif = true,
  });

  static const _tab = ['Beranda', 'Kalender', 'Profil'];
  static const _ikon = [Icons.home_outlined, Icons.calendar_month_outlined, Icons.person_outlined];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 64,
                decoration: BoxDecoration(
                  color: WarnaBalang.glassTebal,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Row(
                  children: [
                    for (var i = 0; i < 3; i++)
                      Expanded(
                        child: InkWell(
                          onTap: () => onPilih(i),
                          child: Container(
                            height: 64,
                            decoration: BoxDecoration(
                              color: indeks == i ? WarnaBalang.putih : null,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(_ikon[i],
                                    size: 24,
                                    color: indeks == i
                                        ? WarnaBalang.cyanGelap
                                        : WarnaBalang.putih),
                                Text(_tab[i],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: indeks == i
                                          ? WarnaBalang.cyanGelap
                                          : WarnaBalang.putih,
                                    )),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 56,
              height: 56,
              child: FloatingActionButton(
                heroTag: 'tambah',
                backgroundColor: WarnaBalang.putih,
                foregroundColor: WarnaBalang.cyanGelap,
                onPressed: tambahAktif ? onTambah : null,
                child: const Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pill glass pemilih bulan: panah kiri, nama bulan (bisa diketuk), panah kanan.
class PemilihBulan extends StatelessWidget {
  final MonthKey bulan;
  final ValueChanged<MonthKey> onUbah;
  final VoidCallback? onPilihNama;

  const PemilihBulan({super.key, required this.bulan, required this.onUbah, this.onPilihNama});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: WarnaBalang.glassTebal,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          _panah(Icons.chevron_left, 'Bulan sebelumnya', () => onUbah(bulan.geser(-1))),
          Expanded(
            child: InkWell(
              onTap: onPilihNama,
              child: Center(
                child: Text(
                  '${namaBulan(bulan.bulan)} ${bulan.tahun}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700, color: WarnaBalang.cyanGelap),
                ),
              ),
            ),
          ),
          _panah(Icons.chevron_right, 'Bulan berikutnya', () => onUbah(bulan.geser(1))),
        ],
      ),
    );
  }

  Widget _panah(IconData ikon, String label, VoidCallback onTap) => SizedBox(
        width: 56,
        height: 56,
        child: InkWell(
          onTap: onTap,
          child: Semantics(
            button: true,
            label: label,
            child: Icon(ikon, color: WarnaBalang.cyanGelap),
          ),
        ),
      );
}

/// Chip status: teks selalu tampil, warna bukan penanda satu-satunya.
class ChipStatus extends StatelessWidget {
  final String status; // 'Draf', 'Siap kirim', 'Terkirim'

  const ChipStatus(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final (latar, teks, ikon) = switch (status) {
      'Siap kirim' => (WarnaBalang.cyanPucat, WarnaBalang.cyanGelap, Icons.lock_outline),
      'Terkirim' => (WarnaBalang.cyanGelap, WarnaBalang.putih, Icons.check),
      _ => (WarnaBalang.putih, WarnaBalang.cyanGelap, null),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: latar,
        border: Border.all(color: WarnaBalang.cyanGelap),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[Icon(ikon, size: 14, color: teks), const SizedBox(width: 4)],
          Text(status, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: teks)),
        ],
      ),
    );
  }
}