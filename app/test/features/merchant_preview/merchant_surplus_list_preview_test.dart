import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';

final AppLocalizations _id = lookupAppLocalizations(const Locale('id'));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('loading announces one preview and restores the Active list', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _show(tester, _id.merchantLoadingEntry);
    expect(find.bySemanticsLabel(_id.merchantLoadingEntry), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text(_id.merchantSurplusCroissant), findsNothing);
    expect(find.text(_id.uiAddFood).hitTestable(), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.text(_id.merchantSurplusCroissant), findsOneWidget);
  });

  testWidgets('back and switching tabs cancel pending preview callbacks', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _tap(tester, find.text(_id.merchantSurplusClosedTab));
    await _show(tester, _id.merchantLoadingEntry);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(_id.merchantCopyEntry), findsOneWidget);
    await _show(tester, _id.merchantOfflineEntry);
    await tester.pump(const Duration(seconds: 5));
    expect(find.text(_id.merchantOfflineStatus), findsOneWidget);
    await tester.tap(find.text(_id.merchantFailureRetry));
    await tester.pump();
    await _tap(tester, find.text(_id.merchantEmptyTabClosed));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_id.merchantCopyEntry), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('offline examples stay read-only while retrying once', (
    tester,
  ) async {
    await _openSurplus(tester);
    tester.widget<SurplusPage>(find.byType(SurplusPage)).offerDraft.value =
        null;
    await _show(tester, _id.merchantOfflineEntry);
    expect(find.text(_id.merchantOfflineUpdated), findsOneWidget);
    expect(find.text(_id.merchantOfflineCount(3)), findsOneWidget);
    expect(find.text(_id.merchantOfflineCount(5)), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsNWidgets(2));
    final draftTab = find.widgetWithText(TextButton, _id.merchantEmptyTabDraft);
    expect(tester.widget<TextButton>(draftTab).onPressed, isNull);
    await tester.tap(find.text(_id.merchantSurplusCroissant));
    await tester.pumpAndSettle();
    expect(find.byType(SurplusPage), findsOneWidget);
    final retry = find.widgetWithText(OutlinedButton, _id.merchantFailureRetry);
    await tester.tap(retry);
    await tester.tap(retry);
    await tester.pump();
    final busy = find.widgetWithText(OutlinedButton, _id.merchantOfflineRetry);
    expect(tester.widget<OutlinedButton>(busy).onPressed, isNull);
    expect(find.text(_id.merchantOfflineLock), findsNWidgets(2));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text(_id.merchantOfflineStatus), findsNothing);
    expect(find.text(_id.merchantSurplusStock(3, 4)), findsOneWidget);
  });

  testWidgets('creating and abandoning a fresh draft keeps the saved one', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _tap(tester, find.text(_id.uiAddFood));
    final name = find.byType(TextFormField).first;
    await tester.enterText(name, 'Draf roti pagi');
    await _tap(tester, find.text('Simpan draf'));
    await _tap(tester, find.byType(BackButton));
    await _show(tester, _id.merchantOfflineEntry);
    await _tap(tester, find.text(_id.merchantOfflineDraft));
    expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
    expect(tester.widget<TextFormField>(name).controller?.text, isEmpty);
    await tester.enterText(name, 'Draf roti sore');
    await _tap(tester, find.byType(BackButton));
    await _tap(tester, find.text(_id.merchantEmptyTabSaved));
    expect(
      tester.widget<TextFormField>(name).controller?.text,
      'Draf roti pagi',
    );
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('both previews fit $width at 1.6× with accessible actions', (
      tester,
    ) async {
      await _openSurplus(tester, width: width);
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpAndSettle();
      await _show(tester, _id.merchantLoadingEntry);
      expect(find.text(_id.uiAddFood).hitTestable(), findsOneWidget);
      await _tap(tester, find.byTooltip(_id.merchantFailureBack));
      await _show(tester, _id.merchantOfflineEntry);
      final retry = find.widgetWithText(
        OutlinedButton,
        _id.merchantFailureRetry,
      );
      expect(
        tester.getSize(retry).height,
        greaterThanOrEqualTo(kMinInteractiveDimension),
      );
      await _tap(tester, find.text(_id.merchantOfflineDraft));
      expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final locale in [
    const Locale('en'),
    const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    testWidgets('loading and offline previews localize to $locale', (
      tester,
    ) async {
      final copy = lookupAppLocalizations(locale);
      await _openSurplus(tester, locale: locale);
      await _show(tester, copy.merchantLoadingEntry, labels: copy);
      expect(find.bySemanticsLabel(copy.merchantLoadingEntry), findsOneWidget);
      await _tap(tester, find.byTooltip(copy.merchantFailureBack));
      await _show(tester, copy.merchantOfflineEntry, labels: copy);
      expect(find.text(copy.merchantOfflineStock(3)), findsOneWidget);
      expect(find.text(copy.merchantOfflineDraft), findsOneWidget);
    });
  }
}

Future<void> _openSurplus(
  WidgetTester tester, {
  double width = 390,
  Locale locale = const Locale('id'),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 844);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(PanganKitaApp(initialLocale: locale));
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.merchantSurplusPreview)
      .ignore();
  await tester.pumpAndSettle();
}

Future<void> _show(
  WidgetTester tester,
  String entry, {
  AppLocalizations? labels,
}) async {
  await _tap(tester, find.byTooltip((labels ?? _id).merchantFailureMenu));
  await _tap(tester, find.text(entry));
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      180,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}
