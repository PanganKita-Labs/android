import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/surplus_page.dart';

void main() {
  testWidgets('merchant surplus preview separates its sample tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: SurplusPage(offerDraft: _localDraft())),
    );

    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text('Pratinjau toko · data dan stok contoh'), findsOneWidget);

    await tester.tap(find.text('Draf (1)'));
    await tester.pumpAndSettle();
    expect(find.text('1 draf contoh · belum dapat diedit'), findsOneWidget);
    expect(find.text('Croissant isi krim'), findsNothing);

    await tester.tap(find.text('Ditutup'));
    await tester.pumpAndSettle();
    expect(
      find.text('Belum ada penawaran ditutup dalam contoh ini'),
      findsOneWidget,
    );
  });

  testWidgets('Home opens the separate merchant preview', (tester) async {
    final draft = _localDraft();
    await tester.pumpWidget(
      MaterialApp(
        home: const HomePage(),
        routes: {
          AppRoutes.merchantSurplusPreview: (context) =>
              SurplusPage(offerDraft: draft),
        },
      ),
    );
    await tester.scrollUntilVisible(
      find.text('Lihat pratinjau untuk toko'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Lihat pratinjau untuk toko'));
    await tester.pumpAndSettle();
    expect(find.text('Kelola surplus'), findsOneWidget);
  });

  for (final width in [320.0, 390.0]) {
    testWidgets('merchant preview fits $width with larger text', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: SurplusPage(offerDraft: _localDraft()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}

ValueNotifier<MerchantOfferDraft?> _localDraft() {
  final draft = ValueNotifier<MerchantOfferDraft?>(null);
  addTearDown(draft.dispose);
  return draft;
}
