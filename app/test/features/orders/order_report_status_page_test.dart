import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/order_help_sheet.dart';
import 'package:pangankita/features/orders/order_report_status_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';

const _previewEntry = 'Lihat contoh status laporan';
const _reportStatus = 'Status laporan';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('real customer order help opens a separate status example', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();

    await _tap(tester, 'Pesanan');
    final detail = find.text('Detail Pesanan');
    if (detail.evaluate().isEmpty) {
      await tester.scrollUntilVisible(detail, 150);
    }
    await tester.ensureVisible(detail.first);
    await tester.tap(detail.first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Buka Bantuan Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text(_previewEntry), findsNothing);
    await _tap(tester, 'Pesanan tidak sesuai');
    expect(
      find.text('Pelaporan masalah pesanan belum tersedia dalam demo offline.'),
      findsOneWidget,
    );
    await _tap(tester, _previewEntry);

    final report = find.byType(OrderReportStatusPage);
    expect(report, findsOneWidget);
    expect(
      ModalRoute.of(tester.element(report))?.settings.name,
      AppRoutes.orderReportStatusPreview,
    );
    expect(find.text(_reportStatus), findsOneWidget);
    expect(find.text('#LP-DEMO-0241 · Pesanan #PK-DEMO-1042'), findsOneWidget);
    expect(find.textContaining('Mawar'), findsNothing);
    await tester.tap(
      find.descendant(of: report, matching: find.byType(BackButton)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(OrderHelpSheet), findsOneWidget);
    expect(find.text('Hubungi Customer Service'), findsOneWidget);
  });

  testWidgets(
    'the timeline and example refund never claim a financial result',
    (tester) async {
      await _pumpPreview(tester);
      final events = [
        'Laporan diterima',
        'Bukti sedang diperiksa',
        'Keputusan laporan',
      ].map((event) => tester.getTopLeft(find.text(event)).dy).toList();
      expect(events, orderedEquals([...events]..sort()));
      expect(
        find.text('Pratinjau offline · bukan laporan nyata'),
        findsOneWidget,
      );
      expect(find.text('Belum diputuskan'), findsOneWidget);
      expect(find.textContaining('dana diterima'), findsNothing);
      expect(find.byType(TextField), findsNothing);
    },
  );

  testWidgets(
    'opens a built-in attachment illustration, then returns to the same status',
    (tester) async {
      await _pumpPreview(tester);
      await _tap(tester, 'Lihat');
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Lampiran contoh'), findsOneWidget);
      expect(
        find.textContaining('Tidak ada foto yang diunggah'),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.bakery_dining_outlined), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      await _tap(tester, 'Tutup');
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Sedang ditinjau'), findsOneWidget);
    },
  );

  testWidgets('adding information or seeking help never sends anything', (
    tester,
  ) async {
    await _pumpPreview(tester);
    await _tap(tester, 'Tambahkan informasi');
    expect(
      find.text(
        'Informasi dan foto tidak dapat dikirim dalam pratinjau offline.',
      ),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await _tap(tester, 'Hubungi bantuan');
    expect(
      find.text('Bantuan langsung tidak terhubung dalam pratinjau offline.'),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNothing);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('report fits width $width and 1.6x text', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 700);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await _pumpPreview(tester, scale: 1.6);
      expect(find.text(_reportStatus), findsOneWidget);
      await _tap(tester, 'Lihat');
      expect(tester.takeException(), isNull);
      await _tap(tester, 'Tutup');
      final bottomAction = find.text('Hubungi bantuan');
      await _show(tester, bottomAction);
      expect(bottomAction.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, heading, review, pending) in [
    (const Locale('en'), 'Report status', 'Under review', 'Decision pending'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '报告状态',
      '审核中',
      '尚未作出决定',
    ),
  ]) {
    testWidgets('report headings and decision localized in $locale', (
      tester,
    ) async {
      await _pumpPreview(tester, locale: locale);
      expect(find.text(heading), findsOneWidget);
      expect(find.text(review), findsOneWidget);
      expect(find.text(pending), findsOneWidget);
    });
  }
}

Future<void> _pumpPreview(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
}) => tester.pumpWidget(
  MaterialApp(
    theme: PanganKitaTheme.light,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: child ?? const SizedBox.shrink(),
    ),
    home: const OrderReportStatusPage(),
  ),
);

Future<void> _tap(WidgetTester tester, String label) async {
  final target = find.text(label);
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      145,
      scrollable: find.byType(Scrollable).last,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}
