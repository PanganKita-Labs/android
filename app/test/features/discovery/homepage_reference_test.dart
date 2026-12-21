import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/food_card.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('compact titles retain reference line breaks', (tester) async {
    final examples = <(DemoFood, String)>[
      (DemoFood.examples[0], 'Mawar Coconut\nBuns (Isi 5 pcs)'),
      (DemoFood.examples[3], 'Ayam Paha Atas\nTanpa Tulang'),
      (DemoFood.examples[4], 'Paket Ayam Pop +\nRendang Sapi'),
    ];
    for (final (food, title) in examples) {
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: Scaffold(body: FoodCard(food: food)),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget, reason: food.id);
    }
  });
  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('all four larger category labels fit one row at $width', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 844);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(theme: PanganKitaTheme.light, home: const HomePage()),
      );
      await tester.pumpAndSettle();
      final chips = find.byType(ChoiceChip);
      expect(chips, findsNWidgets(4));
      final first = tester.getCenter(chips.first);
      for (final category in DemoFood.categories) {
        final chip = find.widgetWithText(ChoiceChip, category);
        expect(tester.getCenter(chip).dy, first.dy);
        expect(tester.getRect(chip).right, lessThanOrEqualTo(width - 23));
        expect(
          tester.widget<ChoiceChip>(chip).labelStyle?.fontSize,
          greaterThan(9),
        );
      }
      await tester.tap(chips.last);
      await tester.pumpAndSettle();
      expect(tester.widget<ChoiceChip>(chips.last).selected, isTrue);
      expect(tester.takeException(), isNull);
    });

    for (final scale in [1.0, 1.6]) {
      testWidgets('pickup cards fit $width at text scale $scale', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        for (final food in DemoFood.examples) {
          await tester.pumpWidget(
            MaterialApp(
              theme: PanganKitaTheme.light,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(scale)),
                child: child ?? const SizedBox.shrink(),
              ),
              home: Scaffold(
                body: ListView(
                  padding: const EdgeInsets.all(23),
                  children: [FoodCard(food: food)],
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: food.id);
          expect(find.byIcon(Icons.schedule_outlined), findsOneWidget);
          expect(find.bySemanticsLabel(RegExp('Toko')), findsWidgets);
          expect(find.byIcon(Icons.check_circle), findsOneWidget);
          expect(
            find.textContaining(food.pickupTime, findRichText: true),
            findsOneWidget,
          );
          expect(find.textContaining('Ongkir'), findsNothing);
          await tester.pumpWidget(const SizedBox.shrink());
        }
      });
    }
  }
}
