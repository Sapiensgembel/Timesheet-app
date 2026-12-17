import 'package:flutter_riverpod/legacy.dart';

import '../domain/models.dart';

/// Bulan terpilih, sama untuk ketiga tab. Bawaan bulan berjalan menurut tanggal HP.
final bulanTerpilihProvider = StateProvider<MonthKey>((ref) {
  final kini = DateTime.now();
  return MonthKey(kini.year, kini.month);
});