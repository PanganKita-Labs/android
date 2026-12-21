import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_failed_page.dart';
import 'package:pangankita/features/shopping/payment/payment_status_page.dart';
import 'package:pangankita/features/shopping/payment/payment_success_page.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('successful payment snapshots checkout and opens its receipt', (
    tester,
  ) async {
    final session = DemoSession();
    final cart = DemoCart();
    addTearDown(session.dispose);
    addTearDown(cart.dispose);
    expect(cart.add(DemoFood.examples.first), isTrue);
    cart.note = 'Pisahkan';
    final id = session.nextOrderId;
    await tester.pumpWidget(
      session.wrap(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: PaymentStatusPage(cart: cart),
          routes: {
            AppRoutes.paymentSuccessPreview: (context) => PaymentSuccessPage(
              cart: cart,
              order: ModalRoute.of(context)!.settings.arguments! as MockOrder,
            ),
            AppRoutes.orderDetail: (context) => Scaffold(
              body: Text(
                (ModalRoute.of(context)!.settings.arguments! as MockOrder).id,
              ),
            ),
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Pesanan $id'), findsOneWidget);
    await tester.tap(find.text('Periksa status'));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentSuccessPage), findsOneWidget);
    expect(find.text('Pembayaran berhasil'), findsOneWidget);
    expect(find.text('Belum tersedia'), findsNothing);
    expect(find.text('Status pembayaran'), findsNothing);
    expect(find.text('QRIS'), findsOneWidget);
    expect(session.latest?.note, 'Pisahkan');
    expect(session.latest?.total, 32000);
    expect(session.latest?.id, id);
    expect(session.latest?.status, OrderStage.preparing);
    expect(cart.lines, isEmpty);
    expect(cart.note, isEmpty);
    expect(
      tester.getTopLeft(find.textContaining('Batas pickup')).dy,
      lessThan(tester.getTopLeft(find.text('Total')).dy),
    );
    await tester.tap(find.byTooltip('Bukti pembayaran'));
    await tester.pumpAndSettle();
    expect(find.text(id), findsOneWidget);
    expect(find.text('Harga per paket'), findsOneWidget);
    expect(find.text('Rp32.000'), findsNWidgets(3));
    expect(find.text('QRIS'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text(id), findsOneWidget);
    expect(find.text('Rp32.000'), findsWidgets);
    await tester.tap(find.text('Lihat pesanan'));
    await tester.pumpAndSettle();
    expect(find.text(id), findsOneWidget);
    expect(find.byType(PaymentSuccessPage), findsNothing);
    expect(cart.lines, isEmpty);
  });

  testWidgets(
    'decline retains both stores and a retry pays only the selected one',
    (tester) async {
      final session = DemoSession();
      final cart = DemoCart();
      addTearDown(session.dispose);
      addTearDown(cart.dispose);
      final other = DemoFood.examples[1];
      expect(cart.add(other), isTrue);
      cart
        ..note = 'Keep this note'
        ..paymentMethod = MockPaymentMethod.ovo;
      expect(cart.add(DemoFood.buns, quantity: 2), isTrue);
      cart.select(DemoFood.buns.merchant);
      expect(cart.note, isEmpty);
      expect(cart.paymentMethod, MockPaymentMethod.qris);
      cart.note = 'Separate packs';
      final id = session.nextOrderId;
      final stock = session.available(DemoFood.buns);
      final otherStock = session.available(other);
      final count = session.buyerOrders.length;
      await tester.pumpWidget(
        session.wrap(
          MaterialApp(
            theme: PanganKitaTheme.light,
            home: PaymentStatusPage(cart: cart),
            routes: {
              AppRoutes.paymentFailedPreview: (_) =>
                  PaymentFailedPage(cart: cart),
              AppRoutes.paymentSuccessPreview: (context) => PaymentSuccessPage(
                cart: cart,
                order: ModalRoute.of(context)!.settings.arguments! as MockOrder,
              ),
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Pesanan $id'), findsOneWidget);
      expect(find.text(other.merchant), findsNothing);
      await tester.longPress(find.text('Periksa status'));
      await tester.pumpAndSettle();
      expect(find.byType(PaymentFailedPage), findsOneWidget);
      expect(cart.lines, hasLength(2));
      expect(session.available(DemoFood.buns), stock);
      expect(session.buyerOrders, hasLength(count));
      await tester.tap(find.text('Ganti Metode Pembayaran'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Transfer bank'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Gunakan metode ini'));
      await tester.pumpAndSettle();
      expect(cart.paymentMethod, MockPaymentMethod.bank);
      expect(session.available(DemoFood.buns), stock);
      expect(session.buyerOrders, hasLength(count));
      await tester.tap(find.text('Coba Bayar Lagi'));
      await tester.pumpAndSettle();
      expect(find.text('Pesanan $id'), findsOneWidget);
      expect(find.text('Transfer bank'), findsOneWidget);
      await tester.tap(find.text('Periksa status'));
      await tester.pumpAndSettle();
      expect(find.byType(PaymentSuccessPage), findsOneWidget);
      expect(cart.lines.single.food, other);
      expect(cart.note, 'Keep this note');
      expect(cart.paymentMethod, MockPaymentMethod.ovo);
      expect(session.latest?.paymentMethod, 'Transfer bank');
      expect(find.text('Transfer bank'), findsOneWidget);
      expect(session.latest?.note, 'Separate packs');
      expect(session.latest?.total, 64000);
      expect(session.latest?.id, id);
      expect(session.available(DemoFood.buns), stock - 2);
      expect(session.available(other), otherStock);
      expect(session.buyerOrders, hasLength(count + 1));
      expect(find.text(other.merchant), findsNothing);
      await tester.tap(find.byTooltip('Bukti pembayaran'));
      await tester.pumpAndSettle();
      expect(find.text('Transfer bank'), findsOneWidget);
    },
  );

  testWidgets('a stale payment status never places a second order', (
    tester,
  ) async {
    final session = DemoSession();
    final cart = DemoCart();
    addTearDown(session.dispose);
    addTearDown(cart.dispose);
    expect(cart.add(DemoFood.buns), isTrue);
    final stock = session.available(DemoFood.buns);
    final count = session.buyerOrders.length;
    await tester.pumpWidget(
      session.wrap(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: PaymentStatusPage(cart: cart),
          routes: {
            AppRoutes.paymentFailedPreview: (_) =>
                PaymentFailedPage(cart: cart),
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    final id = session.nextOrderId;
    expect(find.text('Pesanan $id'), findsOneWidget);
    expect(
      session.checkout(cart.orderLines, expectedId: session.nextOrderId)?.id,
      id,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Periksa status'));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentFailedPage), findsOneWidget);
    expect(session.available(DemoFood.buns), stock - 1);
    expect(session.buyerOrders, hasLength(count + 1));
    expect(cart.lines.single.food, DemoFood.buns);
  });

  testWidgets('multi-merchant success preview does not misattribute pickup', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    expect(cart.add(DemoFood.examples[0]), isTrue);
    expect(cart.add(DemoFood.examples[1]), isTrue);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: PaymentSuccessPage(cart: cart),
      ),
    );
    for (final line in cart.lines) {
      cart.select(line.food.merchant);
      await tester.pumpAndSettle();
      expect(find.text(line.food.merchant), findsOneWidget);
      expect(
        find.textContaining('Batas pickup: ${line.food.pickupTime}'),
        findsOneWidget,
      );
      expect(
        find.text(
          cart.lines
              .firstWhere((l) => l.food.merchant != line.food.merchant)
              .food
              .merchant,
        ),
        findsNothing,
      );
    }
    expect(cart.itemCount, 2);
  });

  testWidgets('empty cart has no success claim', (tester) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: PaymentSuccessPage(cart: cart),
      ),
    );
    expect(find.textContaining('Keranjang kosong.'), findsOneWidget);
    expect(find.text('Pembayaran berhasil'), findsNothing);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('success preview fits $width with enlarged text', (
      tester,
    ) async {
      final cart = DemoCart();
      addTearDown(cart.dispose);
      expect(cart.add(DemoFood.examples.first), isTrue);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.6)),
            child: child ?? const SizedBox.shrink(),
          ),
          home: PaymentSuccessPage(cart: cart),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.drag(find.byType(ListView), const Offset(0, -800));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
