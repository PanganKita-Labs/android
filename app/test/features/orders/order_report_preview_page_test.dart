import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/order_detail_page.dart';
import 'package:pangankita/features/orders/order_report_preview_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

const _entry = 'Laporkan masalah (contoh)';
const _check = 'Periksa isian contoh';
const _addAttachment = 'Tambah foto contoh';
const _checked = 'Isian contoh sudah lengkap. Tidak ada laporan yang dikirim.';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('order navigation opens and dismisses its own example form', (
    tester,
  ) async {
    final nav = await _pumpApp(tester);
    nav.pushNamed<void>(AppRoutes.home).ignore();
    await tester.pumpAndSettle();
    final orders = find.descendant(
      of: find.byType(AppBottomNavigation),
      matching: find.text('Pesanan'),
    );
    await tester.tap(orders);
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Detail Pesanan').first);
    await _tap(tester, find.text(_entry));

    final form = find.byType(OrderReportPreviewPage);
    expect(
      tester.widget<OrderReportPreviewPage>(form).food,
      DemoFood.examples.first,
    );
    expect(
      ModalRoute.of(tester.element(form))?.settings.name,
      AppRoutes.orderReportPreview,
    );
    expect(find.text(DemoFood.examples.first.title), findsOneWidget);
    expect(find.textContaining('#PK-'), findsNothing);
    final input = find.byType(TextFormField);
    await _show(tester, input);
    await tester.enterText(input, 'Kemasan contoh perlu diperiksa.');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(OrderDetailPage), findsOneWidget);

    await _tap(tester, find.text(_entry));
    expect(find.text('Kemasan contoh perlu diperiksa.'), findsNothing);
    expect(find.text(_addAttachment), findsOneWidget);
  });

  testWidgets('missing and short answers never complete the preview', (
    tester,
  ) async {
    await _pumpForm(tester);
    await _tap(tester, find.text(_check));
    expect(find.text('Pilih jenis masalah.'), findsOneWidget);
    expect(find.text('Pilih solusi yang diharapkan.'), findsOneWidget);
    expect(find.text(_checked), findsNothing);

    final quality = find.text('Kualitas makanan');
    await _tap(tester, quality);
    expect(tester.widget<Text>(quality).style?.color, PanganKitaColors.inkDeep);
    await _tap(tester, find.text('Pengembalian dana'));
    final input = find.byType(TextFormField);
    await _show(tester, input);
    await tester.enterText(input, '  123456789  ');
    await _tap(tester, find.text(_check));
    expect(find.text(_checked), findsNothing);

    await tester.enterText(input, '1234567890');
    await _tap(tester, find.text(_check));
    expect(find.text(_checked), findsOneWidget);
    expect(find.byType(OrderReportPreviewPage), findsOneWidget);
    expect(find.text('1234567890'), findsOneWidget);
  });

  testWidgets('one optional sample illustration can be added and removed', (
    tester,
  ) async {
    await _pumpForm(tester);
    expect(find.byType(Image), findsNothing);
    await _tap(tester, find.text(_addAttachment));
    expect(find.text('Ilustrasi contoh'), findsOneWidget);
    expect(find.text(_addAttachment), findsNothing);
    await _tap(tester, find.byTooltip('Hapus foto contoh'));
    expect(find.text('Ilustrasi contoh'), findsNothing);
    expect(find.text(_addAttachment), findsOneWidget);
  });

  testWidgets('unknown route argument shows no form or customer data', (
    tester,
  ) async {
    final nav = await _pumpApp(tester);
    nav.pushNamed<void>(AppRoutes.orderReportPreview, arguments: 103).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(OrderReportPreviewPage), findsNothing);
    expect(find.text('Contoh pesanan tidak tersedia.'), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('report form fits $width at 1.6× with keyboard insets', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 760);
      tester.view.viewInsets = const FakeViewPadding(bottom: 250);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpForm(tester, scale: 1.6);
      final button = find.widgetWithText(FilledButton, _check);
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
      expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, action) in [
    (const Locale('en'), 'Report a problem', 'Check demo inputs'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '报告问题',
      '检查示例表单',
    ),
  ]) {
    testWidgets('form and action are localized in $locale', (tester) async {
      await _pumpForm(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      final button = find.widgetWithText(FilledButton, action);
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
    });
  }
}

Future<NavigatorState> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  return tester.state<NavigatorState>(find.byType(Navigator));
}

Future<void> _pumpForm(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
}) => tester.pumpWidget(
  MaterialApp(
    theme: PanganKitaTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    locale: locale,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: child ?? const SizedBox.shrink(),
    ),
    home: OrderReportPreviewPage(food: DemoFood.examples.first),
  ),
);

Future<void> _tap(WidgetTester tester, Finder target) async {
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      180,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}
