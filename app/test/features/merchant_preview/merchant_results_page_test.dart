import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/results/merchant_results_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  testWidgets(
    'custom range opens a calendar and cancellation preserves selection',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          locale: const Locale('id'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MerchantResultsPage(session: MerchantPreviewSession()),
        ),
      );
      await tester.pumpAndSettle();
      final ctx = tester.element(find.byType(MerchantResultsPage));
      final labels = AppLocalizations.of(ctx)!;
      expect(find.text(labels.merchantResultsWeekValue), findsOneWidget);
      await _tapText(tester, labels.merchantResultsDay);
      expect(
        find.text(labels.merchantResultsChangePeriod).hitTestable(),
        findsOneWidget,
      );
      expect(
        tester.getBottomLeft(find.text(labels.merchantResultsChangePeriod)).dy,
        lessThan(tester.getTopLeft(find.byType(NavigationBar)).dy),
      );
      expect(
        find.byType(MerchantSurplusIcon),
        paints..path(
          style: PaintingStyle.stroke,
          color: PanganKitaColors.textPrimary,
        ),
      );
      await _tapText(tester, labels.merchantResultsCustom);
      expect(find.byType(DateRangePickerDialog), findsOneWidget);
      final year = DateTime.now().year;
      final range = DateTimeRange(
        start: DateTime(year, 12, 7),
        end: DateTime(year, 12, 13),
      );
      final format = MaterialLocalizations.of(ctx);
      await tester.tap(find.byTooltip(format.inputDateModeButtonLabel));
      await tester.pumpAndSettle();
      final fields = find.descendant(
        of: find.byType(DateRangePickerDialog),
        matching: find.byType(TextField),
      );
      expect(fields, findsNWidgets(2));
      await tester.enterText(
        fields.first,
        format.formatCompactDate(range.start),
      );
      await tester.enterText(fields.last, format.formatCompactDate(range.end));
      await tester.tap(find.text(format.okButtonLabel));
      await tester.pumpAndSettle();
      final title = [
        format.formatShortDate(range.start),
        format.formatShortDate(range.end),
      ].join(' – ');
      expect(find.text(title), findsOneWidget);
      await _tapText(tester, title);
      expect(
        tester
            .widget<DateRangePickerDialog>(find.byType(DateRangePickerDialog))
            .initialDateRange,
        range,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(find.text(labels.merchantResultsUnavailable), findsNWidgets(3));
    },
  );
  testWidgets('Hasil shows unavailable metrics and opens merchant orders', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MerchantResultsPage(session: MerchantPreviewSession()),
        routes: {
          AppRoutes.merchantOrdersPreview: (context) =>
              MerchantOrdersPage(session: MerchantPreviewSession()),
        },
      ),
    );

    expect(find.text('Hasil toko'), findsOneWidget);
    expect(find.text('Rp1.290.000'), findsOneWidget);
    await _tapText(tester, 'Hari');
    expect(find.text('Belum ada data'), findsNWidgets(3));
    expect(find.text('Belum ada pengambilan pada periode ini'), findsOneWidget);

    await tester.tap(find.text('Pilih rentang'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Minggu').last);
    await tester.pumpAndSettle();
    expect(
      find.text('Data simulasi. Ini bukan hasil toko yang nyata.'),
      findsNothing,
    );
    expect(find.text('Belum ada data'), findsNothing);

    await tester.tap(find.text('Hari'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada data'), findsNWidgets(3));
    await tester.ensureVisible(find.text('Lihat pesanan aktif'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lihat pesanan aktif'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan toko'), findsOneWidget);
  });

  testWidgets('merchant navigation opens Hasil from Pesanan', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MerchantOrdersPage(session: MerchantPreviewSession()),
        routes: {
          AppRoutes.merchantResultsPreview: (context) =>
              MerchantResultsPage(session: MerchantPreviewSession()),
        },
      ),
    );

    await tester.tap(find.text('Hasil'));
    await tester.pumpAndSettle();
    expect(find.text('Hasil toko'), findsOneWidget);
  });

  testWidgets('weekly example opens the real merchant Surplus preview', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();
    await openMerchantDashboard(tester);
    expect(find.byType(SurplusPage), findsOneWidget);
    await _tapText(tester, 'Hasil');
    expect(find.byType(MerchantResultsPage), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      2,
    );
    await _tapText(tester, 'Toko');
    expect(find.text('Siapkan toko'), findsOneWidget);
    final note = find.byType(TextField);
    await _show(tester, note);
    await tester.enterText(note, 'Pintu samping toko contoh');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await _tapText(tester, 'Simpan dan lanjutkan');
    expect(find.byType(MerchantResultsPage), findsOneWidget);
    await _tapText(tester, 'Minggu');
    await _tapText(tester, 'Kustom');
    expect(find.byType(DateRangePickerDialog), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('86 dari 112 paket diambil'), findsOneWidget);
    final progress = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator).first,
    );
    expect(progress.value, closeTo(86 / 112, 0.0001));
    expect(find.text('26 paket belum diambil'), findsOneWidget);
    await _show(tester, find.text('Paket diambil per hari'));
    final semantics = tester.ensureSemantics();
    try {
      await tester.pumpAndSettle();
      expect(
        find.bySemanticsLabel(RegExp('Senin: 12 pengambilan')),
        findsOneWidget,
      );
    } finally {
      semantics.dispose();
    }
    await _show(tester, find.text('Belum dihitung'));
    expect(find.text('Rp1.290.000'), findsOneWidget);
    expect(find.text('Belum dihitung'), findsOneWidget);

    await _tapText(tester, 'Tinjau penawaran');
    expect(find.byType(SurplusPage), findsOneWidget);
    expect(find.byType(MerchantResultsPage), findsNothing);
    await _tapText(tester, 'Toko');
    await _show(tester, note);
    expect(
      tester.widget<TextField>(note).controller?.text,
      'Pintu samping toko contoh',
    );
  });

  for (final locale in const [
    Locale('en'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    testWidgets('Hasil renders localized content and navigation in $locale', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          theme: PanganKitaTheme.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MerchantResultsPage(session: MerchantPreviewSession()),
        ),
      );
      final context = tester.element(find.byType(MerchantResultsPage));
      final strings = AppLocalizations.of(context)!;
      expect(find.text(strings.merchantResultsTitle), findsOneWidget);
      expect(find.text(strings.merchantSurplusResultsNav), findsOneWidget);
      expect(find.text(strings.merchantResultsWeekValue), findsOneWidget);
      await _tapText(tester, strings.merchantResultsDay);
      expect(find.text(strings.merchantResultsUnavailable), findsNWidgets(3));
      expect(find.text('Hasil'), findsNothing);
      await _tapText(tester, strings.merchantResultsWeek);
      expect(find.text(strings.merchantResultsWeekDemo), findsNothing);
      await _show(tester, find.text(strings.merchantResultsWeekDaily));
      expect(find.text(strings.merchantResultsWeekDaily), findsOneWidget);
      await _show(tester, find.text(strings.merchantResultsWeekNotCalculated));
      expect(
        find.text(strings.merchantResultsWeekNotCalculated),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('Hasil fits $width with larger text', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('id'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: MerchantResultsPage(session: MerchantPreviewSession()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await _tapText(tester, 'Minggu');
      final action = find.widgetWithText(TextButton, 'Tinjau penawaran');
      await _show(tester, action);
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getSize(action).height, greaterThanOrEqualTo(48));
      await _show(tester, find.text('Belum dihitung'));
      expect(find.text('Belum dihitung'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Future<void> _tapText(WidgetTester tester, String value) async {
  final target = find.text(value);
  await _show(tester, target);
  await tester.tap(target.first);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      145,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target.first);
  await tester.pumpAndSettle();
}
