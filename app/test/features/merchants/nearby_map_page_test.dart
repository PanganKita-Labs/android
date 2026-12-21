import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchants/nearby_map_page.dart';
import 'package:pangankita/features/merchants/nearby_stores_page.dart';
import 'package:pangankita/features/merchants/store_detail_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('Peta replaces Home and preserves the selected store via list', (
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
    await tester.tap(find.text('Peta'));
    await tester.pumpAndSettle();

    final map = find.byType(NearbyMapPage);
    final tab = tester.state<State<NearbyMapPage>>(map);
    expect(
      ModalRoute.settingsOf(tester.element(map))?.name,
      AppRoutes.nearbyMap,
    );
    expect(find.byType(HomePage, skipOffstage: false), findsNothing);
    expect(find.byTooltip('Kembali ke daftar toko'), findsNothing);
    expect(
      tester.getBottomLeft(find.text('Lihat daftar')).dy,
      lessThan(tester.getTopLeft(find.byIcon(Icons.my_location)).dy),
    );
    expect(find.byTooltip('Filter'), findsNothing);
    expect(find.byIcon(Icons.tune), findsNothing);
    final open = find.widgetWithText(FilterChip, 'Buka sekarang');
    await tester.tap(open);
    await tester.pumpAndSettle();
    expect(tester.widget<FilterChip>(open).selected, isTrue);
    final discount = find.widgetWithText(FilterChip, 'Diskon');
    await tester.tap(discount);
    await tester.pumpAndSettle();
    final chip = tester.widget<FilterChip>(discount);
    expect(chip.selected, isTrue);
    expect(chip.showCheckmark, isFalse);
    expect(find.byIcon(Icons.local_offer_outlined), findsOneWidget);
    tester.view.physicalSize = const Size(320, 720);
    await tester.pumpAndSettle();
    expect(
      tester.getBottomLeft(find.text('Mawar Bakery & Cake').first).dy,
      lessThan(tester.getTopLeft(find.text('Lihat daftar')).dy),
    );
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    await tester.tap(discount);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<AppBottomNavigation>(find.byType(AppBottomNavigation))
          .selectedIndex,
      3,
    );
    await tester.tap(find.text('Soto Kesawan').first);
    await tester.pumpAndSettle();
    expect(find.text('1 produk'), findsOneWidget);
    await tester.tap(find.text('Lihat daftar'));
    await tester.pumpAndSettle();
    expect(find.byType(NearbyStoresPage), findsOneWidget);
    await tester.tap(find.text('Lihat Peta'));
    await tester.pumpAndSettle();
    expect(tester.state<State<NearbyMapPage>>(map), same(tab));
    expect(find.text('Soto Kesawan'), findsNWidgets(2));
    expect(find.byType(NearbyStoresPage, skipOffstage: false), findsNothing);

    tester.view.physicalSize = const Size(320, 844);
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    for (final store in [
      'Soto Kesawan',
      'Hisana Fried Chicken',
      'Raihan Bakery & Cake',
      'Mawar Bakery & Cake',
    ]) {
      expect(find.text(store).first.hitTestable(), findsOneWidget);
    }
    expect(find.text('Lihat daftar').hitTestable(), findsOneWidget);
    await tester.ensureVisible(find.text('Lihat Toko'));
    await tester.pumpAndSettle();
    expect(find.text('Lihat Toko').hitTestable(), findsOneWidget);
    expect(find.text('Peta').hitTestable(), findsOneWidget);
  });

  testWidgets('nearby list opens map and selected merchant detail', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const NearbyStoresPage(),
        routes: {
          AppRoutes.nearbyMap: (_) => const NearbyMapPage(),
          AppRoutes.store('soto'): (_) =>
              StoreDetailPage(food: DemoFood.examples[1], cart: cart),
        },
      ),
    );
    await tester.tap(find.text('Lihat Peta'));
    await tester.pumpAndSettle();
    expect(find.byType(NearbyMapPage), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsNothing);
    expect(find.byTooltip('Kembali ke daftar toko'), findsOneWidget);
    await tester.tap(find.text('Lihat daftar'));
    await tester.pumpAndSettle();
    expect(find.byType(NearbyStoresPage), findsOneWidget);
    await tester.tap(find.text('Lihat Peta'));
    await tester.pumpAndSettle();
    expect(find.text('Medan'), findsOneWidget);
    await tester.tap(find.text('Soto Kesawan').first);
    await tester.pumpAndSettle();
    expect(find.text('1 produk'), findsOneWidget);
    await tester.tap(find.text('Lihat Toko'));
    await tester.pumpAndSettle();
    expect(find.byType(StoreDetailPage), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('map fits $width at text scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child ?? const SizedBox.shrink(),
            ),
            home: const NearbyMapPage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
