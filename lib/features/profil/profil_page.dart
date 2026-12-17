import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';

/// Profil Task 3: kerangka. Dilengkapi Task 8.
class ProfilPage extends ConsumerWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bulan = ref.watch(bulanTerpilihProvider);
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Profil',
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