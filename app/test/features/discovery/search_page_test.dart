import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/discovery/search_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('Home search submission opens local results and filters', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const HomePage(),
        routes: {
          AppRoutes.search: (context) => SearchPage(
            initialQuery:
                ModalRoute.of(context)?.settings.arguments as String? ?? '',
          ),
        },
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(find.byType(SearchPage), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
    expect(find.text('Pencarian populer'), findsOneWidget);
    expect(find.text('Filter'), findsNothing);
    expect(find.byTooltip('Filter pencarian'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Roti');
    await tester.pump();
    expect(find.text('3 penawaran'), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Hasil untuk “Roti”'), findsOneWidget);
    expect(find.text('Best Cheesy Garlic Bread'), findsOneWidget);
    expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsOneWidget);
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    expect(find.text('Jarak maksimal'), findsOneWidget);
    await tester.tap(find.text('500 m'));
    await tester.pumpAndSettle();
    expect(find.text('Tampilkan 2 penawaran'), findsOneWidget);
    await tester.tap(find.text('Buka sekarang'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );
    await tester.ensureVisible(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('Hasil untuk “Roti”'), findsOneWidget);
  });

  testWidgets('empty search offers actions and recommendations', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Sushi'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Belum ketemu makananmu'), findsOneWidget);
    expect(find.text('Ubah Pencarian'), findsOneWidget);
    expect(find.text('Reset Filter'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Ubah Pencarian'), findsOneWidget);
    expect(find.text('Mungkin Kamu Suka'), findsOneWidget);
    await tester.tap(find.text('Ubah Pencarian'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextField>(find.byType(TextField).first)
          .focusNode
          ?.hasFocus,
      isTrue,
    );
    tester.testTextInput.hide();
    await tester.ensureVisible(find.text('Mawar Coconut Buns (Isi 5 pcs)'));
    await tester.tap(find.text('Mawar Coconut Buns (Isi 5 pcs)'));
    await tester.pumpAndSettle();
    expect(find.text('1 penawaran'), findsOneWidget);
  });

  testWidgets('empty results show the active distance and reset only filters', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Sushi'),
      ),
    );
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('500 m'));
    await tester.pumpAndSettle();
    final apply = find.text('Tampilkan 0 penawaran');
    await tester.ensureVisible(apply);
    await tester.pumpAndSettle();
    await tester.tap(apply);
    await tester.pumpAndSettle();
    expect(find.text('Jarak ≤ 500 m'), findsOneWidget);
    final reset = find.widgetWithText(OutlinedButton, 'Reset Filter');
    final edit = find.widgetWithText(FilledButton, 'Ubah Pencarian');
    expect(tester.getSize(reset), tester.getSize(edit));
    await tester.tap(reset);
    await tester.pumpAndSettle();
    expect(find.text('Jarak ≤ 500 m'), findsNothing);
    expect(find.text('Sushi'), findsOneWidget);
    expect(edit, findsOneWidget);
    expect(reset, findsNothing);
  });

  testWidgets('bakery search result opens its product example', (tester) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Garlic'),
        routes: {
          AppRoutes.product(DemoFood.garlicBread.id): (context) =>
              ProductDetailPage(food: DemoFood.garlicBread, cart: cart),
        },
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Best Cheesy Garlic Bread'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'price filter preserves empty bounds and rejects malformed text',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      Future<void> submitFilters() async {
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.textContaining('Tampilkan '));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining('Tampilkan '));
        await tester.pumpAndSettle();
      }

      await tester.pumpWidget(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: const SearchPage(initialQuery: 'Roti'),
        ),
      );
      await tester.tap(find.byTooltip('Filter pencarian'));
      await tester.pumpAndSettle();
      await _openPrice(tester);
      final minimum = find.byType(TextField).first;
      final maximum = find.byType(TextField).last;

      for (final invalid in ['abc', ' ', '12.5']) {
        await tester.enterText(minimum, invalid);
        await tester.ensureVisible(find.textContaining('Tampilkan '));
        await submitFilters();
        await tester.pumpAndSettle();
        expect(find.text('Masukkan rentang harga yang valid.'), findsOneWidget);
      }

      await tester.enterText(minimum, '');
      await tester.enterText(maximum, 'invalid');
      await submitFilters();
      await tester.pumpAndSettle();
      expect(find.text('Masukkan rentang harga yang valid.'), findsOneWidget);

      await tester.enterText(maximum, '');
      await submitFilters();
      await tester.pumpAndSettle();
      expect(find.text('Jarak maksimal'), findsNothing);
      expect(find.text('3 penawaran'), findsOneWidget);
    },
  );

  testWidgets('expanded filters align both columns and keep all categories', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(theme: PanganKitaTheme.light, home: const SearchPage()),
    );
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await _openPrice(tester);
    final inputs = find.byType(TextField);
    final options = find.descendant(
      of: find.byType(ExpansionTile),
      matching: find.byType(ChoiceChip),
    );
    expect(options, findsNWidgets(4));
    await tester.ensureVisible(options.last);
    await tester.pumpAndSettle();
    for (var i = 0; i < 4; i++) {
      final chip = tester.getRect(options.at(i));
      final input = tester.getRect(inputs.at(i % 2));
      expect(chip.left, input.left);
      expect(chip.width, input.width);
      expect(chip.top, greaterThan(input.bottom));
    }
    await tester.tap(find.text('Aneka Nasi'));
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(options.at(1)).selected, isTrue);
    expect(find.text('Tampilkan 3 penawaran'), findsOneWidget);
    await tester.enterText(inputs.first, '10000');
    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await tester.pumpAndSettle();
    await tester.ensureVisible(inputs.first);
    await tester.pumpAndSettle();
    expect(inputs.first.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(inputs.first).dy, lessThanOrEqualTo(440));
    expect(tester.takeException(), isNull);
  });

  testWidgets('price filter accepts trimmed equal bounds', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    Future<void> submitFilters() async {
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.textContaining('Tampilkan '));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Tampilkan '));
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Roti'),
      ),
    );
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await _openPrice(tester);
    await tester.enterText(find.byType(TextField).first, ' 10000 ');
    await tester.enterText(find.byType(TextField).last, '10000');
    await tester.ensureVisible(find.textContaining('Tampilkan '));
    await submitFilters();
    await tester.pumpAndSettle();
    expect(find.text('Jarak maksimal'), findsNothing);
    expect(find.text('Masukkan rentang harga yang valid.'), findsNothing);
  });
  testWidgets('price filter and reset update local results', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Roti'),
      ),
    );
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await _openPrice(tester);
    await tester.enterText(find.byType(TextField).first, '30000');
    await tester.ensureVisible(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('2 penawaran'), findsOneWidget);

    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Atur ulang'));
    await tester.ensureVisible(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('3 penawaran'), findsOneWidget);
  });

  testWidgets('price filter rejects negative and reversed ranges', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Roti'),
      ),
    );
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await _openPrice(tester);
    final minimum = find.byType(TextField).first;
    final maximum = find.byType(TextField).last;
    await tester.enterText(minimum, '-1');
    await tester.ensureVisible(find.textContaining('Tampilkan '));
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('Masukkan rentang harga yang valid.'), findsOneWidget);
    await tester.enterText(minimum, '10000');
    await tester.enterText(maximum, '-5');
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('Masukkan rentang harga yang valid.'), findsOneWidget);
    await tester.enterText(minimum, '50000');
    await tester.enterText(maximum, '10000');
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('Masukkan rentang harga yang valid.'), findsOneWidget);
    await tester.enterText(minimum, '10000');
    await tester.enterText(maximum, '50000');
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('Jarak maksimal'), findsNothing);
  });

  testWidgets('empty result reset restores locally filtered cards', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SearchPage(initialQuery: 'Roti'),
      ),
    );
    await tester.tap(find.byTooltip('Filter pencarian'));
    await tester.pumpAndSettle();
    await _openPrice(tester);
    await tester.enterText(find.byType(TextField).first, '90000');
    await tester.ensureVisible(find.textContaining('Tampilkan '));
    await tester.tap(find.textContaining('Tampilkan '));
    await tester.pumpAndSettle();
    expect(find.text('Belum ketemu makananmu'), findsOneWidget);
    final reset = find.widgetWithText(OutlinedButton, 'Reset Filter');
    final edit = find.widgetWithText(FilledButton, 'Ubah Pencarian');
    expect(tester.getCenter(reset).dx, lessThan(tester.getCenter(edit).dx));
    expect(tester.getSize(reset), tester.getSize(edit));
    await tester.tap(find.text('Reset Filter'));
    await tester.pumpAndSettle();
    expect(find.text('3 penawaran'), findsOneWidget);
    expect(find.text('Hasil untuk “Roti”'), findsOneWidget);
    expect(find.text('250 m ·'), findsWidgets);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('search fits $width at scale $scale', (tester) async {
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
            home: const SearchPage(initialQuery: 'Roti'),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(find.byTooltip('Filter pencarian'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await _openPrice(tester);
        final inputs = find.byType(TextField);
        expect(inputs, findsNWidgets(2));
        if (scale > 1) {
          expect(
            tester.getTopLeft(inputs.last).dy,
            greaterThan(tester.getBottomLeft(inputs.first).dy),
          );
        }
        await tester.ensureVisible(find.text('Kue & Dessert'));
        await tester.pumpAndSettle();
        expect(find.text('Kue & Dessert').hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}

Future<void> _openPrice(WidgetTester tester) async {
  final tile = find.text('Rentang harga (Rp)');
  await tester.scrollUntilVisible(
    tile,
    150,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.ensureVisible(tile);
  await tester.pumpAndSettle();
  await tester.tap(tile);
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.byType(TextField).first);
  await tester.pumpAndSettle();
}
