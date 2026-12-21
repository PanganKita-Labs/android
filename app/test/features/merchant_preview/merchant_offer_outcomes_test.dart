import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft_page.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_orders_page.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';

const _published = 'Simulasi penawaran terbit';
const _less = 'Kurangi stok contoh';
const _more = 'Tambah stok contoh';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('closed count and menus match the two source offers', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _tap(tester, find.text('Ditutup'));
    final tab = find.widgetWithText(TextButton, 'Ditutup');
    final menus = find.byTooltip('Opsi penawaran contoh');
    expect(menus, findsNWidgets(2));
    expect(find.descendant(of: tab, matching: find.text('2')), findsOneWidget);

    for (final (index, example, action) in [
      (0, MerchantCopyExample.bread, 'Tawarkan roti lagi'),
      (1, MerchantCopyExample.croissant, 'Tawarkan lagi'),
    ]) {
      await _tap(tester, menus.at(index));
      await _tap(
        tester,
        find.widgetWithText(PopupMenuItem<MerchantCopyExample>, action),
      );
      final form = tester.widget<MerchantOfferCopyDraftPage>(
        find.byType(MerchantOfferCopyDraftPage),
      );
      expect(form.example, example);
      expect(form.session, isNotNull);
      await _back(tester);
    }
  });

  testWidgets('each closed offer restores only its own saved inputs', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _tap(tester, find.text('Ditutup'));
    expect(find.text('Stok habis'), findsOneWidget);
    expect(find.text('Jadwal berakhir'), findsOneWidget);
    expect(find.textContaining('3 paket tidak terjual'), findsOneWidget);
    expect(find.textContaining('21.00 WIB'), findsOneWidget);
    await _tap(tester, find.text('Tawarkan roti lagi'));
    expect(find.text('Roti isi cokelat'), findsOneWidget);
    expect(find.text('Rp10.000'), findsOneWidget);
    expect(find.text('Rp20.000'), findsOneWidget);
    final photo = tester.widget<PreviewThumbnail>(
      find.byType(PreviewThumbnail),
    );
    expect(photo.photo, PreviewPhoto.chocolate);
    await _saveQuantity(tester, '', '5');
    await _tap(tester, find.text('Tawarkan lagi'));
    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text('Rp15.000'), findsOneWidget);
    await _saveQuantity(tester, '', '8');
    await _tap(tester, find.text('Tawarkan roti lagi'));
    expect(await _quantity(tester), '5');
    await _back(tester);
    await _tap(tester, find.text('Tawarkan lagi'));
    expect(await _quantity(tester), '8');
    await _back(tester);
    await _tap(tester, find.text('Lihat pesanan (2)'));
    expect(find.byType(MerchantOrdersPage), findsOneWidget);
  });

  testWidgets('a foreign owner cannot write the saved sample drafts', (
    tester,
  ) async {
    await _openSurplus(tester);
    final other = ValueNotifier<MerchantOfferCopyDraft?>(null);
    addTearDown(other.dispose);
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(
          AppRoutes.merchantOfferCopyDraftPreview,
          arguments: (owner: other, example: MerchantCopyExample.bread),
        )
        .ignore();
    await tester.pumpAndSettle();
    final page = tester.widget<MerchantOfferCopyDraftPage>(
      find.byType(MerchantOfferCopyDraftPage),
    );
    expect(page.session, isNull);
    expect(find.text('Berhasil disalin ke draf contoh'), findsNothing);
  });

  testWidgets('published example isolates quantities and previews sharing', (
    tester,
  ) async {
    await _openSurplus(tester);
    await _openPublication(tester);
    expect(find.text('Penawaran diterbitkan'), findsOneWidget);
    expect(find.textContaining('tidak terlihat oleh pembeli'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(2));
    expect(find.text('3'), findsNWidgets(2));
    await _tap(tester, find.byTooltip('Tutup pemberitahuan'));
    expect(find.text('Penawaran diterbitkan'), findsNothing);
    await _tap(tester, find.byTooltip(_less));
    await _tap(tester, find.byTooltip(_less));
    expect(find.text('1'), findsNWidgets(2));
    final less = find.widgetWithIcon(IconButton, Icons.remove);
    expect(tester.widget<IconButton>(less).onPressed, isNull);
    await _tap(tester, find.byTooltip(_more));
    expect(find.text('2'), findsNWidgets(2));
    await _tap(tester, find.text('Bagikan ke pelanggan'));
    expect(find.textContaining('tidak ada yang dikirim'), findsOneWidget);
    expect(find.text('2 paket tersedia dalam simulasi'), findsOneWidget);
    await _back(tester);
    await _tap(tester, find.byType(PopupMenuButton<String>));
    await _tap(tester, find.text('Atur ulang simulasi'));
    expect(find.text('Penawaran diterbitkan'), findsOneWidget);
    expect(find.text('3'), findsNWidgets(2));
    await _tap(tester, find.byTooltip(_more));
    await _back(tester);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    await _tap(tester, find.byTooltip(_published));
    expect(find.text('3'), findsNWidgets(2));
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('both outcomes remain accessible at $width and 1.6×', (
      tester,
    ) async {
      await _openSurplus(tester, width: width, scale: 1.6);
      await _tap(tester, find.text('Ditutup'));
      await _show(tester, find.text('Tawarkan lagi'));
      expect(find.text('Tawarkan lagi').hitTestable(), findsOneWidget);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await tester.scrollUntilVisible(
        find.text('Aktif (2)'),
        -180,
        scrollable: find.byType(Scrollable).first,
      );
      await _tap(tester, find.text('Aktif (2)'));
      await _openPublication(tester);
      await _tap(tester, find.byTooltip(_more));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await _tap(tester, find.text('Lihat tampilan pembeli'));
      expect(find.text('4 paket tersedia dalam simulasi'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Future<void> _openSurplus(
  WidgetTester tester, {
  double width = 390,
  double scale = 1,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 844);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await _tap(tester, find.text('Lihat pratinjau untuk toko'));
}

Future<void> _openPublication(WidgetTester tester) async {
  await _tap(tester, find.byTooltip('Opsi penawaran contoh').first);
  await _tap(tester, find.text('Kelola penawaran'));
  expect(find.text('Penawaran diterbitkan'), findsNothing);
  await _tap(tester, find.byTooltip(_published));
}

Future<String> _quantity(WidgetTester tester) async {
  final field = find.widgetWithText(TextFormField, 'Jumlah paket contoh');
  await _show(tester, field);
  return tester.widget<TextFormField>(field).controller!.text;
}

Future<void> _saveQuantity(
  WidgetTester tester,
  String before,
  String after,
) async {
  expect(await _quantity(tester), before);
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Jumlah paket contoh'),
    after,
  );
  await _tap(tester, find.text('Simpan draf'));
  expect(find.textContaining('Draf contoh tersimpan'), findsOneWidget);
  await _back(tester);
}

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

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
