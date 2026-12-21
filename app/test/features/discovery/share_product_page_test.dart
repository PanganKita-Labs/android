import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/share_product_page.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  testWidgets('only own store listings hide the share-to-chat link', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final session = DemoSession();
    addTearDown(session.dispose);
    final own = session.listings.first.food;
    Future<void> open(DemoFood food) async {
      await tester.pumpWidget(
        session.wrap(
          MaterialApp(
            theme: PanganKitaTheme.light,
            home: ShareProductPage(food: food),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await open(own);
    expect(find.text('Bagikan di chat'), findsOneWidget);
    session.account.switchRole();
    await tester.pumpAndSettle();
    expect(find.text('Bagikan di chat'), findsNothing);
    final copy = find.widgetWithText(ListTile, 'Salin informasi produk');
    expect(tester.widget<ListTile>(copy).trailing, isNull);
    final avatar = find.descendant(
      of: copy,
      matching: find.byType(CircleAvatar),
    );
    expect(
      tester.widget<CircleAvatar>(avatar).backgroundColor,
      PanganKitaColors.savingsSurface,
    );
    expect(
      find.descendant(of: avatar, matching: find.byIcon(Icons.copy_outlined)),
      findsOneWidget,
    );
    await open(DemoFood.buns);
    expect(find.text('Bagikan di chat'), findsOneWidget);
  });
}
