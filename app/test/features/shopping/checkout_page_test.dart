import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/checkout/checkout_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_status_page.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets(
    'demo payment requires acknowledgement and leaves cart unchanged',
    (tester) async {
      final cart = DemoCart();
      addTearDown(cart.dispose);
      expect(
        cart.add(
          DemoFood.examples.first,
          quantity: 2,
          addons: {DemoAddon.cheese},
        ),
        isTrue,
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: CheckoutPage(cart: cart),
          routes: {
            AppRoutes.paymentStatus: (context) => PaymentStatusPage(cart: cart),
          },
        ),
      );
      await tester.pumpAndSettle();
      final payment = find.widgetWithText(FilledButton, 'Bayar Sekarang');
      expect(tester.widget<FilledButton>(payment).onPressed, isNull);
      expect(find.text('Rp84.000'), findsWidgets);
      await tester.scrollUntilVisible(find.byType(Checkbox), 150);
      await tester.ensureVisible(find.byType(Checkbox));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('ketentuan pengambilan.'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ketentuan pengambilan.'));
      await tester.pumpAndSettle();
      expect(find.text('Ketentuan pengambilan'), findsOneWidget);
      expect(
        find.textContaining('tunjukkan kode pengambilan di kasir.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Tutup'));
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(payment).onPressed, isNull);
      await tester.ensureVisible(find.byType(Checkbox));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(payment).onPressed, isNotNull);
      await tester.tap(payment);
      await tester.pumpAndSettle();
      expect(find.byType(PaymentStatusPage), findsOneWidget);
      expect(find.text('Memeriksa pembayaran'), findsOneWidget);
      expect(cart.itemCount, 2);
      expect(cart.subtotal, 84000);
      expect(cart.lines.single.addons, [DemoAddon.cheese]);
    },
  );

  testWidgets(
    'checkout reflects current cart totals and handles an empty cart',
    (tester) async {
      final cart = DemoCart();
      addTearDown(cart.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: CheckoutPage(cart: cart),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Keranjang kosong.'), findsOneWidget);
      expect(find.text('Bayar Sekarang'), findsNothing);
      expect(cart.add(DemoFood.examples.first), isTrue);
      await tester.pumpAndSettle();
      expect(find.text('Rp32.000'), findsWidgets);
      cart.setQuantity(cart.lines.first.id, 3);
      await tester.pumpAndSettle();
      expect(find.text('Rp96.000'), findsWidgets);
      cart.clear();
      await tester.pumpAndSettle();
      expect(find.textContaining('Keranjang kosong.'), findsOneWidget);
      expect(find.text('Bayar Sekarang'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Ubah confirms only the selected payment method', (tester) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    cart.add(DemoFood.examples.first);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: CheckoutPage(cart: cart),
      ),
    );
    await tester.scrollUntilVisible(find.text('Ubah'), 150);
    await tester.tap(find.text('Ubah'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih metode pembayaran'), findsOneWidget);
    expect(find.text('Pembayaran QR'), findsOneWidget);
    expect(find.text('Pilih metode untuk pesanan ini.'), findsOneWidget);
    expect(find.byType(RadioListTile<MockPaymentMethod>), findsNWidgets(4));
    await tester.tap(find.text('DANA').first);
    await tester.pumpAndSettle();
    expect(cart.paymentMethod, MockPaymentMethod.qris);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(cart.paymentMethod, MockPaymentMethod.qris);
    await tester.tap(find.text('Ubah'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OVO').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gunakan metode ini'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih metode pembayaran'), findsNothing);
    expect(find.text('OVO'), findsOneWidget);
    expect(cart.paymentMethod, MockPaymentMethod.ovo);
    expect(cart.selectedTotal, 32000);
    expect(cart.itemCount, 1);
  });

  testWidgets('changing stores discards an open payment choice', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    expect(cart.add(DemoFood.buns), isTrue);
    expect(cart.add(DemoFood.roti), isTrue);
    cart.select(DemoFood.buns.merchant);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: CheckoutPage(cart: cart),
      ),
    );
    await tester.scrollUntilVisible(find.text('Ubah'), 150);
    await tester.tap(find.text('Ubah'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OVO').first);
    await tester.pumpAndSettle();
    cart.select(DemoFood.roti.merchant);
    await tester.tap(find.text('Gunakan metode ini'));
    await tester.pumpAndSettle();
    expect(cart.merchant, DemoFood.roti.merchant);
    expect(cart.paymentMethod, MockPaymentMethod.qris);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('checkout fits $width with text scale $scale', (
        tester,
      ) async {
        final cart = DemoCart();
        addTearDown(cart.dispose);
        expect(
          cart.add(DemoFood.examples.first, addons: DemoAddon.values.toSet()),
          isTrue,
        );
        expect(cart.add(DemoFood.examples[1]), isTrue);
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
            home: CheckoutPage(cart: cart),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.text('Rincian pesanan'), 150);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final title = find.text('Mawar Coconut Buns');
        final pack = find.text('(Isi 5 pcs)');
        expect(pack, findsOneWidget);
        expect(find.text('Hemat 51%'), findsOneWidget);
        expect(find.text('Flash Sale'), findsOneWidget);
        if (scale == 1 && width >= 360) {
          expect(tester.getTopLeft(title).dy, tester.getTopLeft(pack).dy);
        }
        await tester.scrollUntilVisible(find.text('Ubah'), 150);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Ubah'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Transfer bank'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Transfer bank'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Gunakan metode ini'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Gunakan metode ini'));
        await tester.pumpAndSettle();
        expect(find.text('Transfer bank'), findsOneWidget);
        expect(cart.paymentMethod, MockPaymentMethod.bank);
        await tester.scrollUntilVisible(find.byType(Checkbox), 150);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
