import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/shared/reference_icon.dart';

import '../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('buyer tabs keep the same outlines when selected', (
    tester,
  ) async {
    for (var selected = 0; selected < 4; selected++) {
      await _show(tester, AppBottomNavigation(selectedIndex: selected));
      expect(
        tester
            .widgetList<ReferenceIcon>(find.byType(ReferenceIcon))
            .map((icon) => icon.name),
        ['home', 'chat'],
      );
      expect(find.byIcon(Icons.shopping_bag_outlined), findsOneWidget);
      expect(find.byIcon(Icons.map_outlined), findsOneWidget);
      final icons = find.byWidgetPredicate(
        (widget) => widget is Icon || widget is ReferenceIcon,
      );
      expect(icons, findsNWidgets(4));
      for (var index = 0; index < 4; index++) {
        final element = tester.element(icons.at(index));
        final tint = index == selected
            ? PanganKitaColors.brandPrimary
            : PanganKitaColors.textPrimary;
        final theme = IconTheme.of(element);
        expect(theme.fill, 0);
        expect(theme.color, tint);
        if (element.widget is ReferenceIcon) {
          final image = find.descendant(
            of: icons.at(index),
            matching: find.byType(Image),
          );
          expect(tester.widget<Image>(image).color, tint);
        }
      }
    }
  });

  testWidgets('buyer and merchant tabs match at each text scale and inset', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    final session = MerchantPreviewSession();
    addTearDown(session.dispose);
    for (final scale in [0.8, 1.0, 1.6]) {
      final inset = scale == 1 ? 0.0 : 24.0;
      final height = scale > 1 ? 54 * scale : 54.0;
      for (final bar in [
        for (var i = 0; i < 4; i++) AppBottomNavigation(selectedIndex: i),
        for (var i = 0; i < 3; i++)
          MerchantBottomNavigation(selectedIndex: i, session: session),
      ]) {
        await _show(tester, bar, scale: scale, inset: inset);
        final nav = find.byType(NavigationBar);
        expect(tester.getSize(nav).height, closeTo(height + inset, 0.01));
        final tabs = find.byType(NavigationDestination);
        expect(tabs, findsNWidgets(4));
        final selected = tester.widget<NavigationBar>(nav).selectedIndex;
        for (var i = 0; i < 4; i++) {
          final tab = tabs.at(i);
          final bounds = tester.getRect(tab);
          expect(bounds.width, 80);
          expect(bounds.height, closeTo(height, 0.01));
          final label = find.descendant(of: tab, matching: find.byType(Text));
          final style = tester.widget<Text>(label).style!;
          expect(style.fontFamily, PanganKitaTheme.emphasisFontFamily);
          expect(style.fontSize, 12);
          expect(
            style.fontWeight,
            i == selected ? FontWeight.w700 : FontWeight.w600,
          );
          expect(
            style.color,
            i == selected
                ? PanganKitaColors.brandPrimary
                : PanganKitaColors.navigationInactive,
          );
          expect(
            tester.getBottomLeft(label).dy,
            lessThanOrEqualTo(bounds.bottom),
          );
        }
        expect(
          tester.getSize(find.byIcon(Icons.shopping_bag_outlined)),
          const Size.square(24),
        );
        expect(tester.takeException(), isNull);
      }
    }
  });
}

Future<void> _show(
  WidgetTester tester,
  Widget bar, {
  double scale = 1,
  double inset = 0,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: PanganKitaTheme.light,
      home: MediaQuery(
        data: MediaQueryData(
          textScaler: TextScaler.linear(scale),
          padding: EdgeInsets.only(bottom: inset),
        ),
        child: Scaffold(bottomNavigationBar: bar),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
