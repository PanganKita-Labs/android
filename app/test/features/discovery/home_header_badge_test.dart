import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_cart_badge_scope.dart';
import 'package:pangankita/features/discovery/home_header.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('Home cart badge follows item quantities and hides when empty', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: HomeCartBadgeScope(
          cart: cart,
          child: Scaffold(
            body: HomeHeader(
              location: 'Mandala by Pass, Medan',
              onLocationTap: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('0'), findsNothing);
    expect(
      find.descendant(
        of: find.byTooltip('Notifikasi'),
        matching: find.byType(Badge),
      ),
      findsOneWidget,
    );

    cart.add(DemoFood.examples.first, quantity: 2);
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    cart.setQuantity(cart.lines.single.id, 3);
    await tester.pump();
    expect(find.text('3'), findsOneWidget);

    cart.clear();
    await tester.pump();
    expect(find.text('3'), findsNothing);
  });
}
