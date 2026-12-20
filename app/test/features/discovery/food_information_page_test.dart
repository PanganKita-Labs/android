import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/food_information_page.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/messaging/merchant_chat_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';

const _entry = 'Informasi makanan';
const _ask = 'Tanyakan ke toko (contoh)';
const _warning = 'Alergen dan kontak silang belum diketahui';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('home product opens its information and existing offline chat', (
    tester,
  ) async {
    final food = DemoFood.examples[2];
    final navigator = await _pumpAppHome(tester);
    await _tap(tester, food.title);
    expect(find.byType(ProductDetailPage), findsOneWidget);
    await _tap(tester, _entry);

    final foodPage = find.byType(FoodInformationPage);
    expect(foodPage, findsOneWidget);
    expect(
      ModalRoute.of(tester.element(foodPage))?.settings.name,
      AppRoutes.foodInformation(food.id),
    );
    expect(find.text(food.title), findsOneWidget);
    expect(find.text(food.merchant), findsOneWidget);
    expect(find.text(food.pickupTime), findsOneWidget);

    await _tap(tester, _ask);
    final chat = find.byType(MerchantChatPage);
    expect(chat, findsOneWidget);
    expect(tester.widget<MerchantChatPage>(chat).food, same(food));
    expect(find.text('Belum ada contoh pesan untuk toko ini.'), findsOneWidget);
    expect(
      find.text('Percakapan contoh. Pesan tidak dikirim atau disimpan.'),
      findsOneWidget,
    );
    navigator.pop();
    await tester.pumpAndSettle();
    expect(foodPage, findsOneWidget);
    await tester.tap(
      find.descendant(of: foodPage, matching: find.byType(BackButton)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
  });

  testWidgets('every registered product has its own illustrative information', (
    tester,
  ) async {
    final navigator = await _pumpAppHome(tester);
    for (final food in [...DemoFood.examples, DemoFood.garlicBread]) {
      navigator.pushNamed<void>(AppRoutes.product(food.id)).ignore();
      await tester.pumpAndSettle();
      await _tap(tester, _entry);
      final page = find.byType(FoodInformationPage);
      expect(tester.widget<FoodInformationPage>(page).food, same(food));
      expect(find.text(food.pickupTime), findsOneWidget);
      navigator
        ..pop()
        ..pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('offline page never implies verified food data or safety', (
    tester,
  ) async {
    await _pumpInformation(tester);
    expect(find.text('Batas konsumsi'), findsOneWidget);
    expect(find.text('Belum tersedia'), findsNWidgets(5));
    expect(find.text(_warning), findsOneWidget);
    expect(
      find.text('Tidak ada data bukan berarti bebas alergen.'),
      findsOneWidget,
    );
    expect(find.textContaining('0–4'), findsNothing);
    expect(find.textContaining('14 Des'), findsNothing);
    expect(
      tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
      PreviewPhoto.buns,
    );
    expect(find.text('Croissant isi krim'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(
      find.text('Pratinjau offline · data toko tidak terhubung'),
      findsOneWidget,
    );
  });

  testWidgets('example details never become the selected product data', (
    tester,
  ) async {
    await _pumpInformation(tester);
    await tester.tap(find.byTooltip('Contoh informasi makanan'));
    await tester.pumpAndSettle();
    await _tap(tester, 'Contoh lengkap');
    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text(DemoFood.examples.first.title), findsNothing);
    expect(find.text('Kontak silang belum diinformasikan.'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Kontak silang belum diinformasikan.')).dy,
      lessThan(tester.getTopLeft(find.text('Pengambilan')).dy),
    );
    expect(
      tester.getTopLeft(find.text('Batas konsumsi')).dy,
      greaterThan(tester.getTopLeft(find.text('Pengambilan')).dy),
    );
    await _tap(tester, _ask);
    expect(find.byType(MerchantChatPage), findsNothing);
    expect(
      find.text('Contoh terpisah. Toko ini tidak terhubung.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.tap(find.byTooltip('Contoh informasi makanan'));
    await tester.pumpAndSettle();
    await _tap(tester, 'Produk ini · data belum tersedia');
    expect(find.text(_warning), findsOneWidget);
    expect(find.textContaining('14 Des'), findsNothing);
  });

  testWidgets('retry returns to offline and leaving cancels the simulation', (
    tester,
  ) async {
    await _pumpInformation(tester);
    await tester.tap(find.byTooltip('Contoh informasi makanan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contoh memuat'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Memuat informasi makanan…'), findsOneWidget);
    expect(find.text('Bahan'), findsOneWidget);
    expect(find.text('Alergen'), findsOneWidget);
    expect(find.text('Gandum'), findsNothing);
    expect(find.textContaining('0–4'), findsNothing);
    expect(find.textContaining('14 Des'), findsNothing);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Informasi tersimpan'), findsOneWidget);
    for (final allergen in ['Gandum', 'Susu', 'Telur']) {
      expect(find.text(allergen), findsOneWidget);
    }
    expect(find.text('Kontak silang belum diinformasikan.'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Kontak silang belum diinformasikan.')).dy,
      lessThan(tester.getTopLeft(find.text('Pengambilan')).dy),
    );
    expect(
      tester.getTopLeft(find.text('Batas konsumsi')).dy,
      greaterThan(tester.getTopLeft(find.text('Pengambilan')).dy),
    );
    expect(find.text('Perubahan belum dapat diperiksa.'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    final retry = find.text('Coba sambungkan lagi');
    await _show(tester, retry);
    await tester.tap(retry);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('food information fits width $width at 1.6× text', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 740);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await _pumpInformation(tester, scale: 1.6);
      final action = find.widgetWithText(OutlinedButton, _ask);
      await _show(tester, action);
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getSize(action).height, greaterThanOrEqualTo(48));
      await tester.tap(find.byTooltip('Contoh informasi makanan'));
      await tester.pumpAndSettle();
      await _tap(tester, 'Contoh offline');
      final retry = find.text('Coba sambungkan lagi');
      await _show(tester, retry);
      expect(retry.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, unknown, chat) in [
    (
      const Locale('en'),
      'Food information',
      'Allergens and cross-contact are unknown',
      'Ask the store (preview)',
    ),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '食品信息',
      '过敏原和交叉接触情况未知',
      '询问店铺（预览）',
    ),
  ]) {
    testWidgets('food safety labels and chat are localized in $locale', (
      tester,
    ) async {
      await _pumpInformation(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      expect(find.text(unknown), findsOneWidget);
      await _show(tester, find.text(chat));
      expect(find.text(chat), findsOneWidget);
      final labels = lookupAppLocalizations(locale);
      await tester.tap(find.byTooltip(labels.foodPreviewMenu));
      await tester.pumpAndSettle();
      await _tap(tester, labels.foodPreviewOffline);
      expect(find.text(labels.foodDemoWheat), findsOneWidget);
      expect(find.text(labels.foodDemoMilk), findsOneWidget);
      expect(find.text(labels.foodDemoEggs), findsOneWidget);
    });
  }
}

Future<NavigatorState> _pumpAppHome(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  final navigator = tester.state<NavigatorState>(find.byType(Navigator));
  navigator.pushNamed<void>(AppRoutes.home).ignore();
  await tester.pumpAndSettle();
  return navigator;
}

Future<void> _pumpInformation(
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
    home: FoodInformationPage(food: DemoFood.examples.first),
  ),
);

Future<void> _tap(WidgetTester tester, String label) async {
  final widget = find.text(label);
  await _show(tester, widget);
  await tester.tap(widget.first);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      140,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target.first);
  await tester.pumpAndSettle();
}
