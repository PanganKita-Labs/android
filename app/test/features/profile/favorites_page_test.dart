import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchants/store_detail_page.dart';
import 'package:pangankita/features/profile/favorites_page.dart';
import 'package:pangankita/features/profile/profile_page.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('Profile opens favorites and removals survive reopening', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.profile)
        .ignore();
    await tester.pumpAndSettle();
    expect(find.byType(ProfilePage), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Favorit Saya'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Favorit Saya'));
    await tester.pumpAndSettle();
    expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsOneWidget);
    expect(find.text('Hemat 51%'), findsWidgets);
    expect(find.text('Flash Sale'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('Rp65.000')).style?.decoration,
      TextDecoration.lineThrough,
    );
    await tester.tap(
      find.byTooltip('Hapus Mawar Coconut Buns (Isi 5 pcs) dari favorit'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsNothing);
    await tester.tap(find.byTooltip('Kembali ke Profil Saya'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favorit Saya'));
    await tester.pumpAndSettle();
    expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsNothing);
    expect(find.text('Best Cheesy Garlic Bread'), findsOneWidget);
    expect(find.text('Flash Sale'), findsNothing);
  });

  testWidgets('Makanan and Toko tabs show local examples', (tester) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.pushNamed<void>(AppRoutes.favorites).ignore();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Toko'));
    await tester.pumpAndSettle();
    expect(find.text('Toko favorit'), findsOneWidget);
    await tester.tap(find.text('Mawar Bakery & Cake'));
    await tester.pumpAndSettle();
    final store = find.byType(StoreDetailPage);
    expect(tester.widget<StoreDetailPage>(store).food.id, 'buns');
    expect(
      ModalRoute.settingsOf(tester.element(store))?.name,
      AppRoutes.store('buns'),
    );
    nav.pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus Mawar Bakery & Cake dari favorit'));
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada toko favorit.'), findsOneWidget);
    await tester.tap(find.text('Makanan'));
    await tester.pumpAndSettle();
    expect(find.text('Roti Abon Ayam'), findsOneWidget);
  });

  testWidgets('food card opens its existing detail route', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const FavoritesPage(),
        routes: {
          for (final id in ['garlic-bread', 'roti'])
            AppRoutes.product(id): (_) => Scaffold(body: Text(id)),
          AppRoutes.product('buns'): (_) =>
              const Scaffold(body: Text('Detail produk contoh')),
        },
      ),
    );
    await tester.tap(find.text('Mawar Coconut Buns (Isi 5 pcs)'));
    await tester.pumpAndSettle();
    expect(find.text('Detail produk contoh'), findsOneWidget);
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    for (final (title, id) in [
      ('Best Cheesy Garlic Bread', 'garlic-bread'),
      ('Roti Abon Ayam', 'roti'),
    ]) {
      nav.pop();
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(title));
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.text(id), findsOneWidget);
    }
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('favorites fits $width at scale $scale', (tester) async {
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
            home: const FavoritesPage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
