import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  testWidgets('Home opens the merchant Editor and can reopen its local draft', (
    tester,
  ) async {
    await _pumpApp(tester);
    await _openSurplusFromHome(tester);
    await _openFromSurplus(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Roti draf UI');
    await tester.tap(find.text('Simpan draf'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Kelola surplus'), findsOneWidget);
    expect(find.text('Roti draf UI'), findsNothing);
    await tester.tap(find.text('Pesanan').last);
    await tester.pumpAndSettle();
    expect(find.text('Pesanan toko'), findsOneWidget);
    await tester.tap(find.text('Surplus').last);
    await tester.pumpAndSettle();
    await _openFromSurplus(tester);
    expect(find.text('Roti draf UI'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    // Recreate Surplus instead of relying on its original State.
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    await _openSurplusFromHome(tester);
    await _openFromSurplus(tester);
    expect(find.text('Roti draf UI'), findsOneWidget);
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  for (final arguments in <Object?>[null, 'not a draft owner']) {
    testWidgets('invalid editor entry cannot save a draft ($arguments)', (
      tester,
    ) async {
      await _pumpApp(tester);
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed<void>(
            AppRoutes.merchantOfferEditorPreview,
            arguments: arguments,
          )
          .ignore();
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextFormField).first,
        'Draf tidak sah',
      );
      await tester.tap(find.text('Simpan draf'));
      await tester.pump();

      expect(
        find.descendant(
          of: find.byType(SnackBar),
          matching: find.text('Draf tidak bisa disimpan dari halaman ini.'),
        ),
        findsOneWidget,
      );
      expect(
        find.textContaining('Draf tersimpan untuk sesi ini'),
        findsNothing,
      );

      ScaffoldMessenger.of(tester.element(find.byType(MerchantOfferEditorPage)))
          .removeCurrentSnackBar();
      await tester.pumpAndSettle();
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      await _openSurplusFromHome(tester);
      await _openFromSurplus(tester);
      expect(find.text('Draf tidak sah'), findsNothing);
    });
  }

  testWidgets('saved editor fits the contents and helper above the footer', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 16);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetPadding);
    await tester.runAsync(loadBrandFonts);
    await _pumpApp(tester);
    await _openSurplusFromHome(tester);
    await _openFromSurplus(tester);
    await tester.tap(find.text('Simpan draf'));
    await tester.pumpAndSettle();

    final editor = find.byType(MerchantOfferEditorPage);
    final helper = find.descendant(
      of: editor,
      matching: find.text('Misal: 1 croissant, 2 roti, dll.'),
    );
    final footer = find.descendant(of: editor, matching: find.byType(Divider));
    expect(find.text('Isi per paket'), findsOneWidget);
    expect(
      tester.getBottomLeft(helper).dy,
      lessThan(tester.getTopLeft(footer).dy),
    );
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'accepts a built-in illustration only and labels publishing unavailable',
    (tester) async {
      await _pumpEditor(tester);
      await tester.tap(find.text('Ubah foto'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Roti isi cokelat'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Roti isi cokelat'), findsOneWidget);

      await tester.tap(find.text('Lanjut ke waktu & penyimpanan'));
      await tester.pump();
      expect(
        find.textContaining('Penawaran tidak diterbitkan'),
        findsOneWidget,
      );
      expect(
        find.textContaining('Draf tersimpan untuk sesi ini'),
        findsNothing,
      );
    },
  );

  testWidgets('typing and keyboard insets keep the editor photo mounted', (
    tester,
  ) async {
    addTearDown(tester.view.resetViewInsets);
    await _pumpEditor(tester);
    final photo = find.byType(PreviewThumbnail);
    final initial = tester.widget<PreviewThumbnail>(photo);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, 'Roti');
    tester.view.viewInsets = const FakeViewPadding(bottom: 200);
    await tester.pumpAndSettle();
    expect(find.text('Lanjut ke waktu & penyimpanan'), findsNothing);
    expect(tester.widget<PreviewThumbnail>(photo), same(initial));

    await tester.enterText(fields.at(1), '25.000');
    await tester.pump();
    expect(find.text('Hemat 40%'), findsOneWidget);
    await tester.enterText(fields.at(1), '');
    await tester.pump();
    expect(find.textContaining('Hemat'), findsNothing);
    expect(tester.widget<PreviewThumbnail>(photo), same(initial));
    expect(find.text('Roti'), findsOneWidget);
  });

  testWidgets(
    'the first edit clears saved feedback without changing the draft',
    (tester) async {
      await _pumpApp(tester);
      await _openSurplusFromHome(tester);
      await _openFromSurplus(tester);
      final name = find.byType(TextFormField).first;
      final notice = find.textContaining('Draf tersimpan untuk sesi ini');
      await tester.enterText(name, 'Roti A');
      await tester.tap(find.text('Simpan draf'));
      await tester.pumpAndSettle();
      expect(notice, findsOneWidget);
      await tester.enterText(name, 'Roti B');
      await tester.pumpAndSettle();
      expect(notice, findsNothing);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await _openFromSurplus(tester);
      expect(find.text('Roti A'), findsOneWidget);
      expect(find.text('Roti B'), findsNothing);
    },
  );

  testWidgets('discount rejects decimals and inverted prices', (tester) async {
    await _pumpEditor(tester);
    expect(find.text('Hemat 50%'), findsOneWidget);
    final surplus = find.byType(TextFormField).at(2);
    await tester.ensureVisible(surplus);
    await tester.enterText(surplus, '12000');
    await tester.pumpAndSettle();
    expect(find.text('Hemat 60%'), findsOneWidget);

    await tester.enterText(surplus, '12,5');
    await tester.pumpAndSettle();
    expect(find.textContaining('Hemat'), findsNothing);
    await tester.tap(find.text('Lanjut ke waktu & penyimpanan'));
    await tester.pumpAndSettle();
    expect(
      find.text('Masukkan harga rupiah bulat di atas nol.'),
      findsOneWidget,
    );

    await tester.enterText(surplus, '40.000');
    await tester.tap(find.text('Lanjut ke waktu & penyimpanan'));
    await tester.pumpAndSettle();
    expect(
      find.text('Harga surplus harus di bawah harga awal.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'validates required inputs even after the field scrolls offscreen',
    (tester) async {
      await _pumpEditor(tester);
      final contents = find.byType(TextFormField).last;
      await tester.ensureVisible(contents);
      await tester.enterText(contents, '  ');
      await tester.drag(
        find.byType(SingleChildScrollView).first,
        const Offset(0, 400),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lanjut ke waktu & penyimpanan'));
      await tester.pumpAndSettle();
      expect(find.text('Wajib diisi.'), findsOneWidget);
      expect(find.textContaining('Penawaran tidak diterbitkan'), findsNothing);
    },
  );

  testWidgets('category changes and the pack quantity cannot drop below one', (
    tester,
  ) async {
    await _pumpEditor(tester);
    final category = find.byType(DropdownButtonFormField<int>);
    await tester.ensureVisible(category);
    await tester.tap(category);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aneka nasi').last);
    await tester.pumpAndSettle();
    expect(find.text('Aneka nasi'), findsOneWidget);

    final minus = find.byWidgetPredicate(
      (widget) =>
          widget is IconButton && widget.tooltip == 'Kurangi satu paket',
    );
    await tester.ensureVisible(minus);
    await tester.tap(minus);
    await tester.pumpAndSettle();
    await tester.tap(minus);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(minus).onPressed, isNull);
    await tester.tap(find.byTooltip('Tambah satu paket'));
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(minus).onPressed, isNotNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('fits width $width with larger text and keyboard insets', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 760);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpEditor(tester, scale: 1.6);
      final contents = find.byType(TextFormField).last;
      await tester.ensureVisible(contents);
      await tester.tap(contents);
      tester.view.viewInsets = const FakeViewPadding(bottom: 310);
      await tester.pumpAndSettle();
      expect(find.text('Lanjut ke waktu & penyimpanan'), findsNothing);
      await tester.ensureVisible(contents);
      await tester.enterText(contents, '2 roti');
      expect(find.text('2 roti'), findsOneWidget);
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      expect(find.text('Lanjut ke waktu & penyimpanan'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, action, fallback) in [
    (
      const Locale('en'),
      'Add food',
      'Save draft',
      'Timing and storage are not available yet. No offer was published.',
    ),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '添加食品',
      '保存草稿',
      '暂未提供时间和储存设置。优惠未发布。',
    ),
  ]) {
    testWidgets('editor content and unavailable notice localize to $locale', (
      tester,
    ) async {
      await _pumpEditor(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      expect(find.text(action), findsOneWidget);
      final button = find.byType(FilledButton).last;
      await tester.tap(button);
      await tester.pump();
      expect(find.text(fallback), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Future<void> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
}

Future<void> _openSurplusFromHome(WidgetTester tester) async {
  final link = find.text('Lihat pratinjau untuk toko');
  if (link.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      link,
      180,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(link);
  await tester.pumpAndSettle();
  expect(link.hitTestable(), findsOneWidget);
  await tester.tap(link);
  await tester.pumpAndSettle();
}

Future<void> _openFromSurplus(WidgetTester tester) async {
  await tester.tap(find.text('Tambah makanan'));
  await tester.pumpAndSettle();
  expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
}

Future<void> _pumpEditor(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: PanganKitaTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: const MerchantOfferEditorPage(),
    ),
  );
  await tester.pumpAndSettle();
}
