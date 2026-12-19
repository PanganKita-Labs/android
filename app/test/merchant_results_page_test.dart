import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_results_page.dart';
import 'package:pangankita/features/merchant_preview/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';

void main() {
  testWidgets('Hasil shows unavailable metrics and opens merchant orders', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const MerchantResultsPage(),
        routes: {
          AppRoutes.merchantOrdersPreview: (context) =>
              const MerchantOrdersPage(),
        },
      ),
    );

    expect(find.text('Hasil toko'), findsOneWidget);
    expect(find.text('Belum ada data'), findsNWidgets(3));
    expect(find.text('Belum ada pengambilan pada periode ini'), findsOneWidget);

    await tester.tap(find.text('Periode contoh · pilih rentang'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Minggu').last);
    await tester.pumpAndSettle();
    expect(
      find.text('Data simulasi. Ini bukan hasil toko yang nyata.'),
      findsOneWidget,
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
        home: const MerchantOrdersPage(),
        routes: {
          AppRoutes.merchantResultsPreview: (context) =>
              const MerchantResultsPage(),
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
    await _tapText(tester, 'Lihat pratinjau untuk toko');
    expect(find.byType(SurplusPage), findsOneWidget);
    await _tapText(tester, 'Hasil');
    expect(find.byType(MerchantResultsPage), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      2,
    );
    await _tapText(tester, 'Minggu');

    expect(find.text('86 dari 112 paket contoh ditawarkan'), findsOneWidget);
    final progress = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator).first,
    );
    expect(progress.value, closeTo(86 / 112, 0.0001));
    expect(find.text('26 paket contoh belum tercatat diambil'), findsOneWidget);
    await _show(tester, find.text('Pengambilan per hari (contoh)'));
    final semantics = tester.ensureSemantics();
    try {
      await tester.pumpAndSettle();
      expect(
        find.bySemanticsLabel(RegExp('Senin: 12 pengambilan contoh')),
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
          home: const MerchantResultsPage(),
        ),
      );
      final context = tester.element(find.byType(MerchantResultsPage));
      final strings = AppLocalizations.of(context)!;
      expect(find.text(strings.merchantResultsTitle), findsOneWidget);
      expect(find.text(strings.merchantSurplusResultsNav), findsOneWidget);
      expect(find.text(strings.merchantResultsUnavailable), findsNWidgets(3));
      expect(find.text('Hasil'), findsNothing);
      await _tapText(tester, strings.merchantResultsWeek);
      expect(find.text(strings.merchantResultsWeekDemo), findsOneWidget);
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
        const MaterialApp(
          locale: Locale('id'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: MerchantResultsPage(),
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
