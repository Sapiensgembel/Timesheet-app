import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/app/app.dart';
import 'package:timesheet_balang/app/providers.dart';
import 'package:timesheet_balang/domain/models.dart';

void main() {
  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bulanTerpilihProvider.overrideWith((ref) => const MonthKey(2026, 12)),
        ],
        child: const TimesheetApp(),
      ),
    );
    await tester.pump();
  }

  testWidgets('tiga tab tampil, tanpa lonceng, bulan sama di semua tab', (tester) async {
    await pump(tester);
    expect(find.text('Beranda'), findsWidgets);
    expect(find.text('Kalender'), findsWidgets);
    expect(find.text('Profil'), findsWidgets);
    // Tidak ada ikon lonceng notifikasi.
    expect(find.byIcon(Icons.notifications_none), findsNothing);
    expect(find.byIcon(Icons.notifications), findsNothing);
    // Bulan terpilih tampil di Beranda.
    expect(find.text('Desember 2026'), findsWidgets);
  });

  testWidgets('berpindah tab mempertahankan bulan terpilih', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Kalender').first);
    await tester.pumpAndSettle();
    expect(find.text('Desember 2026'), findsWidgets);
    await tester.tap(find.text('Profil').first);
    await tester.pumpAndSettle();
    expect(find.text('Desember 2026'), findsWidgets);
  });
}