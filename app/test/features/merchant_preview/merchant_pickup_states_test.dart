import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';

void main() {
  testWidgets(
    'empty queue opens completed orders and keeps the merchant session',
    (tester) async {
      final foreign = MerchantPreviewSession();
      addTearDown(foreign.dispose);
      final copy = await _openQueue(tester, foreign);
      final session = tester
          .widget<MerchantOrdersPage>(find.byType(MerchantOrdersPage))
          .session;
      expect(session, isNot(same(foreign)));
      expect(find.text(copy.merchantOrdersHandledTitle), findsOneWidget);
      expect(find.text(copy.merchantOrdersPickupTotal(0)), findsNothing);
      expect(find.text(copy.merchantOrdersReadyEmpty), findsOneWidget);
      await _tap(tester, copy.merchantOrdersViewCompleted);
      expect(find.text(copy.merchantOrdersCompletedEmpty), findsOneWidget);
      expect(find.text(copy.merchantOrdersHandledTitle), findsNothing);
      await _tap(tester, copy.merchantOrdersReadyTab);
      await _tap(tester, copy.merchantManageTitle);
      final surplus = tester.element(find.byType(SurplusPage));
      expect(
        ModalRoute.settingsOf(surplus)?.name,
        AppRoutes.merchantSurplusPreview,
      );
      expect(ModalRoute.settingsOf(surplus)?.arguments, same(session));
      expect(
        tester.widget<SurplusPage>(find.byType(SurplusPage)).session,
        same(session),
      );
      expect(
        find.byType(MerchantOrdersPage, skipOffstage: false),
        findsNothing,
      );
    },
  );

  testWidgets(
    'simulated settings preserve entry and leave code validation in charge',
    (tester) async {
      final copy = await _openQueue(tester, MerchantPreviewSession());
      await _tap(tester, copy.uiMerchantVerificationAction);
      final field = find.byType(TextField);
      await tester.enterText(field, '42');
      final store = DemoSession.of(tester.element(field));
      expect(store.collect('482631'), isTrue);
      expect(store.ready('TRS-1042'), isTrue);
      await _tap(tester, copy.uiScanCode);
      expect(find.text(copy.pickupPermissionSettings), findsNothing);
      await _tap(tester, copy.pickupSimulateDenied);
      expect(find.text(copy.pickupPermissionTitle), findsOneWidget);
      expect(find.text(copy.pickupPermissionHint), findsOneWidget);
      await _tap(tester, copy.pickupPermissionSettings);
      expect(find.text(copy.pickupPermissionDemoBody), findsOneWidget);
      await _tap(tester, copy.uiClose);
      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.widget<TextField>(field).controller?.text, '42');
      await _tap(tester, copy.uiMerchantVerificationCheck);
      expect(find.text(copy.uiEnterThe6DigitPickupCode), findsOneWidget);
      expect(find.text(copy.uiMerchantVerificationTitle), findsNothing);
      await tester.enterText(field, '481042');
      await tester.pumpAndSettle();
      await _tap(tester, copy.uiMerchantVerificationCheck);
      expect(find.text(copy.uiMerchantVerificationTitle), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.textContaining('TRS-1042'), findsOneWidget);
      await tester.tap(find.text(copy.uiMerchantVerificationAction).first);
      await tester.pumpAndSettle();
      expect(find.text(copy.pickupPermissionTitle), findsNothing);
      expect(tester.widget<TextField>(field).controller?.text, isEmpty);
    },
  );

  for (final (width, locale) in const [
    (320.0, Locale('id')),
    (360.0, Locale('en')),
    (390.0, Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')),
    (412.0, Locale('id')),
  ]) {
    testWidgets(
      'queue and manual fallback fit $width in $locale at 1.6x with keyboard',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 740);
        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetViewInsets);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final copy = await _openQueue(
          tester,
          MerchantPreviewSession(),
          locale: locale,
        );
        await _tap(tester, copy.merchantOrdersViewCompleted);
        expect(find.text(copy.merchantOrdersCompletedEmpty), findsOneWidget);
        await _tap(tester, copy.uiMerchantVerificationAction);
        final store = DemoSession.of(tester.element(find.byType(TextField)));
        expect(store.collect('482631'), isTrue);
        await _tap(tester, copy.uiScanCode);
        await _tap(tester, copy.pickupSimulateDenied);
        await _tap(tester, copy.pickupPermissionSettings);
        expect(find.text(copy.pickupPermissionDemoTitle), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        final field = find.byType(TextField);
        await tester.ensureVisible(field);
        await tester.pumpAndSettle();
        expect(field.hitTestable(), findsOneWidget);
        await tester.tap(field);
        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await tester.pumpAndSettle();
        await tester.ensureVisible(field);
        await tester.enterText(field, '000001');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        tester.view.resetViewInsets();
        await tester.pumpAndSettle();
        expect(find.text(copy.uiMerchantVerificationUncertain), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}

Future<AppLocalizations> _openQueue(
  WidgetTester tester,
  MerchantPreviewSession session, {
  Locale locale = const Locale('id'),
}) async {
  await tester.pumpWidget(PanganKitaApp(initialLocale: locale));
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.merchantOrdersPreview, arguments: session)
      .ignore();
  await tester.pumpAndSettle();
  final page = tester.element(find.byType(MerchantOrdersPage));
  final copy = AppLocalizations.of(page)!;
  await _tap(tester, copy.merchantOrdersReadyTab);
  return copy;
}

Future<void> _tap(WidgetTester tester, String label) async {
  final control = find.text(label);
  await tester.ensureVisible(control);
  await tester.pumpAndSettle();
  expect(control.hitTestable(), findsOneWidget, reason: label);
  await tester.tap(control);
  await tester.pumpAndSettle();
}
