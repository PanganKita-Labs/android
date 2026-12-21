import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_status_page.dart';
import 'package:pangankita/features/shopping/payment/payment_success_page.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('payment page opens an honest success-layout example', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    expect(cart.add(DemoFood.examples.first), isTrue);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: PaymentStatusPage(cart: cart),
        routes: {
          AppRoutes.paymentSuccessPreview: (context) =>
              PaymentSuccessPage(cart: cart),
          AppRoutes.orders: (context) => const Scaffold(body: Text('Orders')),
        },
      ),
    );
    await tester.ensureVisible(find.text('Berhasil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Berhasil'));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentSuccessPage), findsOneWidget);
    expect(find.text('Contoh pembayaran berhasil'), findsOneWidget);
    expect(find.text('Belum tersedia'), findsNWidgets(4));
    expect(find.text('Lunas'), findsNothing);
    expect(
      tester.getTopLeft(find.textContaining('Batas pickup contoh')).dy,
      lessThan(tester.getTopLeft(find.text('Total contoh')).dy),
    );
    await tester.tap(find.byTooltip('Tampilkan data rekaan'));
    await tester.pumpAndSettle();
    expect(find.text('DEMO-001'), findsOneWidget);
    expect(find.text('Berhasil · Simulasi'), findsOneWidget);
    expect(find.textContaining('Simulasi · Data rekaan'), findsOneWidget);
    expect(cart.itemCount, 1);
    await tester.tap(find.byTooltip('Sembunyikan data rekaan'));
    await tester.pumpAndSettle();
    expect(find.text('Belum tersedia'), findsNWidgets(4));
    expect(find.text('Rp32.000'), findsWidgets);
    expect(cart.itemCount, 1);
    await tester.tap(find.text('Lihat contoh pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Orders'), findsOneWidget);
    expect(cart.itemCount, 1);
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
    expect(
      find.text(
        '${DemoFood.examples[0].merchant}, ${DemoFood.examples[1].merchant}',
      ),
      findsOneWidget,
    );
    for (final line in cart.lines) {
      expect(
        find.textContaining('${line.food.merchant} · ${line.food.pickupTime}'),
        findsOneWidget,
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
    expect(find.text('Contoh pembayaran berhasil'), findsNothing);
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
