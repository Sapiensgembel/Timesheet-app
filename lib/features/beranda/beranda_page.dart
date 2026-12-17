import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';

/// Beranda Task 3: kerangka dengan pemilih bulan bersama. Dilengkapi Task 6.
class BerandaPage extends ConsumerWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bulan = ref.watch(bulanTerpilihProvider);
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Timesheet kamu',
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