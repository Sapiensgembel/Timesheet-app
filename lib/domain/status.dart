/// Mesin status bulan (PRD backend 8.1). Murni Dart.
library;

import 'models.dart';

/// Transisi sah menurut tabel PRD backend 8.1.
bool transisiSah(StatusBulan dari, StatusBulan ke) {
  if (dari == StatusBulan.draf) return ke == StatusBulan.siapKirim;
  if (dari == StatusBulan.siapKirim) {
    return ke == StatusBulan.terkirim || ke == StatusBulan.draf || ke == StatusBulan.siapKirim;
  }
  // Terkirim hanya bisa dibuka kembali menjadi Draf.
  return ke == StatusBulan.draf;
}