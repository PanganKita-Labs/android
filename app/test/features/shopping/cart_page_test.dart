import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/cart_page.dart';
import 'package:pangankita/features/shopping/checkout_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  _registerCartBehaviorTests();
  _registerCartResponsiveTests();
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
    expect(
      find.text('Ambil sebelum ${DemoFood.examples.first.pickupTime}'),
      findsOneWidget,
    );
    expect(find.text('Keranjang ini tidak menahan stok.'), findsOneWidget);
    expect(find.text('Total contoh'), findsOneWidget);
    await tester.tap(find.byTooltip('Tambah ${DemoFood.examples.first.title}'));
    await tester.pumpAndSettle();
    expect(cart.subtotal, 64000);
    expect(find.text('Rp64.000'), findsWidgets);
    await tester.tap(find.text('Lanjut ke checkout'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckoutPage), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Keranjangmu masih kosong'), findsOneWidget);
    expect(find.text('Lanjut ke checkout'), findsNothing);
  });

  testWidgets('cart survives route changes and the Home cart button opens it', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator))
      ..pushNamed<void>(AppRoutes.product(DemoFood.examples.first.id));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Tambah ke Keranjang (Demo)'),
      200,
    );
    await tester.ensureVisible(find.text('Tambah ke Keranjang (Demo)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah ke Keranjang (Demo)'));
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
    await tester.scrollUntilVisible(
      find.text('Kosongkan keranjang'),
      160,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kosongkan keranjang'));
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
          find.text('Biaya layanan'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
