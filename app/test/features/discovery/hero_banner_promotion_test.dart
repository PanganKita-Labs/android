import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/discovery/hero_banner.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/shared/demo_session.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('beta artwork links to the local croissant and its real saving', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.pushNamed<void>(AppRoutes.home).ignore();
    await tester.pumpAndSettle();
    final banner = find.byType(HeroBanner);
    final artwork = find.descendant(
      of: banner,
      matching: find.image(const AssetImage('assets/prototype/hero.png')),
    );
    expect(artwork, findsNothing);
    final session = DemoSession.of(tester.element(banner))
      ..setArea('Medan Tembung');
    await tester.pumpAndSettle();
    expect(artwork, findsOneWidget);
    expect(
      find.descendant(of: banner, matching: find.text('FLASH SALE')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: banner, matching: find.text('Hemat 50%')),
      findsOneWidget,
    );
    await tester.tap(find.text('Pesan Sekarang!'));
    await tester.pumpAndSettle();
    final detail = tester.widget<ProductDetailPage>(
      find.byType(ProductDetailPage),
    );
    expect(detail.food.id, 'croissant');
    expect(detail.cart.itemCount, 0);
    nav.pop();
    await tester.pumpAndSettle();
    for (final name in ['Mawar Coconut Buns', 'Roti Abon Ayam']) {
      await tester.drag(banner, const Offset(-100, 0));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: banner, matching: find.text(name)),
        findsOneWidget,
      );
    }
    session.setArea('Mandala by Pass, Medan');
    await tester.pumpAndSettle();
    expect(artwork, findsNothing);
    expect(
      find.descendant(of: banner, matching: find.text('Mawar Coconut Buns')),
      findsOneWidget,
    );
  });

  testWidgets('swipe, wrap, and open the displayed food without ordering', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.pushNamed<void>(AppRoutes.home).ignore();
    await tester.pumpAndSettle();
    for (final id in ['buns', 'soto', 'roti', 'buns']) {
      expect(
        find.descendant(
          of: find.byType(HeroBanner),
          matching: find.text('Hemat 51%'),
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Pesan Sekarang!'));
      await tester.pumpAndSettle();
      final detail = tester.widget<ProductDetailPage>(
        find.byType(ProductDetailPage),
      );
      expect(detail.food.id, id);
      expect(detail.cart.itemCount, 0);
      nav.pop();
      await tester.pumpAndSettle();
      if (id == 'soto') {
        await tester.tap(
          find.bySemanticsLabel('Penawaran 2 dari 3. Lihat berikutnya'),
        );
      } else {
        await tester.drag(find.byType(HeroBanner), const Offset(-100, 0));
      }
      await tester.pumpAndSettle();
    }
  });
}
