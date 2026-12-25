import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_destination_icon.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_order_example.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/results/merchant_results_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

const List<MerchantOrderExample> _orders = MerchantOrderExample.values;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('real Surplus alert, tab and visible cards use the same queue', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    try {
      await _openSurplus(tester, const Locale('id'));
      expect(find.text('2 pesanan perlu disiapkan'), findsOneWidget);
      expect(find.text('3 paket · Batas terdekat 19.00 WIB'), findsOneWidget);
      _expectCube(selected: true);
      await _tap(tester, find.text('2 pesanan perlu disiapkan'));
      final page = find.byType(MerchantOrdersPage);
      expect(page, findsOneWidget);
      final context = tester.element(page);
      expect(
        ModalRoute.of(context)?.settings.name,
        AppRoutes.merchantOrdersPreview,
      );
      final copy = AppLocalizations.of(context)!;
      final tab = find.bySemanticsLabel(
        copy.merchantOrdersTabCount(
          copy.merchantOrdersPreparingTab,
          _orders.length,
        ),
      );
      expect(
        tester.getSemantics(tab).getSemanticsData().flagsCollection.isSelected,
        Tristate.isTrue,
      );
      _expectCube(selected: false);
      for (final order in _orders) {
        final card = find.byKey(ValueKey(order.reference));
        await _show(tester, card);
        expect(card, findsOneWidget);
        expect(
          find.text(copy.merchantOrdersBuyer(order.reference, order.buyer)),
          findsOneWidget,
        );
      }
      expect(find.text(copy.merchantOrdersColdNote), findsOneWidget);
      expect(
        tester
            .widgetList<PreviewThumbnail>(find.byType(PreviewThumbnail))
            .map((item) => item.photo),
        [PreviewPhoto.croissant, PreviewPhoto.chocolate],
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byType(SurplusPage), findsNothing);
    } finally {
      semantics.dispose();
    }
  });

  testWidgets(
    'merchant bottom navigation opens Orders and returns to Surplus',
    (tester) async {
      await _openSurplus(tester, const Locale('id'));
      await _tap(tester, find.text('Pesanan'));
      expect(find.byType(MerchantOrdersPage), findsOneWidget);
      _expectCube(selected: false);
      await _tap(tester, find.text('Surplus'));
      expect(find.byType(SurplusPage), findsOneWidget);
      _expectCube(selected: true);
    },
  );

  for (final orders in [false, true]) {
    final screen = orders ? 'orders' : 'surplus';
    testWidgets('merchant icons follow the $screen artwork', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          routes: {
            AppRoutes.merchantResultsPreview: (context) =>
                MerchantResultsPage(session: MerchantPreviewSession()),
          },
          home: Scaffold(
            bottomNavigationBar: MerchantBottomNavigation(
              session: MerchantPreviewSession(),
              selectedIndex: orders ? 1 : 0,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      _expectCube(selected: !orders);
      final bag = find.byIcon(Icons.shopping_bag_outlined);
      expect(bag, findsOneWidget);
      expect(
        IconTheme.of(tester.element(bag)).color,
        orders ? PanganKitaColors.brandPrimary : PanganKitaColors.textPrimary,
      );
      final icons = find.byType(MerchantDestinationIcon);
      expect(icons, findsNWidgets(2));
      const style = PaintingStyle.stroke;
      expect(
        icons.first,
        paints
          ..rrect(style: style, color: PanganKitaColors.textPrimary)
          ..rrect(style: style, color: PanganKitaColors.textPrimary)
          ..rrect(style: style, color: PanganKitaColors.textPrimary),
      );
      expect(
        icons.last,
        paints
          ..path(style: style, color: PanganKitaColors.textPrimary)
          ..path(
            style: style,
            color: PanganKitaColors.textPrimary,
            includes: const [Offset(13, 6)],
          ),
      );
      final items = find.byType(NavigationDestination);
      expect(items, findsNWidgets(4));
      for (final item in items.evaluate()) {
        expect(item.size!.height, greaterThanOrEqualTo(48));
      }
      await tester.tap(items.at(orders ? 1 : 0));
      await tester.pumpAndSettle();
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        orders ? 1 : 0,
      );
      await tester.tap(items.at(2));
      await tester.pumpAndSettle();
      expect(find.byType(MerchantResultsPage), findsOneWidget);
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        2,
      );
      expect(
        icons.first,
        paints
          ..rrect(style: style, color: PanganKitaColors.brandPrimary)
          ..rrect(style: style, color: PanganKitaColors.brandPrimary)
          ..rrect(style: style, color: PanganKitaColors.brandPrimary),
      );
      expect(find.text('Halaman toko ini belum tersedia.'), findsNothing);
    });
  }

  testWidgets('ready action moves exactly one order into the pickup queue', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: MerchantOrdersPage(session: MerchantPreviewSession()),
      ),
    );
    final prepare = find.widgetWithText(FilledButton, 'Tandai siap diambil');
    expect(prepare, findsNWidgets(2));
    expect(
      find.widgetWithText(OutlinedButton, 'Tandai siap diambil'),
      findsNothing,
    );
    expect(find.byType(Badge), findsOneWidget);
    expect(find.widgetWithText(Badge, '2'), findsOneWidget);
    expect(find.widgetWithText(Badge, '0'), findsNothing);
    await _tap(tester, prepare.first);
    expect(find.widgetWithText(Badge, '1'), findsNWidgets(2));
    expect(find.widgetWithText(Badge, '0'), findsNothing);
    expect(find.byKey(const ValueKey('TRS-1042')), findsNothing);
    expect(find.byKey(const ValueKey('TRS-1043')), findsOneWidget);
    await _tap(tester, find.text('Siap Diambil'));
    expect(find.text('Belum ada pesanan siap diambil saat ini.'), findsNothing);
    expect(find.byKey(const ValueKey('TRS-1042')), findsOneWidget);
    expect(find.byKey(const ValueKey('TRS-1043')), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Cek kode'), findsOneWidget);
    expect(prepare, findsNothing);
  });

  for (final locale in const [
    Locale('en'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    testWidgets(
      'real merchant order fields and empty states localize in $locale',
      (tester) async {
        await _openSurplus(tester, locale);
        final surplusContext = tester.element(find.byType(SurplusPage));
        final copy = AppLocalizations.of(surplusContext)!;
        expect(
          find.text(copy.merchantOrdersQueueAlert(_orders.length)),
          findsOneWidget,
        );
        await _tap(tester, find.text(copy.navOrders));
        final page = find.byType(MerchantOrdersPage);
        expect(page, findsOneWidget);
        final context = tester.element(page);
        expect(find.text(copy.uiMerchantOrdersTitle), findsOneWidget);
        expect(find.text(copy.merchantOrdersPreparingTab), findsOneWidget);
        expect(find.text(copy.merchantOrdersReadyTab), findsOneWidget);
        expect(find.text(copy.merchantOrdersCompletedTab), findsOneWidget);
        expect(find.text(copy.merchantSurplusNav), findsOneWidget);
        expect(find.text(copy.merchantSurplusResultsNav), findsOneWidget);
        expect(
          find.text(
            copy.merchantOrdersDeadline(_orders.first.deadlineLabel(context)),
          ),
          findsOneWidget,
        );
        expect(find.text('Rp30.000 · QRIS'), findsOneWidget);
        expect(find.text(copy.merchantOrdersColdNote), findsOneWidget);
        expect(find.text('Disiapkan'), findsNothing);
        expect(find.text('Bayar di toko (contoh)'), findsNothing);
        await _tap(tester, find.text(copy.merchantOrdersReadyTab));
        expect(find.text(copy.merchantOrdersReadyEmpty), findsOneWidget);
        await _tap(tester, find.text(copy.merchantOrdersCompletedTab));
        expect(find.text(copy.merchantOrdersCompletedEmpty), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('merchant orders fit $width with enlarged text', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: MerchantOrdersPage(session: MerchantPreviewSession()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final card = find.byKey(ValueKey(_orders.first.reference));
      final photo = find.descendant(
        of: card,
        matching: find.byType(PreviewThumbnail),
      );
      final buyer = find.descendant(
        of: card,
        matching: find.textContaining(_orders.first.reference),
      );
      expect(
        tester.getTopLeft(buyer).dy,
        greaterThanOrEqualTo(tester.getBottomLeft(photo).dy),
      );
      final action = find.text('Tandai siap diambil');
      await _show(tester, action);
      expect(action.first.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

void _expectCube({required bool selected}) {
  expect(
    find.byType(MerchantSurplusIcon),
    paints..path(
      color: selected
          ? PanganKitaColors.brandPrimary
          : PanganKitaColors.textPrimary,
      style: PaintingStyle.stroke,
      includes: const [Offset(12, 6), Offset(5, 12), Offset(18, 14)],
      excludes: const [Offset(2, 2), Offset(22, 22)],
    ),
  );
}

Future<void> _openSurplus(WidgetTester tester, Locale locale) async {
  await tester.pumpWidget(PanganKitaApp(initialLocale: locale));
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  final context = tester.element(find.byType(HomePage));
  expect(
    find.text(AppLocalizations.of(context)!.uiMerchantPreviewLink),
    findsNothing,
  );
  await openMerchantDashboard(tester);
  expect(find.byType(SurplusPage), findsOneWidget);
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await _show(tester, finder);
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      150,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
}
