import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/discovery/hero_banner.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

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
      await tester.tap(find.text('Pesan sekarang'));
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
