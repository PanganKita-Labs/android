import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchants/nearby_stores_page.dart';
import 'package:pangankita/features/merchants/store_detail_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('store card opens detail and adds a sample product', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const NearbyStoresPage(),
        routes: {
          AppRoutes.store('buns'): (context) =>
              StoreDetailPage(food: DemoFood.examples.first, cart: cart),
          AppRoutes.cart: (context) => const Scaffold(body: Text('Keranjang')),
        },
      ),
    );
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('Mawar Bakery & Cake'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Toko'), findsOneWidget);
    await tester.tap(find.byTooltip('Favoritkan'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<Icon>(find.byIcon(Icons.favorite)).color,
      PanganKitaColors.danger,
    );
    await tester.tap(find.byTooltip('Hapus favorit'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(
      tester.getCenter(find.text('Isi 5 pcs')).dy,
      closeTo(tester.getCenter(find.text('Sisa 5 paket')).dy, 1),
    );
    final address = find.text('Mandala by Pass, Medan');
    final pickup = find.text('Ambil 19.30–20.30');
    final separation =
        tester.getTopLeft(pickup).dy - tester.getBottomLeft(address).dy;
    expect(separation, inInclusiveRange(0, 8));
    expect(find.text('Lihat peta ›').hitTestable(), findsOneWidget);
    expect(find.text('Buka'), findsOneWidget);
    expect(find.text('Mawar Coconut Buns'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -260));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Tambah produk ke keranjang').first);
    await tester.pumpAndSettle();
    expect(cart.itemCount, 1);
    await tester.tap(find.text('Ulasan'));
    await tester.pumpAndSettle();
    expect(find.text('Ulasan toko'), findsOneWidget);
    expect(find.text('Vincent · 5 bintang'), findsOneWidget);
    expect(find.text('Rotinya enak dan pengambilannya cepat.'), findsOneWidget);
    await tester.tap(find.text('Tentang'));
    await tester.pumpAndSettle();
    expect(find.text('Tentang toko'), findsOneWidget);
    expect(find.text('Kategori: Roti & Pastry'), findsOneWidget);
    expect(find.text('Lokasi pickup: Mandala by Pass, Medan'), findsOneWidget);
    await tester.tap(find.text('Produk'));
    await tester.pumpAndSettle();
    expect(find.text('Mawar Coconut Buns'), findsOneWidget);
    await tester.tap(find.textContaining('Lihat Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Keranjang'), findsOneWidget);
  });

  testWidgets('non-Mawar store does not show garlic-bread copy', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: StoreDetailPage(food: DemoFood.examples[1], cart: cart),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Soto Kesawan'), findsOneWidget);
    expect(find.textContaining('garlic butter'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('store hero and garlic photo assets decode', (tester) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: StoreDetailPage(food: DemoFood.examples.first, cart: cart),
      ),
    );
    final context = tester.element(find.byType(StoreDetailPage));
    await tester.runAsync(() async {
      await precacheImage(
        const AssetImage('assets/prototype/store-croissants.webp'),
        context,
      );
      await precacheImage(
        const AssetImage('assets/prototype/garlic-bread.webp'),
        context,
      );
    });
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/prototype/store-croissants.webp',
      ),
      findsOneWidget,
    );
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('store detail fits $width at scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        final cart = DemoCart();
        addTearDown(cart.dispose);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child ?? const SizedBox.shrink(),
            ),
            home: StoreDetailPage(food: DemoFood.examples.first, cart: cart),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(
          find.text('Mawar Coconut Buns'),
          100,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Ulasan'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Tentang'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
