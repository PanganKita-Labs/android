import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_status_page.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('status stays a preview and reads the current cart', (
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
          AppRoutes.home: (context) => const Scaffold(body: Text('Home')),
        },
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada tagihan'), findsOneWidget);
    expect(find.textContaining('Keranjangmu tidak berubah.'), findsOneWidget);
    expect(find.text('Rp32.000'), findsOneWidget);
    expect(find.text(DemoFood.examples.first.merchant), findsOneWidget);
    expect(find.text('QRIS · Hanya contoh'), findsOneWidget);
    expect(find.text('Simpan QR'), findsNothing);
    expect(find.text('ID Pesanan'), findsNothing);
    expect(find.text('Berhasil'), findsOneWidget);
    expect(find.text('Belum berhasil'), findsOneWidget);
    await tester.tap(find.byTooltip('Tentang pratinjau pembayaran'));
    await tester.pumpAndSettle();
    expect(find.text('Pembayaran belum tersedia'), findsOneWidget);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();
    expect(cart.itemCount, 1);
    expect(cart.subtotal, 32000);
    expect(find.text('Lunas'), findsNothing);
    expect(find.text('Kode pengambilan'), findsNothing);

    cart.setQuantity(cart.lines.single.id, 2);
    await tester.pumpAndSettle();
    expect(find.text('Rp64.000'), findsWidgets);
    expect(cart.itemCount, 2);
    await tester.scrollUntilVisible(find.text('Kembali ke Beranda'), 150);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kembali ke Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    expect(cart.itemCount, 2);
  });

  testWidgets('empty cart has no payment actions', (tester) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: PaymentStatusPage(cart: cart),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Keranjang kosong.'), findsOneWidget);
    expect(find.text('Kembali ke Checkout'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('status fits $width at text scale $scale', (tester) async {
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
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
                padding: const EdgeInsets.only(top: 24, bottom: 24),
              ),
              child: child ?? const SizedBox.shrink(),
            ),
            home: PaymentStatusPage(cart: cart),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.text('Kembali ke Beranda'), 150);
        expect(find.text('Kembali ke Beranda').hitTestable(), findsOneWidget);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
