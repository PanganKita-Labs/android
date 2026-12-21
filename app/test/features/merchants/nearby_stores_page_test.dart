import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchants/nearby_stores_page.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets(
    'Home merchant banner opens full store cards with filters and no search',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: const HomePage(),
          routes: {
            AppRoutes.nearbyStores: (context) => const NearbyStoresPage(),
          },
        ),
      );
      await tester.scrollUntilVisible(
        find.text('Toko Terlaris'),
        160,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Temukan toko favorit banyak orang.'), findsOneWidget);
      await tester.tap(find.text('Toko Terlaris'));
      await tester.pumpAndSettle();
      expect(find.text('Toko di Sekitarmu'), findsOneWidget);
      expect(find.text('4 toko'), findsOneWidget);
      final firstStore = find.byType(Card).first;
      expect(
        find.descendant(of: firstStore, matching: find.text('Soto Kesawan')),
        findsOneWidget,
      );
      await tester.tap(find.text('Terdekat'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: firstStore,
          matching: find.text('Mawar Bakery & Cake'),
        ),
        findsOneWidget,
      );
      expect(find.text('Mawar Bakery & Cake'), findsOneWidget);
      expect(find.textContaining('ulasan'), findsWidgets);
      expect(find.text('Jarak'), findsWidgets);
      expect(find.text('produk'), findsWidgets);
      expect(find.byType(TextField), findsNothing);
      expect(find.text('Hemat 60%'), findsOneWidget);
      expect(find.text('250 m'), findsOneWidget);
      await tester.tap(find.text('Toko Terlaris'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: firstStore, matching: find.text('Soto Kesawan')),
        findsOneWidget,
      );
      await tester.tap(find.text('Buka Sekarang'));
      await tester.pumpAndSettle();
      expect(find.text('3 toko'), findsOneWidget);
      expect(find.text('Raihan Bakery & Cake'), findsNothing);
      await tester.tap(find.byTooltip('Kembali'));
      await tester.pumpAndSettle();
      expect(find.text('Toko Terlaris'), findsOneWidget);
    },
  );

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('Stores fit $width at text scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child ?? const SizedBox.shrink(),
            ),
            home: const NearbyStoresPage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Toko Terlaris'), findsNothing);
        final firstFilterY = tester.getTopLeft(find.text('Terdekat')).dy;
        expect(tester.getTopLeft(find.text('Rating')).dy, firstFilterY);
        expect(find.textContaining('ulasan'), findsWidgets);
        expect(find.text('Jarak'), findsWidgets);
        expect(find.text('produk'), findsWidgets);
        await tester.scrollUntilVisible(
          find.text('Hisana Fried Chicken'),
          120,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
