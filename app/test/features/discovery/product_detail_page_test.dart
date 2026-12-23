import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/shopping/cart/cart_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  _registerProductNavigationTest();
  _registerProductCartTest();
  testWidgets('product quantity respects units already in the cart', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    const food = DemoFood.garlicBread;
    expect(cart.add(food, quantity: 3, addons: {DemoAddon.cheese}), isTrue);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: ProductDetailPage(food: food, cart: cart),
      ),
    );
    await tester.pumpAndSettle();
    final plus = find.widgetWithIcon(IconButton, Icons.add);
    expect(tester.widget<IconButton>(plus).onPressed, isNull);
    cart.setQuantity(cart.lines.single.id, 2);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(plus).onPressed, isNotNull);
    await tester.ensureVisible(plus);
    await tester.pumpAndSettle();
    await tester.tap(plus);
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    expect(tester.widget<IconButton>(plus).onPressed, isNull);
  });
  _registerProductResponsiveTests();
}

void _registerProductNavigationTest() {
  testWidgets('all named product routes preserve selected listing data', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    for (final food in DemoFood.examples) {
      navigator.pushNamed<void>(AppRoutes.product(food.id));
      await tester.pumpAndSettle();
      expect(
        find.text(food.id == 'buns' ? 'Mawar Coconut Buns' : food.title),
        findsOneWidget,
      );
      expect(find.text(food.merchant), findsOneWidget);
      expect(find.text(food.price), findsNWidgets(2));
      expect(tester.takeException(), isNull);
      navigator.pop();
      await tester.pumpAndSettle();
    }
  });
}

// Exercise the per-line cap independently of the four-unit catalog fixture.
class _WellStockedSession extends DemoSession {
  @override
  int available(DemoFood food) =>
      food == DemoFood.garlicBread ? 12 : super.available(food);
}

void _registerProductCartTest() {
  testWidgets('favorite, add-ons and quantity carry into the local cart', (
    tester,
  ) async {
    final session = _WellStockedSession();
    addTearDown(session.dispose);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: ProductDetailPage(food: DemoFood.garlicBread, cart: cart),
        routes: {AppRoutes.cart: (context) => CartPage(cart: cart)},
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Detail produk')).dx -
          tester.getTopRight(find.byType(BackButton)).dx,
      12,
    );
    await tester.tap(find.byTooltip('Favoritkan'));
    await tester.pump();
    expect(find.byTooltip('Hapus favorit'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Keju ekstra'), 100);
    await tester.ensureVisible(find.text('Keju ekstra'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keju ekstra'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<CheckboxListTile>(
            find.widgetWithText(CheckboxListTile, 'Keju ekstra'),
          )
          .value,
      isTrue,
    );
    await tester.scrollUntilVisible(
      find.text(DemoFood.garlicBread.price),
      -100,
    );
    await tester.pumpAndSettle();
    expect(find.text(DemoFood.garlicBread.price), findsOneWidget);
    expect(find.text('Rp42.000'), findsOneWidget);
    await _verifyQuantityBounds(tester);
    expect(find.text('Rp298.000'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Tambah ke keranjang'), 100);
    await tester.tap(find.text('Tambah ke keranjang'));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.byType(CartPage), findsOneWidget);
    expect(cart.lines, hasLength(2));
    expect(cart.itemCount, 9);
    expect(cart.lines.first.addons, [DemoAddon.cheese]);
    expect(cart.lines.first.quantity, 1);
    expect(cart.lines.last.addons, isEmpty);
    expect(cart.lines.last.quantity, 8);
    expect(cart.subtotal, 298000);
  });

  testWidgets('each package keeps its own extras in the cart', (tester) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    final food = DemoFood.examples.last;
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: ProductDetailPage(food: food, cart: cart),
        routes: {AppRoutes.cart: (context) => CartPage(cart: cart)},
      ),
    );
    await tester.pumpAndSettle();
    final chili = find.widgetWithText(CheckboxListTile, 'Chili powder');
    await tester.ensureVisible(chili);
    await tester.tap(chili);
    await tester.ensureVisible(find.byTooltip('Tambah jumlah'));
    await tester.tap(find.byTooltip('Tambah jumlah'));
    await tester.pumpAndSettle();
    expect(find.text('Paket 1'), findsOneWidget);
    expect(find.text('Paket 2'), findsOneWidget);
    final cheese = find.widgetWithText(CheckboxListTile, 'Keju ekstra');
    await tester.ensureVisible(cheese.at(1));
    await tester.tap(cheese.at(1));
    await tester.pumpAndSettle();
    expect(tester.widget<CheckboxListTile>(chili.first).value, isTrue);
    expect(tester.widget<CheckboxListTile>(chili.at(1)).value, isFalse);
    expect(tester.widget<CheckboxListTile>(cheese.first).value, isFalse);
    expect(tester.widget<CheckboxListTile>(cheese.at(1)).value, isTrue);
    expect(find.text('Rp70.400'), findsOneWidget);
    await tester.tap(find.text('Tambah ke keranjang'));
    await tester.pumpAndSettle();
    expect(find.byType(CartPage), findsOneWidget);
    expect(cart.lines, hasLength(2));
    expect(cart.lines.first.addons, [DemoAddon.chili]);
    expect(cart.lines.last.addons, [DemoAddon.cheese]);
    expect(cart.subtotal, 70400);
  });
}

void _registerProductResponsiveTests() {
  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('detail fits $width at scale $scale', (tester) async {
        final cart = DemoCart();
        addTearDown(cart.dispose);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
                padding: const EdgeInsets.only(top: 24, bottom: 24),
              ),
              child: child ?? const SizedBox.shrink(),
            ),
            home: ProductDetailPage(food: DemoFood.examples[3], cart: cart),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.text('Tambah ke keranjang'), 150);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Ulasan Pelanggan'), findsNothing);
        expect(find.text('1/1'), findsNothing);
        expect(find.text('Tambah ke keranjang').hitTestable(), findsOneWidget);
        expect(
          tester.getTopLeft(find.text('Jumlah paket')).dy,
          lessThan(tester.getTopLeft(find.text('Tambahan opsional')).dy),
        );
      });
    }
  }
}

Future<void> _verifyQuantityBounds(WidgetTester tester) async {
  await tester.scrollUntilVisible(
    find.widgetWithIcon(IconButton, Icons.add),
    150,
  );
  expect(
    tester
        .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.remove))
        .onPressed,
    isNull,
  );
  await tester.ensureVisible(find.byTooltip('Tambah jumlah'));
  await tester.pumpAndSettle();
  for (var index = 0; index < 9; index++) {
    await tester.tap(find.byTooltip('Tambah jumlah'));
    await tester.pump();
  }
  expect(find.text('10'), findsOneWidget);
  expect(
    tester
        .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.add))
        .onPressed,
    isNull,
  );
  await tester.tap(find.byTooltip('Kurangi jumlah'));
  await tester.pump();
  expect(find.text('9'), findsOneWidget);
}
