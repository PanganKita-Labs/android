import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/cart/cart_page.dart';
import 'package:pangankita/features/shopping/checkout/checkout_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  _registerCartBehaviorTests();
  _registerStockTests();
  _registerCartResponsiveTests();
}

void _registerStockTests() {
  testWidgets('checkout rechecks stock after pickup agreement', (tester) async {
    final session = DemoSession();
    addTearDown(session.dispose);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);
    final food = session.listings.first.food;
    expect(cart.add(food, quantity: 2), isTrue);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: CheckoutPage(cart: cart),
      ),
    );
    await tester.pumpAndSettle();
    final payment = find.widgetWithText(FilledButton, 'Bayar Sekarang');
    await tester.scrollUntilVisible(find.byType(Checkbox), 150);
    await tester.ensureVisible(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(payment).onPressed, isNotNull);
    expect(session.setStock(food.id, 1), isTrue);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(payment).onPressed, isNull);
    expect(cart.itemCount, 2);
    expect(session.setStock(food.id, 2), isTrue);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(payment).onPressed, isNotNull);
  });

  testWidgets('stock is shared across cart rows and reacts to store edits', (
    tester,
  ) async {
    final session = DemoSession();
    addTearDown(session.dispose);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);
    final food = session.listings.first.food;
    expect(session.setStock(food.id, 3), isTrue);
    expect(cart.add(food), isTrue);
    expect(cart.add(food, addons: {DemoAddon.chili}), isTrue);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: CartPage(cart: cart),
      ),
    );
    await tester.pumpAndSettle();
    final plus = find.byWidgetPredicate(
      (widget) =>
          widget is IconButton && widget.tooltip == 'Tambah ${food.title}',
    );
    final minus = find.byTooltip('Kurangi ${food.title}');
    final checkout = find.widgetWithText(FilledButton, 'Lanjut Checkout');
    await tester.tap(plus.first);
    await tester.pumpAndSettle();
    expect(cart.itemCount, 3);
    expect(session.available(food), 3);
    expect(tester.widget<IconButton>(plus.first).onPressed, isNull);
    expect(tester.widget<IconButton>(plus.last).onPressed, isNull);
    expect(tester.widget<FilledButton>(checkout).onPressed, isNotNull);
    expect(session.setStock(food.id, 2), isTrue);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(checkout).onPressed, isNull);
    expect(find.text('Jumlah melebihi stok yang tersedia.'), findsWidgets);
    await tester.tap(minus.first);
    await tester.pumpAndSettle();
    expect(cart.itemCount, 2);
    expect(tester.widget<FilledButton>(checkout).onPressed, isNotNull);
    expect(session.pause(food.id, paused: true), isTrue);
    await tester.pumpAndSettle();
    expect(cart.add(food), isFalse);
    expect(tester.widget<FilledButton>(checkout).onPressed, isNull);
    expect(session.pause(food.id, paused: false), isTrue);
    expect(session.setStock(food.id, 4), isTrue);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(plus.last).onPressed, isNotNull);
    await tester.tap(plus.last);
    await tester.pumpAndSettle();
    expect(cart.lines.last.quantity, 2);
  });
}

void _registerCartBehaviorTests() {
  testWidgets('cart updates totals, removes lines and shows the empty state', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    expect(cart.add(DemoFood.examples.first), isTrue);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: CartPage(cart: cart),
        routes: {AppRoutes.checkout: (context) => CheckoutPage(cart: cart)},
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ambil di toko'));
    await tester.pumpAndSettle();
    final dialog = find.byType(AlertDialog);
    expect(
      find.descendant(of: dialog, matching: find.text('Mawar Bakery & Cake')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: dialog, matching: find.text('Batas pickup: 20.30')),
      findsOneWidget,
    );
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();
    expect(find.text('Hemat 51%'), findsOneWidget);
    expect(find.text('Flash Sale'), findsNothing);
    expect(
      tester.widget<Text>(find.text('Rp65.000')).style?.decoration,
      TextDecoration.lineThrough,
    );
    await tester.enterText(find.byType(TextField), 'Dua kemasan');
    expect(cart.note, 'Dua kemasan');
    await tester.tap(find.byTooltip('Tambah ${DemoFood.examples.first.title}'));
    await tester.pumpAndSettle();
    expect(cart.subtotal, 64000);
    expect(find.text('Rp64.000'), findsWidgets);
    await tester.tap(find.text('Lanjut Checkout'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckoutPage), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus ${DemoFood.examples.first.title}'));
    await tester.pumpAndSettle();
    expect(find.text('Keranjangmu masih kosong'), findsOneWidget);
    expect(find.text('Lanjut Checkout'), findsNothing);
  });

  testWidgets('cart survives route changes and the Home cart button opens it', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator))
      ..pushNamed<void>(AppRoutes.product(DemoFood.examples.first.id));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Tambah ke keranjang'), 200);
    await tester.ensureVisible(find.text('Tambah ke keranjang'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah ke keranjang'));
    await tester.pumpAndSettle();
    expect(find.byType(CartPage), findsOneWidget);
    navigator
      ..pop()
      ..pop()
      ..pushNamed<void>(AppRoutes.home);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text(DemoFood.examples.first.title), findsOneWidget);
    await tester.tap(find.text('Hapus Semua'));
    await tester.pumpAndSettle();
    expect(find.text('Keranjangmu masih kosong'), findsOneWidget);
  });
}

void _registerCartResponsiveTests() {
  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('cart fits $width with text scale $scale and keyboard', (
        tester,
      ) async {
        final cart = DemoCart();
        addTearDown(cart.dispose);
        expect(
          cart.add(DemoFood.examples.first, addons: DemoAddon.values.toSet()),
          isTrue,
        );
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
                viewInsets: const EdgeInsets.only(bottom: 240),
              ),
              child: child ?? const SizedBox.shrink(),
            ),
            home: CartPage(cart: cart),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(
          find.byType(TextField),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.enterText(find.byType(TextField), 'Kemasan dipisah');
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(
          find.text('Ringkasan pesanan'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
