import 'package:flutter/material.dart';

import '../../domain/models.dart';
import 'aktivitas_sheet.dart';
import 'ketidakhadiran_sheet.dart';

/// Lembar pilihan tambah: dua pilihan besar (PRD UI/UX 9.1).
Future<void> tampilkanPilihanTambah(
  BuildContext context, {
  required MonthKey bulan,
  DateTime? tanggalAwal,
}) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          ListTile(
            title: const Text('Tambah aktivitas', style: TextStyle(fontWeight: FontWeight.w700)),
            subtitle: const Text('Kantor atau Lapangan'),
            onTap: () {
              Navigator.pop(context);
              _buka(context, 'aktivitas', bulan, tanggalAwal);
            },
          ),
          ListTile(
            title: const Text('Tambah Cuti/Izin/Sakit', style: TextStyle(fontWeight: FontWeight.w700)),
            subtitle: const Text('Satu hari penuh, Senin sampai Jumat'),
            onTap: () {
              Navigator.pop(context);
              _buka(context, 'ketidakhadiran', bulan, tanggalAwal);
            },
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

Future<void> _buka(
    BuildContext context, String jenis, MonthKey bulan, DateTime? tanggalAwal) async {
  if (jenis == 'aktivitas') {
    await tampilkanLembarAktivitas(context, bulan: bulan, tanggalAwal: tanggalAwal);
  } else {
    await tampilkanLembarKetidakhadiran(context, bulan: bulan, tanggalAwal: tanggalAwal);
  }
}
