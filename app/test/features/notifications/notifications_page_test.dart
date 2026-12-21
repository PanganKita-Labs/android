import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/notifications/notifications_page.dart';
import 'package:pangankita/features/orders/order_detail_page.dart';
import 'package:pangankita/features/orders/orders_page.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  // Exercise real app route registration, not a duplicated test-only route map.
  Future<void> openHome(WidgetTester tester) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();
  }

  Future<void> openNotifications(WidgetTester tester) async {
    await openHome(tester);
    await tester.tap(find.byTooltip('Notifikasi'));
    await tester.pumpAndSettle();
  }

  testWidgets('Home bell opens Notifications and Back restores Home', (
    tester,
  ) async {
    await openHome(tester);
    final home = tester.state<State<HomePage>>(find.byType(HomePage));
    final destinations = tester.widgetList<NavigationDestination>(
      find.byType(NavigationDestination),
    );
    expect(destinations.map((item) => item.label), [
      'Beranda',
      'Pesanan',
      'Chat',
      'Peta',
    ]);
    await tester.tap(find.byTooltip('Notifikasi'));
    await tester.pumpAndSettle();
    expect(find.byType(NotificationsPage), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.state<State<HomePage>>(find.byType(HomePage)), same(home));
  });

  testWidgets('Notifications opens from Home and filters local examples', (
    tester,
  ) async {
    await openNotifications(tester);
    expect(find.text('Kabar terbaru untukmu.'), findsOneWidget);
    expect(find.text('Pesanan siap diambil!'), findsOneWidget);
    expect(find.text('Pesanan sedang disiapkan'), findsOneWidget);
    await tester.tap(find.text('Promo'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan siap diambil!'), findsNothing);
    expect(find.text('Favoritmu lagi diskon!'), findsOneWidget);
    await tester.tap(find.text('Semua'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.circle), findsNWidgets(2));
    await tester.tap(find.text('Tandai dibaca'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.circle), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Notifikasi'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.circle), findsNothing);
  });

  testWidgets('notification cards open relevant preview pages', (tester) async {
    await openNotifications(tester);
    expect(find.byType(AppBottomNavigation), findsNothing);
    await tester.tap(find.text('Pesanan siap diambil!').first);
    await tester.pumpAndSettle();
    expect(find.byType(OrderDetailPage), findsOneWidget);
    expect(
      tester.widget<OrderDetailPage>(find.byType(OrderDetailPage)).order?.id,
      'MWR-028',
    );
    Navigator.of(tester.element(find.byType(OrderDetailPage))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pesanan sedang disiapkan'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<OrderDetailPage>(find.byType(OrderDetailPage)).order?.id,
      'SK-027',
    );
    Navigator.of(tester.element(find.byType(OrderDetailPage))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Promo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favoritmu lagi diskon!'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
    expect(
      tester.widget<ProductDetailPage>(find.byType(ProductDetailPage)).food.id,
      'garlic-bread',
    );
  });

  testWidgets('completed notification points to matching example order', (
    tester,
  ) async {
    await openNotifications(tester);
    await tester.scrollUntilVisible(
      find.text('Pesanan selesai'),
      140,
      scrollable: find
          .descendant(
            of: find.byType(NotificationsPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pesanan selesai'));
    await tester.pumpAndSettle();
    expect(find.byType(OrdersPage), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Raihan Bakery & Cake'),
      140,
      scrollable: find
          .descendant(
            of: find.byType(OrdersPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Raihan Bakery & Cake'), findsOneWidget);
    expect(
      tester.widget<OrdersPage>(find.byType(OrdersPage)).initialTab,
      OrdersTab.completed.index,
    );
  });

  testWidgets('Orders tab defaults to active when opened from navigation', (
    tester,
  ) async {
    await openHome(tester);
    await tester.tap(
      find.descendant(
        of: find.byType(AppBottomNavigation),
        matching: find.text('Pesanan'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(OrdersPage), findsOneWidget);
    expect(find.text('Pesanan aktif'), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('Notifications fit $width at text scale $scale', (
        tester,
      ) async {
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
            home: const NotificationsPage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(
          find.text('Ada yang enak di dekatmu'),
          120,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
