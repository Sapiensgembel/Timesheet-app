import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timesheet_balang/app/app.dart';
import 'package:timesheet_balang/app/providers.dart';
import 'package:timesheet_balang/domain/models.dart';
import 'package:timesheet_balang/services/timesheet_service.dart';

/// Tombol Beranda harus mengikuti status bulan (PRD backend 9/10).
void main() {
  Bulan bulan(StatusBulan s) => Bulan(
        id: 'b1',
        stafId: 's1',
        tahun: 2026,
        bulan: 12,
        status: s,
        createdAt: DateTime(2026, 12, 1),
      );

  Future<void> pump(WidgetTester tester, StatusBulan s) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        bulanTerpilihProvider.overrideWith((ref) => const MonthKey(2026, 12)),
        ringkasanBulanProvider.overrideWith(
            (ref, kunci) async => BulanRingkasan(bulan(s), const <Entri>[], RekapBulan.kosong)),
      ],
      child: const TimesheetApp(),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('Draf: tombol Kunci & kirim', (tester) async {
    await pump(tester, StatusBulan.draf);
    expect(find.text('Kunci & kirim'), findsOneWidget);
    expect(find.text('Bagikan lagi'), findsNothing);
  });

  testWidgets('Siap kirim: bagikan lagi dan tandai terkirim', (tester) async {
    await pump(tester, StatusBulan.siapKirim);
    expect(find.text('Bagikan lagi'), findsOneWidget);
    expect(find.text('Sudah terkirim'), findsOneWidget);
    expect(find.text('Kunci & kirim'), findsNothing);
  });

  testWidgets('Terkirim: bagikan lagi dan buka kembali', (tester) async {
    await pump(tester, StatusBulan.terkirim);
    expect(find.text('Bagikan lagi'), findsOneWidget);
    expect(find.text('Buka kembali'), findsOneWidget);
    expect(find.text('Sudah terkirim'), findsNothing);
  });
}
