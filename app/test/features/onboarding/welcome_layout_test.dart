import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/onboarding/auth_page.dart';

import '../../helpers/font_test_utils.dart';

Future<void> _openWelcome(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.view.padding = const FakeViewPadding(top: 24, bottom: 24);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetPadding);
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  for (final size in const [
    Size(320, 640),
    Size(360, 640),
    Size(390, 700),
    Size(412, 844),
  ]) {
    testWidgets('welcome actions are initially visible at $size', (
      tester,
    ) async {
      await _openWelcome(tester, size);
      final register = find.widgetWithText(FilledButton, 'Daftar Sekarang');
      final login = find.widgetWithText(TextButton, 'Masuk');
      final explore = find.widgetWithText(
        TextButton,
        'Lewati untuk jelajahi toko',
      );
      for (final action in [register, login, explore]) {
        expect(action.hitTestable(), findsOneWidget);
        expect(tester.getRect(action).top, greaterThanOrEqualTo(24));
        expect(
          tester.getRect(action).bottom,
          lessThanOrEqualTo(size.height - 24),
        );
      }
      expect(tester.takeException(), isNull);
      await tester.tap(login);
      await tester.pumpAndSettle();
      expect(find.byType(AuthPage), findsOneWidget);
    });
  }

  testWidgets('welcome registration is reachable without scrolling', (
    tester,
  ) async {
    await _openWelcome(tester, const Size(360, 640));
    await tester.tap(find.widgetWithText(FilledButton, 'Daftar Sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar sebagai siapa?'), findsOneWidget);
    expect(find.text('Pembeli').hitTestable(), findsOneWidget);
    await tester.tap(find.text('Pembeli'));
    await tester.pumpAndSettle();
    expect(find.text('Buat akun baru'), findsOneWidget);
    expect(find.text('Nama lengkap'), findsOneWidget);
    expect(find.text('Nama toko'), findsNothing);
    expect(find.byType(OutlinedButton), findsNWidgets(3));
  });

  testWidgets('explore action opens the home page', (tester) async {
    await _openWelcome(tester, const Size(390, 700));
    await tester.tap(find.text('Lewati untuk jelajahi toko'));
    await tester.pumpAndSettle();
    expect(find.text('Kategori'), findsOneWidget);
  });

  testWidgets('welcome remains scrollable in a constrained large-text window', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _openWelcome(tester, const Size(320, 480));
    final login = find.widgetWithText(TextButton, 'Masuk');
    await tester.scrollUntilVisible(login, 150);
    await tester.pumpAndSettle();
    expect(login.hitTestable(), findsOneWidget);
    expect(
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .pixels,
      greaterThan(0),
    );
    expect(tester.takeException(), isNull);
  });
}
