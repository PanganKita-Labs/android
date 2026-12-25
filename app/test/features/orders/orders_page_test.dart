import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/orders/history/review_page.dart';
import 'package:pangankita/features/orders/order_pickup_ticket.dart';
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
    expect(
      find.descendant(
        of: find.widgetWithText(OutlinedButton, 'Chat Toko').first,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is CustomPaint &&
              widget.size == const Size.square(19) &&
              widget.painter != null,
        ),
      ),
      findsOneWidget,
    );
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
    await tester.pumpAndSettle();
    expect(copiedCode, '482 631');
    expect(find.text('Kode pengambilan disalin.'), findsOneWidget);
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

  testWidgets('only ready orders expose a ticket and copy failures are safe', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final session = DemoSession();
    addTearDown(session.dispose);
    await tester.pumpWidget(
      session.wrap(
        MaterialApp(theme: PanganKitaTheme.light, home: const OrdersPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Disiapkan'), findsOneWidget);
    expect(find.text('Siap diambil'), findsOneWidget);
    expect(find.byType(OrderPickupTicket), findsOneWidget);
    expect(find.text('480 027'), findsNothing);
    final copy = find.byTooltip('Salin kode pengambilan');
    expect(copy, findsOneWidget);
    expect(tester.getSize(copy).shortestSide, greaterThanOrEqualTo(48));
    final messenger = tester.binding.defaultBinaryMessenger;
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        throw PlatformException(code: 'denied', message: 'private details');
      }
      return null;
    });
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(find.text('Gagal menyalin. Coba lagi.'), findsOneWidget);
    expect(find.text('Kode pengambilan disalin.'), findsNothing);
    expect(find.textContaining('private details'), findsNothing);
    expect(session.collect('482631'), isTrue);
    await tester.pumpAndSettle();
    expect(find.byType(OrderPickupTicket), findsNothing);
    expect(copy, findsNothing);
    expect(find.text('482 631'), findsNothing);
  });

  testWidgets('pickup ticket has four cutouts and dashed perforations', (
    tester,
  ) async {
    const key = ValueKey('ticket');
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const Scaffold(
          body: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: 320,
                child: OrderPickupTicket(code: '482 631'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final ticket = tester.renderObject<RenderRepaintBoundary>(find.byKey(key));
    final copy = find.byTooltip('Salin kode pengambilan');
    final stub =
        tester.getRect(copy).left - tester.getRect(find.byKey(key)).left;
    await tester.runAsync(() async {
      final image = await ticket.toImage(pixelRatio: 2);
      try {
        final pixels = (await image.toByteData())!;
        final width = image.width;
        final height = image.height;
        final split = (stub * 2).round();
        int alpha(int x, int y) => pixels.getUint8((y * width + x) * 4 + 3);
        expect(alpha(3, height ~/ 2), 0);
        expect(alpha(width - 4, height ~/ 2), 0);
        expect(alpha(split, 3), 0);
        expect(alpha(split, height - 4), 0);
        expect(alpha(16, height ~/ 2), 255);

        // Each line alternates between the mint fill and a darker green dash.
        int red(int x, int y) => pixels.getUint8((y * width + x) * 4);
        final fill = red(split - 16, 16);
        for (final line in [
          [for (var y = 18; y < height - 18; y++) red(split, y)],
          [for (var x = 32; x < split - 32; x++) red(x, 1)],
        ]) {
          expect(line, contains(fill));
          expect(line, contains(lessThan(fill - 10)));
        }
      } finally {
        image.dispose();
      }
    });
    expect(tester.takeException(), isNull);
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
        final name = find.text('Mawar Bakery & Cake').first;
        expect(
          tester.renderObject<RenderParagraph>(name).didExceedMaxLines,
          isFalse,
        );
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
