import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_order_example.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/pickup/merchant_pickup_verification_page.dart';
import 'package:pangankita/features/messaging/support_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

const _confirmLabel = 'Konfirmasi penyerahan';
const _usedTitle = 'Kode sudah digunakan';
const _collected = 'Sudah diambil';
const _usedProduct = '2 paket · Mawar Coconut Buns (Isi 5 pcs)';

void main() {
  testWidgets(
    'merchant queue opens verification without touching real orders',
    (tester) async {
      final semantics = tester.ensureSemantics();
      try {
        await tester.pumpWidget(const PanganKitaApp());
        await tester.pump(const Duration(seconds: 2));
        await tester.pumpAndSettle();
        tester
            .state<NavigatorState>(find.byType(Navigator))
            .pushNamed<void>(AppRoutes.home)
            .ignore();
        await tester.pumpAndSettle();
        await openMerchantDashboard(tester);
        await tester.tap(find.text('Pesanan').last);
        await tester.pumpAndSettle();
        await _tap(tester, 'Siap Diambil');
        await _tap(tester, 'Cek kode');
        expect(find.byType(MerchantPickupVerificationPage), findsOneWidget);
        final page = tester.element(
          find.byType(MerchantPickupVerificationPage),
        );
        expect(
          ModalRoute.of(page)?.settings.name,
          AppRoutes.merchantPickupVerificationPreview,
        );

        await _check(tester, '482631');
        await _confirm(tester);
        expect(find.text('Pengambilan berhasil'), findsOneWidget);
        await _tap(tester, 'Lihat rincian');
        expect(find.text('Rincian pesanan'), findsOneWidget);
        await _tap(tester, 'Tutup');
        await _tap(tester, 'Kembali ke antrean');
        expect(find.text('Pesanan toko'), findsOneWidget);
        expect(
          find.text('Belum ada pesanan siap diambil saat ini.'),
          findsOneWidget,
        );
        await _tap(tester, 'Disiapkan');
        for (final example in MerchantOrderExample.values) {
          final card = find.byKey(ValueKey(example.reference));
          await _show(tester, card);
          expect(card, findsOneWidget);
        }
        final orders = find.byType(MerchantOrdersPage);
        expect(orders, findsOneWidget);
        final copy = AppLocalizations.of(tester.element(orders))!;
        expect(
          find.bySemanticsLabel(
            copy.merchantOrdersTabCount(copy.merchantOrdersPreparingTab, 2),
          ),
          findsOneWidget,
        );
        final scrollable = find
            .descendant(of: orders, matching: find.byType(Scrollable))
            .first;
        tester.state<ScrollableState>(scrollable).position.jumpTo(0);
        await tester.pumpAndSettle();
        await _tap(tester, 'Scan QR');
        await _check(tester, '482631');
        expect(find.text(_usedTitle), findsOneWidget);
      } finally {
        semantics.dispose();
      }
    },
  );

  testWidgets(
    'a queue card accepts only its own code, general scan accepts either',
    (tester) async {
      final store = DemoSession();
      addTearDown(store.dispose);
      final food = DemoFood.examples.first;
      final line = MockLine(
        food: food,
        quantity: 1,
        unitPrice: food.priceRupiah,
      );
      final orders = [
        for (final method in [MockPaymentMethod.ovo, MockPaymentMethod.bank])
          store.checkout(
            [line],
            expectedId: store.nextOrderId,
            paymentMethod: method.label,
          )!,
      ];
      for (final order in orders) {
        expect(store.ready(order.id), isTrue);
      }
      final navigator = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        store.wrap(
          MaterialApp(
            navigatorKey: navigator,
            locale: const Locale('id'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const Scaffold(),
            routes: {
              AppRoutes.merchantPickupVerificationPreview: (_) =>
                  const MerchantPickupVerificationPage(),
            },
          ),
        ),
      );
      Future<void> open([String? id]) async {
        navigator.currentState!
            .pushNamed<void>(
              AppRoutes.merchantPickupVerificationPreview,
              arguments: id,
            )
            .ignore();
        await tester.pumpAndSettle();
      }

      await open(orders.first.id);
      await _check(tester, orders.last.code);
      expect(find.text('Kode pengambilan tidak ditemukan.'), findsOneWidget);
      expect(find.text(_confirmLabel), findsNothing);
      await _check(tester, orders.first.code);
      expect(
        find.text('Kode cocok · Pesanan ${orders.first.id}'),
        findsOneWidget,
      );
      expect(find.text('Pembayaran · OVO'), findsOneWidget);
      navigator.currentState!.pop();
      await tester.pumpAndSettle();
      await open();
      await _check(tester, orders.last.code);
      expect(
        find.text('Kode cocok · Pesanan ${orders.last.id}'),
        findsOneWidget,
      );
      expect(find.text('Pembayaran · Transfer bank'), findsOneWidget);
      for (final order in orders) {
        expect(store.orderById(order.id)?.status, OrderStage.ready);
      }
    },
  );

  testWidgets('only the exact sample code matches and errors reset on input', (
    tester,
  ) async {
    await _pumpPreview(tester);
    await _check(tester, '12');
    expect(find.text('Masukkan 6 digit kode pengambilan.'), findsOneWidget);
    expect(find.text('Periksa lagi'), findsOneWidget);
    await _check(tester, '0000007');
    expect(find.text('Masukkan 6 digit kode pengambilan.'), findsOneWidget);
    await _check(tester, '483291');
    expect(find.text('Kode pengambilan tidak ditemukan.'), findsOneWidget);
    expect(find.text('Periksa kembali keenam digit kode.'), findsOneWidget);
    expect(find.text('Vincent'), findsNothing);
    await _check(tester, '482631');
    expect(find.text('Kode cocok · Pesanan MWR-028'), findsOneWidget);
    await _tap(tester, 'Ubah');
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      isEmpty,
    );
  });

  testWidgets('mixed pasted code is not repaired into the valid sample', (
    tester,
  ) async {
    await _pumpPreview(tester);
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.getData') return {'text': '000X000'};
        return null;
      });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );

    final field = find.byType(TextField);
    await _show(tester, field);
    await tester.tap(field);
    await tester.pumpAndSettle();
    final editable = tester.state<EditableTextState>(find.byType(EditableText));
    await editable.pasteText(SelectionChangedCause.toolbar);
    await tester.pumpAndSettle();
    expect(editable.widget.controller.text, '000X000');
    await _tap(tester, 'Periksa kode');
    expect(find.text('Masukkan 6 digit kode pengambilan.'), findsOneWidget);
    expect(find.text('Verifikasi Pengambilan'), findsNothing);
    await _check(tester, '482631');
    expect(find.text('Verifikasi Pengambilan'), findsOneWidget);
  });

  testWidgets('both handoff actions are visible at 390 × 844', (tester) async {
    _setViewport(tester, const Size(390, 844), 1);
    await _openAppPreview(tester);
    await _check(tester, '482631');
    expect(
      tester.widget<Image>(find.byType(Image)).image,
      AssetImage(DemoFood.buns.image),
    );
    for (final label in [_confirmLabel, 'Periksa kode lain']) {
      final target = find.text(label);
      expect(target, findsOneWidget);
      expect(tester.getBottomLeft(target).dy, lessThan(844));
    }
  });

  testWidgets('payment details stack at 320 with 1.6x text', (tester) async {
    _setViewport(tester, const Size(320, 740), 1.6);
    await _openAppPreview(tester);
    await _check(tester, '482631');
    final label = find.text('Pembayaran QRIS');
    await _show(tester, label);
    final value = find.text('Rp64.000');
    final status = find.text('Belum dibayar');
    expect(
      tester.getTopLeft(value).dy,
      greaterThan(tester.getTopLeft(label).dy),
    );
    expect(tester.getTopLeft(value).dx, tester.getTopLeft(label).dx);
    expect(
      tester.getTopLeft(status).dy,
      greaterThan(tester.getTopLeft(value).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('handoff needs both checks and consumed code cannot be reused', (
    tester,
  ) async {
    await _pumpPreview(tester);
    await _check(tester, '482631');
    final confirm = find.widgetWithText(FilledButton, _confirmLabel);
    await _show(tester, confirm);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    await _tap(tester, 'Jumlah dan makanan sudah sesuai.');
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    await _tap(tester, 'Pembayaran sudah diterima.');
    expect(find.text('Diterima'), findsOneWidget);
    expect(find.text('Belum dibayar'), findsNothing);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNotNull);
    await _tap(tester, 'Jumlah dan makanan sudah sesuai.');
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    await _tap(tester, 'Jumlah dan makanan sudah sesuai.');
    await _tap(tester, _confirmLabel);
    await _tap(tester, 'Lihat rincian');
    await _tap(tester, 'Periksa kode lain');
    await _check(tester, '482631');
    expect(find.text(_usedTitle), findsOneWidget);
    expect(find.text('Pesanan ini sudah diambil.'), findsOneWidget);
    expect(find.text(_collected), findsOneWidget);
    expect(find.text(_confirmLabel), findsNothing);
    expect(find.text('Pengambilan berhasil'), findsNothing);
    final code = tester.widget<TextField>(find.byType(TextField));
    expect(code.controller?.text, '482631');
    expect(code.readOnly, isTrue);
    expect(
      code.decoration?.enabledBorder?.borderSide.color,
      PanganKitaColors.danger,
    );
    expect(
      tester.widget<Image>(find.byType(Image)).image,
      AssetImage(DemoFood.buns.image),
    );
    await _tap(tester, _usedProduct);
    expect(find.text('Rincian pesanan'), findsOneWidget);
    expect(find.text('Dicatat oleh kasir'), findsOneWidget);
    expect(find.text('MWR-028'), findsOneWidget);
    expect(find.text('14 Des · 19.48 WIB'), findsOneWidget);
    expect(
      find.text('Kode ini tidak dapat digunakan kembali.'),
      findsOneWidget,
    );
    expect(find.text(_confirmLabel), findsNothing);
    await _tap(tester, 'Tutup');
    expect(find.text(_usedTitle), findsOneWidget);
  });

  testWidgets('clear and camera fallback cannot reactivate the used code', (
    tester,
  ) async {
    _setViewport(tester, const Size(390, 844), 1);
    await _openAppPreview(tester);
    await _recheckAfterHandoff(tester);
    expect(find.text('Cek Kode'), findsOneWidget);
    expect(find.text('Mode Toko'), findsOneWidget);
    expect(find.text(_collected).hitTestable(), findsOneWidget);
    for (final action in ['Bersihkan', 'Pindai QR']) {
      expect(find.text(_usedTitle), findsOneWidget);
      expect(find.text(_confirmLabel), findsNothing);
      await _tap(tester, action);
      expect(find.text(_usedTitle), findsNothing);
      final input = tester.widget<TextField>(find.byType(TextField));
      expect(input.controller?.text, isEmpty);
      expect(input.readOnly, isFalse);
      expect(
        find.text('Tidak ada kode yang siap dipindai'),
        action == 'Pindai QR' ? findsOneWidget : findsNothing,
      );
      await _check(tester, '482631');
    }
    expect(find.text(_usedTitle), findsOneWidget);
    expect(find.text(_confirmLabel), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('large text keeps used-code actions and receipt accessible', (
    tester,
  ) async {
    _setViewport(tester, const Size(320, 740), 1.6);
    await _openAppPreview(tester);
    await _recheckAfterHandoff(tester);
    for (final label in ['Bersihkan', 'Pindai QR', _usedTitle, _collected]) {
      final target = find.text(label);
      await _show(tester, target);
      expect(target.hitTestable(), findsOneWidget);
      expect(
        tester.renderObject<RenderParagraph>(target).didExceedMaxLines,
        isFalse,
      );
    }
    await _tap(tester, _usedProduct);
    await _tap(tester, 'Periksa kode lain');
    await _check(tester, '482631');
    expect(find.text(_usedTitle), findsOneWidget);
    expect(find.text(_confirmLabel), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('local QR fills the six digits and still allows manual entry', (
    tester,
  ) async {
    await _pumpPreview(tester);
    await _tap(tester, 'Pindai kode');
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      '482631',
    );
    expect(find.text('Buka pengaturan'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
    await _check(tester, '482631');
    expect(find.text('Verifikasi Pengambilan'), findsOneWidget);
  });

  testWidgets('uncertain status cannot confirm or contact external support', (
    tester,
  ) async {
    await _pumpPreview(tester);
    await _check(tester, '000001');
    expect(find.text('Status belum terpastikan'), findsOneWidget);
    expect(find.text('MWR-028'), findsOneWidget);
    expect(find.text('Rp64.000'), findsOneWidget);
    expect(find.text(_confirmLabel), findsNothing);
    await _tap(tester, 'Bantuan toko');
    expect(find.byType(SupportPage), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await _tap(tester, 'Periksa status');
    expect(find.text('Kode cocok · Pesanan MWR-028'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('fits $width with 1.6x text and keyboard insets', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 760);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpPreview(tester, scale: 1.6);
      final field = find.byType(TextField);
      await _show(tester, field);
      expect(tester.getSize(field).height, greaterThanOrEqualTo(48));
      await tester.tap(field);
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pumpAndSettle();
      await _show(tester, field);
      const code = '482631';
      await tester.enterText(field, code);
      await tester.pumpAndSettle();
      for (var i = 0; i < code.length; i++) {
        final box = find.byKey(ValueKey('pickup-digit-$i'));
        final digit = find.descendant(of: box, matching: find.text(code[i]));
        expect(tester.getCenter(digit), tester.getCenter(box));
        expect(tester.getRect(box).contains(tester.getCenter(digit)), isTrue);
      }
      expect(
        tester.getBottomRight(find.text('Periksa kode')).dy,
        lessThan(460),
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      await _show(tester, find.text(_confirmLabel));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, error) in [
    (const Locale('en'), 'Verify pickup', 'Enter the 6-digit pickup code.'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '验证取餐',
      '请输入 6 位取餐码。',
    ),
  ]) {
    testWidgets('pickup form and errors are localized in $locale', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 760);
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(PanganKitaApp(initialLocale: locale));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      final nav = tester.state<NavigatorState>(find.byType(Navigator));
      nav.pushNamed<void>(AppRoutes.home).ignore();
      await tester.pumpAndSettle();
      final copy = AppLocalizations.of(tester.element(find.byType(Navigator)))!;
      await openMerchantDashboard(tester);
      await _tap(tester, copy.navOrders);
      await _tap(tester, copy.uiMerchantScanQr);
      expect(find.byType(MerchantPickupVerificationPage), findsOneWidget);
      expect(find.text(title), findsOneWidget);
      final check = find.byType(FilledButton);
      await _show(tester, check);
      await tester.tap(check);
      await tester.pumpAndSettle();
      expect(find.text(error), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  final captureDir = Platform.environment['PK_PICKUP_CAPTURE_DIR'];
  if (captureDir != null) {
    testWidgets('capture real merchant route at normal size', (tester) async {
      _setViewport(tester, const Size(390, 844), 1);
      await _openAppPreview(tester);
      await _tap(tester, 'Pindai kode');
      await _capture(tester, captureDir, 'camera');
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await _tap(tester, 'Scan QR');
      await _check(tester, '483291');
      await _capture(tester, captureDir, 'mismatch');
      await _check(tester, '482631');
      await _tap(tester, 'Jumlah dan makanan sudah sesuai.');
      await _tap(tester, 'Pembayaran sudah diterima.');
      await _capture(tester, captureDir, '');
      await _tap(tester, _confirmLabel);
      await _capture(tester, captureDir, 'completion');
      await _tap(tester, 'Lihat rincian');
      await _tap(tester, 'Periksa kode lain');
      await _check(tester, '482631');
      await _capture(tester, captureDir, 'used');
      await _tap(tester, 'Bersihkan');
      await _check(tester, '000001');
      await _capture(tester, captureDir, 'uncertain');
    });

    testWidgets('capture matched payment layout at large text', (tester) async {
      _setViewport(tester, const Size(320, 740), 1.6);
      await _openAppPreview(tester);
      await _check(tester, '482631');
      await _show(tester, find.text('Belum dibayar'));
      await _capture(tester, captureDir, 'large-text');
      await _confirm(tester);
      await _tap(tester, 'Lihat rincian');
      await _tap(tester, 'Periksa kode lain');
      await _check(tester, '482631');
      await _show(tester, find.text(_collected));
      await _capture(tester, captureDir, 'used-large-text');
    });
  }
}

const ValueKey<String> _captureBoundary = ValueKey('merchant-pickup-capture');

void _setViewport(WidgetTester tester, Size size, double scale) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

Future<void> _openAppPreview(WidgetTester tester) async {
  await tester.runAsync(_loadPreviewFonts);
  await tester.pumpWidget(
    const RepaintBoundary(key: _captureBoundary, child: PanganKitaApp()),
  );
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await openMerchantDashboard(tester);
  await _tap(tester, 'Pesanan');
  await _tap(tester, 'Scan QR');
}

Future<void> _loadPreviewFonts() async {
  final materialIcons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await materialIcons.load();
  for (final (family, weights) in [
    ('Geist', ['SemiBold', 'Bold']),
    ('Satoshi', ['Regular', 'Medium', 'Bold']),
  ]) {
    final loader = FontLoader(family);
    for (final weight in weights) {
      loader.addFont(rootBundle.load('assets/fonts/$family-$weight.ttf'));
    }
    await loader.load();
  }
}

Future<void> _capture(WidgetTester tester, String dir, String state) async {
  for (final image in tester.widgetList<Image>(find.byType(Image))) {
    await tester.runAsync(
      () => precacheImage(image.image, tester.element(find.byWidget(image))),
    );
  }
  await tester.pumpAndSettle();
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(_captureBoundary),
  );
  final suffix = state.isEmpty ? '' : '-$state';
  await tester.runAsync(() async {
    final render = await boundary.toImage();
    final bytes = await render.toByteData(format: ui.ImageByteFormat.png);
    render.dispose();
    await File('$dir/merchant-pickup-verification$suffix.png')
        .writeAsBytes(bytes!.buffer.asUint8List());
  });
}

Future<void> _pumpPreview(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
}) => tester.pumpWidget(
  MaterialApp(
    theme: PanganKitaTheme.light,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: child ?? const SizedBox.shrink(),
    ),
    routes: {AppRoutes.support: (_) => const SupportPage()},
    home: const MerchantPickupVerificationPage(),
  ),
);

Future<void> _confirm(WidgetTester tester) async {
  await _tap(tester, 'Jumlah dan makanan sudah sesuai.');
  await _tap(tester, 'Pembayaran sudah diterima.');
  await _tap(tester, _confirmLabel);
}

Future<void> _recheckAfterHandoff(WidgetTester tester) async {
  await _check(tester, '482631');
  await _confirm(tester);
  await _tap(tester, 'Lihat rincian');
  await _tap(tester, 'Periksa kode lain');
  await _check(tester, '482631');
}

Future<void> _check(WidgetTester tester, String input) async {
  final field = find.byType(TextField);
  final button = find.byType(FilledButton);
  await _show(tester, field);
  await tester.enterText(field, input);
  await _show(tester, button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String text) async {
  final target = find.text(text);
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  final scrollable = find.byType(Scrollable).first;
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(target, 180, scrollable: scrollable);
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}
