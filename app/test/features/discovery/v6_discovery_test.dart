import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/discovery/search_page.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

Future<NavigatorState> _go(WidgetTester tester, String route) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  final nav = tester.state<NavigatorState>(find.byType(Navigator));
  nav.pushNamed<void>(route).ignore();
  await tester.pumpAndSettle();
  return nav;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  testWidgets('search gets keyboard first, persists query and restores Home', (
    tester,
  ) async {
    final nav = await _go(tester, AppRoutes.home);
    await tester.tap(find.text('Roti & Pastry'));
    await tester.pumpAndSettle();
    final homeField = find.byType(TextField);
    expect(tester.widget<TextField>(homeField).readOnly, isTrue);
    await tester.tap(homeField);
    await tester.pumpAndSettle();
    expect(find.byType(SearchPage), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
    await tester.enterText(find.byType(TextField), 'Roti');
    await tester.pumpAndSettle();
    expect(find.text('3 penawaran'), findsOneWidget);
    expect(find.text('Hasil untuk “Roti”'), findsOneWidget);
    expect(find.text('Flash Sale'), findsOneWidget);
    final badge = tester.widget<Text>(find.text('Hemat 60%'));
    expect(badge.style?.color, Colors.white);
    expect(
      tester.widget<Text>(find.text('Rp80.000')).style?.decoration,
      TextDecoration.lineThrough,
    );
    await tester.tap(find.text('Best Cheesy Garlic Bread'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
    nav.pop();
    await tester.pumpAndSettle();
    expect(find.text('3 penawaran'), findsOneWidget);
    nav.pop();
    await tester.pumpAndSettle();
    expect(find.byType(SearchPage), findsNothing);
    expect(
      tester
          .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Roti & Pastry'))
          .selected,
      isTrue,
    );
  });

  for (final route in [AppRoutes.support, AppRoutes.merchantChat]) {
    testWidgets(
      'composer and sent message stay visible with keyboard on $route',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(320, 600);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetViewInsets);
        final nav = await _go(tester, AppRoutes.home);
        nav
            .pushNamed<void>(
              route,
              arguments: (food: DemoFood.buns, message: 'Halo'),
            )
            .ignore();
        await tester.pumpAndSettle();
        await tester.tap(find.byType(TextField));
        tester.view.viewInsets = const FakeViewPadding(bottom: 310);
        await tester.enterText(find.byType(TextField), 'Pesanan saya');
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final send = find.byTooltip('Kirim pesan');
        expect(tester.getBottomRight(send).dy, lessThanOrEqualTo(290));
        await tester.tap(send);
        await tester.pumpAndSettle();
        expect(
          tester.widget<TextField>(find.byType(TextField)).controller!.text,
          isEmpty,
        );
        expect(find.text('Pesanan saya'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final failure in [false, true]) {
    testWidgets('Salin confirms only successful writes (failure=$failure)', (
      tester,
    ) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      String? copied;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          if (failure) throw PlatformException(code: 'unavailable');
          copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      await _go(tester, AppRoutes.product('buns'));
      await tester.tap(find.byTooltip('Bagikan produk'));
      await tester.pumpAndSettle();
      final copy = find.widgetWithText(ListTile, 'Salin informasi produk');
      await tester.scrollUntilVisible(
        copy,
        120,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.widget<ListTile>(copy).trailing, isNull);
      await tester.ensureVisible(copy);
      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(
        find.text('Informasi produk disalin.'),
        failure ? findsNothing : findsOneWidget,
      );
      expect(
        find.text('Gagal menyalin. Coba lagi.'),
        failure ? findsOneWidget : findsNothing,
      );
      if (failure) {
        expect(copied, isNull);
      } else {
        expect(copied, contains('Mawar Coconut Buns'));
        expect(copied, contains('Mandala by Pass, Medan'));
        expect(copied, contains('Rp32.000'));
        expect(copied, contains('20.30 WIB'));
        expect(copied, isNot(contains('contoh')));
      }
    });
  }
}
