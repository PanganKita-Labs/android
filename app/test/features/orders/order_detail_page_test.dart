import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/order_detail_page.dart';
import 'package:pangankita/features/orders/orders_page.dart';
import 'package:pangankita/features/shopping/payment/payment_method_mark.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets(
    'active example opens its own detail with the matching pickup code',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: const OrdersPage(),
          routes: {
            AppRoutes.support: (context) =>
                const Scaffold(body: Text('Support')),
            AppRoutes.orderDetail: (context) => OrderDetailPage(
              food: (ModalRoute.of(context)!.settings.arguments! as MockOrder)
                  .food,
              order: ModalRoute.of(context)!.settings.arguments! as MockOrder,
            ),
          },
        ),
      );
      await tester.ensureVisible(find.text('Detail Pesanan').first);
      await tester.tap(find.text('Detail Pesanan').first);
      await tester.pumpAndSettle();
      expect(find.byType(OrderDetailPage), findsOneWidget);
      expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsOneWidget);
      expect(find.text('482 631'), findsOneWidget);
      expect(
        find.textContaining('Pesanan selesai setelah toko'),
        findsOneWidget,
      );
      final location = find.text('Lokasi toko');
      final pickup = find.text('Batas pickup');
      expect(tester.getTopLeft(location).dx, tester.getTopLeft(pickup).dx);
      final locationValue = find.text('Mandala by Pass, Medan').last;
      final locationIcon = find.byIcon(Icons.location_on_outlined);
      final blockCenter =
          (tester.getTopLeft(location).dy +
              tester.getBottomLeft(locationValue).dy) /
          2;
      expect(tester.getCenter(locationIcon).dy, closeTo(blockCenter, 3));
      expect(find.text('MWR-028 · Siap diambil'), findsOneWidget);
      await tester.ensureVisible(find.text('Rincian pembayaran'));
      await tester.pumpAndSettle();
      expect(find.byType(PaymentMethodMark), findsOneWidget);
      expect(find.text('QRIS'), findsOneWidget);
      await tester.tap(find.byTooltip('Buka Bantuan Pesanan'));
      await tester.pumpAndSettle();
      expect(find.text('Bantuan Pesanan'), findsWidgets);
      expect(find.text('MWR-028 · Siap diambil'), findsWidgets);
      expect(
        find.textContaining('Tunjukkan kode 482 631 di kasir'),
        findsOneWidget,
      );
      await tester.tap(find.text('Pesanan belum siap'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Periksa status pesanan atau hubungi toko'),
        findsOneWidget,
      );
      await tester.tap(find.text('Hubungi CS'));
      await tester.pumpAndSettle();
      expect(find.text('Support'), findsOneWidget);
      Navigator.pop(tester.element(find.text('Support')));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Tutup Bantuan Pesanan'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(OrdersPage), findsOneWidget);
    },
  );

  testWidgets(
    'repeat purchase shows its own code only during pickup readiness',
    (tester) async {
      final session = DemoSession();
      addTearDown(session.dispose);
      final second = session.checkout(const [
        MockLine(food: DemoFood.buns, quantity: 1, unitPrice: 32000),
      ], expectedId: session.nextOrderId)!;
      await tester.pumpWidget(
        session.wrap(
          MaterialApp(
            theme: PanganKitaTheme.light,
            home: OrderDetailPage(food: second.food, order: second),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('${second.id} · Disiapkan'), findsOneWidget);
      expect(find.text('482 631'), findsNothing);
      expect(find.text('Kode pengambilan'), findsNothing);
      expect(session.ready(second.id), isTrue);
      await tester.pumpAndSettle();
      expect(find.text('${second.id} · Siap diambil'), findsOneWidget);
      final display =
          '${second.code.substring(0, 3)} ${second.code.substring(3)}';
      expect(find.text(display), findsOneWidget);
      expect(find.text('482 631'), findsNothing);
      expect(session.collect(second.code), isTrue);
      await tester.pumpAndSettle();
      expect(find.text(display), findsNothing);
      expect(find.text('${second.id} · Selesai'), findsOneWidget);
      expect(session.collect(second.code), isFalse);
    },
  );

  testWidgets('cancel confirmation releases reserved stock once', (
    tester,
  ) async {
    final session = DemoSession();
    addTearDown(session.dispose);
    final stock = session.available(DemoFood.buns);
    final purchase = session.checkout(const [
      MockLine(food: DemoFood.buns, quantity: 2, unitPrice: 32000),
    ], expectedId: session.nextOrderId)!;
    await tester.pumpWidget(
      session.wrap(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: OrderDetailPage(food: purchase.food, order: purchase),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final cancel = find.widgetWithText(TextButton, 'Batalkan pesanan');
    await tester.scrollUntilVisible(cancel, 200);
    await tester.pumpAndSettle();
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    final back = find.widgetWithText(OutlinedButton, 'Kembali');
    final confirm = find.widgetWithText(FilledButton, 'Batalkan');
    expect(tester.getSize(back), tester.getSize(confirm));
    expect(tester.getCenter(back).dy, tester.getCenter(confirm).dy);
    await tester.tap(find.text('Kembali'));
    await tester.pumpAndSettle();
    expect(session.available(DemoFood.buns), stock - 2);
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Batalkan'));
    await tester.pumpAndSettle();
    expect(session.available(DemoFood.buns), stock);
    expect(session.orderById(purchase.id)?.status, OrderStage.canceled);
    expect(session.cancel(purchase.id), isFalse);
    expect(cancel, findsNothing);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('detail fits $width at scale $scale', (tester) async {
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
            home: OrderDetailPage(food: DemoFood.examples.first),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.drag(find.byType(ListView), const Offset(0, -1000));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Bantuan Pesanan'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
