import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';

/// Kalender Task 3: kerangka dengan pemilih bulan bersama. Dilengkapi Task 7.
class KalenderPage extends ConsumerWidget {
  const KalenderPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bulan = ref.watch(bulanTerpilihProvider);
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Kalender',
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w800, color: WarnaBalang.putih)),
        const SizedBox(height: 10),
        PemilihBulan(
          bulan: bulan,
          onUbah: (b) => ref.read(bulanTerpilihProvider.notifier).state = b,
        ),
      ],
    );
  }
}