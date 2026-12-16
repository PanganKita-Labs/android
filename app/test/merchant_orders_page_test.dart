import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/surplus_page.dart';

void main() {
  testWidgets('order alert replaces Surplus and back returns to Home', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.merchantSurplusPreview,
                ),
                child: const Text('Buka toko'),
              ),
            ),
          ),
        ),
        routes: {
          AppRoutes.merchantSurplusPreview: (context) => const SurplusPage(),
          AppRoutes.merchantOrdersPreview: (context) =>
              const MerchantOrdersPage(),
        },
      ),
    );
    await tester.tap(find.text('Buka toko'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lihat'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan toko'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Buka toko'), findsOneWidget);
  });

  testWidgets('Surplus navigation opens merchant order preview', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SurplusPage(),
        routes: {
          AppRoutes.merchantSurplusPreview: (context) => const SurplusPage(),
          AppRoutes.merchantOrdersPreview: (context) =>
              const MerchantOrdersPage(),
        },
      ),
    );
    await tester.tap(find.text('Pesanan').last);
    await tester.pumpAndSettle();
    expect(find.text('Pesanan toko'), findsOneWidget);
    expect(find.text('2 × Croissant isi krim'), findsOneWidget);
    expect(
      find.text('Pratinjau toko · semua pesanan adalah contoh'),
      findsOneWidget,
    );

    await tester.tap(find.text('Siap Diambil'));
    await tester.pumpAndSettle();
    expect(
      find.text('Belum ada pesanan siap diambil dalam contoh ini.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();
    expect(
      find.text('Belum ada pesanan selesai dalam contoh ini.'),
      findsOneWidget,
    );
  });

  testWidgets('ready action does not change example order state', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const MerchantOrdersPage(),
      ),
    );
    await tester.tap(find.text('Tandai siap diambil').first);
    await tester.pump();
    expect(
      find.text('Status pesanan tidak dapat diubah dalam pratinjau offline.'),
      findsOneWidget,
    );
    expect(find.text('2 × Croissant isi krim'), findsOneWidget);
  });

  for (final width in [320.0, 390.0]) {
    testWidgets('merchant orders fit $width with larger text', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: MerchantOrdersPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
