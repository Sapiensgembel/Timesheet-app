import 'package:flutter/material.dart';

import '../domain/models.dart';
import 'format_id.dart';

/// Kartu entri dipakai Beranda dan Kalender (PRD UI/UX 6.5).
class KartuEntri extends StatelessWidget {
  final Entri entri;
  final VoidCallback? onKetuk;

  const KartuEntri(this.entri, {super.key, this.onKetuk});

  @override
  Widget build(BuildContext context) {
    final e = entri;
    final absen = e.jenisEntri == JenisEntri.ketidakhadiran;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      child: InkWell(
        onTap: onKetuk,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formatTanggalSingkat(e.tanggal),
                style: const TextStyle(fontSize: 13, color: Color(0xFF00506B)),
              ),
              const SizedBox(height: 4),
              Text(
                absen ? '${_labelJenis(e.kategori)}${e.keterangan.isEmpty ? '' : ' - ${e.keterangan}'}' : e.uraian,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF00506B)),
              ),
              const SizedBox(height: 6),
              if (!absen && e.lokasi.isNotEmpty) ...[
                Text(e.lokasi, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 4),
              ],
              Wrap(
                spacing: 8,
                children: [
                  if (!absen)
                    Chip(
                      label: Text(e.kategori == KategoriEntri.kantor ? 'Kantor' : 'Lapangan'),
                      labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF00506B)),
                      visualDensity: VisualDensity.compact,
                    )
                  else
                    Chip(
                      label: Text(_labelJenis(e.kategori)),
                      labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF00506B)),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (absen)
                    const Chip(
                      label: Text('Satu hari penuh'),
                      labelStyle: TextStyle(fontSize: 12, color: Color(0xFF00506B)),
                      visualDensity: VisualDensity.compact,
                    )
                  else if (e.berjam) ...[
                    Chip(
                      label: Text('${formatJamMenit(e.mulaiMenit!)}-${formatJamMenit(e.selesaiMenit!)}'),
                      labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF00506B)),
                      visualDensity: VisualDensity.compact,
                    ),
                    Chip(
                      label: Text(formatDurasiMenit(e.totalMenit!)),
                      labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF00506B)),
                      visualDensity: VisualDensity.compact,
                    ),
                  ] else
                    const Chip(
                      label: Text('Jam belum diisi'),
                      labelStyle: TextStyle(fontSize: 12, color: Color(0xFF00506B)),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _labelJenis(KategoriEntri k) => switch (k) {
  KategoriEntri.cuti => 'Cuti',
  KategoriEntri.izin => 'Izin',
  _ => 'Sakit',
};

/// Tampilkan toast singkat.
void toastOk(BuildContext context, String teks) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(teks), duration: const Duration(milliseconds: 2600)));
}