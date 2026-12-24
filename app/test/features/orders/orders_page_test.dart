import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/orders/history/review_page.dart';
import 'package:pangankita/features/orders/orders_page.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/mock_order.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('new buyer sees a dedicated empty state for each tab', (
    tester,
  ) async {
    final session = DemoSession();
    addTearDown(session.dispose);
    session.account.open('new-buyer@example.com');
    await tester.pumpWidget(
      session.wrap(
        MaterialApp(theme: PanganKitaTheme.light, home: const OrdersPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Belum ada pesanan aktif'), findsOneWidget);
    expect(find.text('Tidak ada pesanan yang cocok.'), findsNothing);
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada pesanan yang selesai.'), findsOneWidget);
    await tester.tap(find.text('Dibatalkan'));
    await tester.pumpAndSettle();
    expect(
      find.text('Pesanan yang dibatalkan akan muncul di sini.'),
      findsOneWidget,
    );
    expect(find.text('Tidak ada pesanan yang cocok.'), findsNothing);
  });

  testWidgets('orders tab supports all three states', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const HomePage(),
        routes: {
          AppRoutes.home: (context) => const HomePage(),
          AppRoutes.orders: (context) => const OrdersPage(),
          AppRoutes.review: (context) {
            final example =
                ModalRoute.of(context)!.settings.arguments! as MockOrder;
            return ReviewPage(
              food: example.food,
              quantity: example.quantity,
              order: example,
            );
          },
        },
      ),
    );
    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan aktif'), findsOneWidget);
    expect(find.text('482 631'), findsWidgets);
    expect(find.text('Siap diambil'), findsWidgets);
    expect(find.byIcon(Icons.chat_bubble_outline), findsWidgets);
    String? copiedCode;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copiedCode =
              (call.arguments as Map<String, dynamic>)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.tap(find.byTooltip('Salin kode pengambilan').first);
    await tester.pump();
    expect(copiedCode, '482 631');
    expect(find.text('MWR-28'), findsNothing);
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('14 Desember 2026'), findsOneWidget);
    expect(find.text('Beri Ulasan'), findsNWidgets(2));
    expect(find.text('Rp57.000'), findsOneWidget);
    expect(find.text('Waktu diambil: 19.48 WIB'), findsWidgets);
    expect(find.text('Sudah diulas'), findsNothing);
    await tester.ensureVisible(find.text('Beri Ulasan').first);
    await tester.tap(find.text('Beri Ulasan').first);
    await tester.pumpAndSettle();
    expect(find.byType(ReviewPage), findsOneWidget);
    expect(find.text('2 × Rp28.500'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 1000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dibatalkan'));
    await tester.pumpAndSettle();
    expect(find.text('14 Desember 2026'), findsOneWidget);
    expect(find.text('Alasan pembatalan: Jadwal berubah'), findsOneWidget);
    expect(find.text('Pembayaran melewati batas waktu.'), findsNothing);
    await tester.pump(const Duration(seconds: 5));
    await tester.ensureVisible(find.text('Cari Menu Lain'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Cari Menu Lain'));
    await tester.pumpAndSettle();
    expect(find.text('Kategori'), findsOneWidget);
  });

  testWidgets('Cari pesanan filters local order examples', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: PanganKitaTheme.light, home: const OrdersPage()),
    );
    await tester.tap(find.byTooltip('Cari pesanan'));
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/prototype/icon-search.png',
      ),
      findsNWidgets(2),
    );
    await tester.enterText(find.byType(TextField), 'Mawar');
    await tester.pumpAndSettle();
    expect(find.text('Mawar Bakery & Cake'), findsOneWidget);
    expect(find.text('Soto Kesawan'), findsNothing);
    await tester.enterText(find.byType(TextField), 'tidak ada');
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada pesanan yang cocok.'), findsOneWidget);
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada pesanan yang cocok.'), findsOneWidget);
    await tester.tap(find.text('Dibatalkan'));
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada pesanan yang cocok.'), findsOneWidget);
  });

  testWidgets('order cards use merchant logos or fallback initials', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: PanganKitaTheme.light, home: const OrdersPage()),
    );
    final avatars = tester.widgetList<CircleAvatar>(find.byType(CircleAvatar));
    expect(
      avatars.any(
        (avatar) =>
            avatar.backgroundImage is AssetImage &&
            (avatar.backgroundImage! as AssetImage).assetName ==
                'assets/prototype/mawar-mark.webp',
      ),
      isTrue,
    );
    await tester.scrollUntilVisible(find.text('Soto Kesawan'), 150);
    final fallbackAvatars = tester.widgetList<CircleAvatar>(
      find.byType(CircleAvatar),
    );
    expect(
      fallbackAvatars.any((avatar) => avatar.backgroundImage == null),
      isTrue,
    );
    expect(find.text('S'), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('orders fit $width at text scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
                padding: const EdgeInsets.only(top: 24, bottom: 24),
              ),
              child: child ?? const SizedBox.shrink(),
            ),
            home: const OrdersPage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.text('Detail Pesanan').last, 120);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.drag(find.byType(ListView), const Offset(0, 1000));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Selesai'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.text('Beri Ulasan').last, 120);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.drag(find.byType(ListView), const Offset(0, 1000));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Dibatalkan'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.text('Cari Menu Lain'), 120);
        expect(
          find.text('Pesanan yang dibatalkan akan muncul di sini.'),
          findsNothing,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
