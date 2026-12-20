import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/beranda/beranda_page.dart';
import '../features/entri/pilihan_tambah_sheet.dart';
import '../features/kalender/kalender_page.dart';
import '../features/profil/profil_page.dart';
import 'providers.dart';
import 'theme.dart';

/// Kerangka app: tiga tab, navigasi bawah pill glass, pemilih bulan bersama.
class TimesheetApp extends ConsumerWidget {
  const TimesheetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Timesheet Balang',
      theme: temaBalang(),
      home: const _HalamanUtama(),
    );
  }
}

class _HalamanUtama extends ConsumerStatefulWidget {
  const _HalamanUtama();

  @override
  ConsumerState<_HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends ConsumerState<_HalamanUtama> {
  int _indeks = 0;

  @override
  Widget build(BuildContext context) {
    final halaman = const [BerandaPage(), KalenderPage(), ProfilPage()];
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, ukuran) => Center(
            // Konten dibatasi maksimal 500 piksel di atas 500 (PRD 18.5).
            child: SizedBox(
              width: ukuran.maxWidth > 500 ? 500 : ukuran.maxWidth,
              child: IndexedStack(index: _indeks, children: halaman),
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigasiBawah(
        indeks: _indeks,
        onPilih: (i) => setState(() => _indeks = i),
        onTambah: () => tampilkanPilihanTambah(context, bulan: ref.read(bulanTerpilihProvider)),
      ),
    );
  }
}