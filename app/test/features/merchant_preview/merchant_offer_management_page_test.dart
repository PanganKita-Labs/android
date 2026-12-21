import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_example.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_management_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/generated/app_localizations.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  testWidgets('artwork does not identify the manageable offer', (tester) async {
    MerchantOfferExample? opened;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MerchantSurplusListing(
            name: 'Croissant',
            price: 'Rp15.000',
            oldPrice: 'Rp30.000',
            count: '3',
            symbol: PreviewPhoto.chocolate,
            onOpen: () => opened = MerchantOfferExample.croissant,
          ),
        ),
      ),
    );
    await _openOffer(tester);
    expect(opened, MerchantOfferExample.croissant);
  });
  testWidgets('management links reserved orders and populated editor', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _openOffer(tester);
    await _tapText(tester, 'Lihat daftar pesanan (4)');
    expect(find.text('Pesanan toko'), findsOneWidget);
    expect(find.textContaining('TRS-1042'), findsOneWidget);
    expect(find.textContaining('TRS-1043'), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await _tapText(tester, 'Ubah penawaran');
    expect(
      tester
          .widget<TextFormField>(find.byType(TextFormField).first)
          .controller!
          .text,
      'Croissant isi krim',
    );
    expect(find.text('15.000'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Aktif'), findsOneWidget);
  });
  testWidgets('real merchant entry handles sample pause, resume, and reset', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _openOffer(tester);
    final page = find.byType(MerchantOfferManagementPage);
    expect(
      ModalRoute.of(tester.element(page))?.settings.name,
      AppRoutes.merchantOfferManagementPreview,
    );
    expect(find.text('Aktif'), findsOneWidget);
    expect(find.text('Rp15.000'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Diambil'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.text('Penawaran Diterbitkan'), findsNothing);
    expect(
      find.descendant(of: page, matching: find.byType(Image)),
      findsOneWidget,
    );

    await _tapText(tester, 'Jeda penawaran');
    expect(find.text('Jeda penawaran?'), findsOneWidget);
    await _tapText(tester, 'Batal (tetap aktif)');
    expect(find.text('Aktif'), findsOneWidget);
    expect(find.text('Dijeda'), findsNothing);

    await _tapText(tester, 'Jeda penawaran');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('Aktif'), findsOneWidget);

    await _pauseExample(tester);
    expect(find.text('Dijeda'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    final dismiss = find.byTooltip('Tutup pemberitahuan');
    await _show(tester, dismiss);
    await tester.tap(dismiss);
    await tester.pumpAndSettle();
    expect(find.text('Penawaran dijeda'), findsNothing);
    expect(find.text('Dijeda'), findsOneWidget);
    await _tapText(tester, 'Aktifkan kembali');
    expect(find.text('Aktif'), findsOneWidget);
    expect(find.text('Penawaran aktif'), findsOneWidget);

    await _pauseExample(tester);
    await _tapText(tester, 'Kembali ke surplus');
    expect(find.byType(SurplusPage), findsOneWidget);
    expect(find.text('3 tersedia · 4 dipesan'), findsOneWidget);
    expect(find.text('Dijeda'), findsOneWidget);
    expect(find.text('Aktif 1 · Dijeda 1'), findsOneWidget);
    tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position
        .jumpTo(0);
    await tester.pumpAndSettle();
    expect(find.text('5 paket tersedia'), findsOneWidget);
    expect(find.text('3 tersedia · 4 dipesan'), findsOneWidget);
    await _tapText(tester, 'Pesanan');
    await _tapText(tester, 'Surplus');
    expect(find.text('Dijeda'), findsOneWidget);
    final labels = lookupAppLocalizations(const Locale('id'));
    await _tapText(tester, labels.merchantOrdersQueueAlert(2));
    await _tapText(tester, 'Surplus');
    expect(find.text('Dijeda'), findsOneWidget);
    await _openOffer(tester);
    expect(find.text('Dijeda'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    await openMerchantDashboard(tester);
    await _openOffer(tester);
    expect(find.text('Dijeda'), findsOneWidget);
    await _tapText(tester, 'Aktifkan kembali');
    expect(find.text('Aktif'), findsOneWidget);
    expect(find.text('Dijeda'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the chocolate menu opens its own offer and stock', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _openMenu(tester, 1);
    await _tapText(tester, 'Kelola penawaran');
    expect(find.byType(MerchantOfferManagementPage), findsOneWidget);
    expect(find.text('Croissant isi krim'), findsNothing);
    expect(find.text('5'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Roti isi cokelat'), findsOneWidget);
  });

  testWidgets('invalid route arguments do not fabricate an offer', (
    tester,
  ) async {
    await _openHome(tester);
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(
          AppRoutes.merchantOfferManagementPreview,
          arguments: 'unknown offer',
        )
        .ignore();
    await tester.pumpAndSettle();
    expect(find.text('Penawaran tidak ditemukan.'), findsOneWidget);
    expect(find.text('Jeda penawaran'), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('offer actions are reachable at width $width and 1.6×', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 740);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(_localizedDetail(const Locale('id')));
      await tester.pumpAndSettle();

      final semantics = tester.ensureSemantics();
      try {
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await _tapText(tester, 'Jeda penawaran');
        final modal = find.byType(BottomSheet);
        final cancel = find.descendant(
          of: modal,
          matching: find.widgetWithText(OutlinedButton, 'Batal (tetap aktif)'),
        );
        expect(
          find.descendant(
            of: modal,
            matching: find.text(
              '4 paket sudah dipesan. Pesanan sebelumnya tetap berlaku.',
            ),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: modal,
            matching: find.text('Pengambilan tetap berakhir pukul 20.00 WIB.'),
          ),
          findsOneWidget,
        );
        await _show(tester, cancel);
        expect(cancel.hitTestable(), findsOneWidget);
        expect(tester.getSize(cancel).height, greaterThanOrEqualTo(48));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await tester.tap(cancel);
        await tester.pumpAndSettle();
        await _pauseExample(tester);
        await _tapText(tester, 'Aktifkan kembali');
        expect(tester.takeException(), isNull);
      } finally {
        semantics.dispose();
      }
    });
  }

  for (final (locale, title, pause) in [
    (const Locale('en'), 'Manage offer', 'Pause offer'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '管理优惠',
      '暂停优惠',
    ),
  ]) {
    testWidgets('offer detail is localized in $locale', (tester) async {
      await tester.pumpWidget(_localizedDetail(locale));
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      final button = find.text(pause);
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
      await tester.tap(button);
      await tester.pumpAndSettle();
      final labels = lookupAppLocalizations(locale);
      expect(find.text(labels.merchantManagePauseQuestion), findsOneWidget);
      expect(find.text(labels.merchantManagePauseOrders(4)), findsOneWidget);
      expect(
        find.text(labels.merchantManagePauseSchedule('20:00')),
        findsOneWidget,
      );
      await _tapText(tester, labels.merchantManageCancel);
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.text(labels.merchantManageActive), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Widget _localizedDetail(Locale locale) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: const MerchantOfferManagementPage(
    example: MerchantOfferExample.croissant,
  ),
);

Future<void> _openHome(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  expect(find.byType(HomePage), findsOneWidget);
  expect(find.text('Kelola penawaran'), findsNothing);
}

Future<void> _openSurplus(WidgetTester tester) async {
  await _openHome(tester);
  await openMerchantDashboard(tester);
  expect(find.byType(SurplusPage), findsOneWidget);
}

Future<void> _openOffer(WidgetTester tester) async {
  await _openMenu(tester, 0);
  await _tapText(tester, 'Kelola penawaran');
}

Future<void> _openMenu(WidgetTester tester, int index) async {
  final menus = find.byType(PopupMenuButton<String>);
  if (menus.evaluate().length <= index) {
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
    await tester.pumpAndSettle();
  }
  final menu = menus.at(index);
  await _show(tester, menu);
  await tester.tap(menu);
  await tester.pumpAndSettle();
}

Future<void> _pauseExample(WidgetTester tester) async {
  await _tapText(tester, 'Jeda penawaran');
  final confirm = find.widgetWithText(FilledButton, 'Jeda penawaran');
  await _show(tester, confirm.last);
  await tester.tap(confirm.last);
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String text) async {
  final target = find.text(text);
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      150,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}
