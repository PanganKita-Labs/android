import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_allergen_icon.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';

const _next = 'Tinjau penawaran';
const _save = 'Simpan draf';
const _none = 'Tidak ada yang dicantumkan pada contoh';
const _confirmed = 'Saya sudah memeriksa isian contoh ini.';
const _entry = 'Lanjut ke waktu & penyimpanan';
const _timingNext = 'Lanjut ke bahan & alergen';
const _cross = 'Status contoh';
const _captureKey = ValueKey<String>('ingredients-route-capture');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets(
    'Step 3 opens from the real merchant flow and retains saved examples',
    (tester) async {
      _viewport(tester, 390);
      await tester.pumpWidget(const PanganKitaApp());
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed<void>(AppRoutes.home)
          .ignore();
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Lihat pratinjau untuk toko'));
      await _tap(tester, find.text('Tambah makanan'));
      await _tap(tester, find.text(_entry));
      final timing = find.byType(MerchantOfferTimingPage);
      final timingEntry = tester.widget<MerchantOfferTimingPage>(timing).entry!;
      final owner = timingEntry.owner;
      final validTiming = _validTiming();
      owner.value = (
        details: timingEntry.details,
        timing: validTiming,
        ingredients: null,
        savedAt: DateTime(2026),
      );
      final seeded = owner.value;
      await _back(tester);
      await _tap(tester, find.text(_entry));
      await _tap(tester, find.text(_timingNext));
      final page = find.byType(MerchantOfferIngredientsPage);
      expect(
        ModalRoute.of(tester.element(page))?.settings.name,
        AppRoutes.merchantOfferIngredientsPreview,
      );
      expect(find.text('Langkah 3 dari 4 · Draf contoh'), findsOneWidget);
      expect(owner.value, same(seeded));
      final main = find.byType(TextFormField).first;
      await _show(tester, main);
      await tester.enterText(main, 'Perubahan dibatalkan');
      await _back(tester);
      expect(owner.value, same(seeded));
      await _tap(tester, find.text(_timingNext));
      await _show(tester, main);
      await tester.enterText(main, 'Daftar bahan simulasi');
      await _tap(tester, find.widgetWithText(FilterChip, 'Gandum'));
      expect(owner.value, same(seeded));
      await _tap(tester, find.text(_save));
      final saved = owner.value!;
      expect(saved.ingredients?.allergens, {MerchantOfferAllergen.wheat});
      expect(saved.ingredients?.ingredients, 'Daftar bahan simulasi');
      expect(saved.timing?.pickupEnd, validTiming.pickupEnd);
      expect(saved.details, timingEntry.details);
      expect(saved.savedAt, isNot(seeded?.savedAt));
      await _back(tester);
      expect(timing, findsOneWidget);
      await _back(tester);
      expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
      await _tap(tester, find.text(_entry));
      await _tap(tester, find.text(_timingNext));
      await _show(tester, find.text('Daftar bahan simulasi'));
      expect(
        find.text('Draf bahan tersimpan untuk sesi pratinjau ini.'),
        findsOneWidget,
      );
      expect(owner.value, same(saved));
    },
  );

  testWidgets(
    'fresh replacement cannot inherit or expose old ingredient inputs',
    (tester) async {
      final owner = ValueNotifier<MerchantOfferDraft?>((
        details: _sampleDetails,
        timing: _validTiming(),
        ingredients: const MerchantOfferIngredientsDraft(
          ingredients: 'Bahan lama',
        ),
        savedAt: DateTime(2026),
      ));
      addTearDown(owner.dispose);
      final prior = owner.value;
      await _pumpIngredients(tester, draft: owner, startFresh: true);
      expect(find.text('Bahan lama'), findsNothing);
      expect(owner.value, same(prior));
      await _tap(tester, find.text(_save));
      expect(owner.value?.ingredients?.ingredients, isEmpty);
      expect(owner.value, isNot(same(prior)));
    },
  );

  testWidgets('route rejects an unowned notifier and cannot claim save', (
    tester,
  ) async {
    final foreign = ValueNotifier<MerchantOfferDraft?>(null);
    addTearDown(foreign.dispose);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(
          AppRoutes.merchantOfferIngredientsPreview,
          arguments: (
            owner: foreign,
            details: _sampleDetails,
            timing: _validTiming(),
            resume: null,
            startFresh: false,
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    final page = tester.widget<MerchantOfferIngredientsPage>(
      find.byType(MerchantOfferIngredientsPage),
    );
    expect(page.entry, isNull);
    await _tap(tester, find.text(_save));
    expect(foreign.value, isNull);
    expect(
      find.text('Draf bahan tersimpan untuk sesi pratinjau ini.'),
      findsNothing,
    );
  });

  testWidgets(
    'saving distinguishes unanswered, explicitly none, and selected',
    (tester) async {
      final draft = ValueNotifier<MerchantOfferDraft?>(null);
      addTearDown(draft.dispose);
      await _pumpIngredients(tester, draft: draft);

      await _tap(tester, find.text(_save));
      expect(draft.value?.ingredients?.allergens, isNull);

      await _tap(tester, find.text(_none));
      await _tap(tester, find.text(_save));
      expect(draft.value?.ingredients?.allergens, isEmpty);

      final wheat = find.widgetWithText(FilterChip, 'Gandum');
      final none = find.widgetWithText(CheckboxListTile, _none);
      await _tap(tester, wheat);
      expect(tester.widget<CheckboxListTile>(none).value, isFalse);
      await _tap(tester, find.widgetWithText(FilterChip, 'Susu'));
      await _tap(tester, find.text(_save));
      expect(draft.value?.ingredients?.allergens, {
        MerchantOfferAllergen.wheat,
        MerchantOfferAllergen.milk,
      });

      await _tap(tester, wheat);
      await _tap(tester, find.widgetWithText(FilterChip, 'Susu'));
      await _tap(tester, find.text(_save));
      expect(draft.value?.ingredients?.allergens, isNull);
    },
  );

  testWidgets(
    'review validates examples, never publishes, and resets on edits',
    (tester) async {
      _viewport(tester, 390);
      await _pumpIngredients(tester);
      final button = find.widgetWithText(FilledButton, _next);
      await _tap(tester, button);
      expect(
        find.text('Isi bahan utama contoh terlebih dahulu.'),
        findsOneWidget,
      );

      final main = find.byType(TextFormField).first;
      await _show(tester, main);
      await tester.enterText(main, 'Contoh saja');
      await _tap(tester, button);
      expect(
        find.text(
          'Pilih alergen contoh atau nyatakan tidak ada yang dicantumkan.',
        ),
        findsOneWidget,
      );
      await _tap(tester, find.text(_none));
      await _tap(tester, button);
      expect(
        find.text('Centang bahwa kamu sudah memeriksa isian contoh.'),
        findsOneWidget,
      );

      final check = find.widgetWithText(CheckboxListTile, _confirmed);
      await _tap(tester, check);
      await _tap(tester, button);
      expect(
        find.text('Tinjau penawaran tidak tersedia dari halaman ini.'),
        findsOneWidget,
      );
      expect(find.byType(MerchantOfferIngredientsPage), findsOneWidget);

      await _tap(tester, find.widgetWithText(FilterChip, 'Gandum'));
      await _show(tester, check);
      expect(tester.widget<CheckboxListTile>(check).value, isFalse);
    },
  );

  testWidgets(
    'cross-contact starts unanswered and explicit unknown is preserved',
    (tester) async {
      final draft = ValueNotifier<MerchantOfferDraft?>(null);
      addTearDown(draft.dispose);
      _viewport(tester, 390);
      await _pumpIngredients(tester, draft: draft);
      await _tap(tester, find.text(_save));
      expect(draft.value?.ingredients?.crossContact, isNull);

      await _tap(
        tester,
        find.widgetWithText(
          DropdownButtonFormField<MerchantOfferCrossContact>,
          _cross,
        ),
      );
      await _tap(tester, find.text('Belum diketahui').last);
      await _tap(tester, find.text(_save));
      expect(
        draft.value?.ingredients?.crossContact,
        MerchantOfferCrossContact.unknown,
      );
    },
  );

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets(
      'ingredients fit $width with 1.6× text and on-screen keyboard',
      (tester) async {
        _viewport(tester, width);
        addTearDown(tester.view.resetViewInsets);
        await _pumpIngredients(tester, scale: 1.6);
        final main = find.byType(TextFormField).first;
        await _tap(tester, main);
        tester.view.viewInsets = const FakeViewPadding(bottom: 280);
        await tester.pumpAndSettle();
        expect(find.text(_next), findsNothing);
        await _show(tester, main);
        await tester.enterText(main, 'Bahan simulasi');
        expect(find.text('Bahan simulasi'), findsOneWidget);
        tester.view.resetViewInsets();
        await tester.pumpAndSettle();
        final none = find.widgetWithText(CheckboxListTile, _none);
        await _show(tester, none);
        expect(none.hitTestable(), findsOneWidget);
        expect(
          tester
              .renderObject<RenderParagraph>(find.text(_none))
              .didExceedMaxLines,
          isFalse,
        );
        final checkbox = find.widgetWithText(CheckboxListTile, _confirmed);
        await _show(tester, checkbox);
        expect(checkbox.hitTestable(), findsOneWidget);
        expect(tester.getSize(checkbox).height, greaterThanOrEqualTo(48));
        expect(
          find.widgetWithText(FilledButton, _next).hitTestable(),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('reviews current unsaved ingredients and returns to Step 3', (
    tester,
  ) async {
    _viewport(tester, 390);
    await _openCaptureRoute(tester);
    final page = tester.widget<MerchantOfferIngredientsPage>(
      find.byType(MerchantOfferIngredientsPage),
    );
    expect(find.text(_confirmed).hitTestable(), findsOneWidget);
    final chips = find.byType(FilterChip);
    expect(chips, findsNWidgets(6));
    expect(find.byType(MerchantAllergenIcon), findsNWidgets(6));
    for (var i = 0; i < 6; i++) {
      expect(tester.getSize(chips.at(i)).height, greaterThanOrEqualTo(48));
    }
    expect(
      tester.getTopLeft(chips.at(0)).dy,
      tester.getTopLeft(chips.at(2)).dy,
    );
    expect(
      tester.getTopLeft(chips.at(3)).dy,
      tester.getTopLeft(chips.at(5)).dy,
    );
    final owner = page.entry!.owner;
    final before = owner.value;
    final input = find.byType(TextFormField).first;
    await _show(tester, input);
    await tester.enterText(input, 'Susu dan telur');
    await _tap(tester, find.widgetWithText(FilterChip, 'Gandum'));
    await _tap(tester, find.text(_confirmed));
    await _tap(tester, find.text(_next));
    final review = tester.widget<MerchantOfferReviewPage>(
      find.byType(MerchantOfferReviewPage),
    );
    expect(review.offer?.timing, same(page.entry!.timing));
    expect(review.offer?.ingredients?.ingredients, 'Susu dan telur');
    await _show(tester, find.text('Susu, Telur'));
    expect(find.text('Susu, Telur'), findsOneWidget);
    expect(find.text('Susu dan telur'), findsOneWidget);
    expect(owner.value, same(before));
    await _back(tester);
    expect(find.byType(MerchantOfferIngredientsPage), findsOneWidget);
    await _show(tester, find.text('Susu dan telur'));
    expect(owner.value, same(before));
  });

  testWidgets('large cross-contact answers wrap and clear back to unanswered', (
    tester,
  ) async {
    _viewport(tester, 320);
    tester.view.physicalSize = const Size(320, 740);
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _openCaptureRoute(tester);
    final owner = tester
        .widget<MerchantOfferIngredientsPage>(
          find.byType(MerchantOfferIngredientsPage),
        )
        .entry!
        .owner;
    await _choosePossible(tester);
    final text = tester.renderObject<RenderParagraph>(
      find.text('Mungkin terjadi (contoh)'),
    );
    expect(
      text.size.height,
      greaterThanOrEqualTo(text.getMaxIntrinsicHeight(text.size.width) - 1),
    );
    await _tap(tester, find.text(_save));
    expect(
      owner.value?.ingredients?.crossContact,
      MerchantOfferCrossContact.possible,
    );
    await _tap(tester, find.text(_confirmed));
    await _tap(
      tester,
      find.byType(DropdownButtonFormField<MerchantOfferCrossContact>),
    );
    await _tap(tester, find.text('Kosongkan pilihan').last);
    await _tap(tester, find.text(_save));
    expect(owner.value?.ingredients?.crossContact, isNull);
    expect(owner.value?.ingredients?.reviewed, isFalse);
    await _back(tester);
    await _tap(tester, find.text(_timingNext));
    await _show(tester, find.text(_cross));
    expect(find.text('Kosongkan pilihan'), findsNothing);
  });

  final captureDir = Platform.environment['PK_INGREDIENTS_CAPTURE_DIR'];
  if (captureDir != null) {
    testWidgets('render actual Step 3 route at normal text', (tester) async {
      _viewport(tester, 390);
      await _openCaptureRoute(tester, captures: captureDir);
      await _capture(tester, captureDir, 'normal');
      await _tap(tester, find.text(_next));
      await _capture(tester, captureDir, 'review');
      await _back(tester);
      await _tap(
        tester,
        find.byType(DropdownButtonFormField<MerchantOfferCrossContact>),
      );
      await _capture(tester, captureDir, 'declaration');
    });

    testWidgets('render actual Step 3 route with large text', (tester) async {
      _viewport(tester, 320);
      tester.view.physicalSize = const Size(320, 740);
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await _openCaptureRoute(tester, captures: captureDir, large: true);
      await _show(tester, find.text(_confirmed));
      await _choosePossible(tester);
      await _show(tester, find.text(_confirmed));
      await _capture(tester, captureDir, 'large-text');
      await _tap(tester, find.text(_confirmed));
      await _tap(tester, find.text(_next));
      await _show(tester, find.text('Gandum, Susu, Telur'));
      await _capture(tester, captureDir, 'review-large-text');
    });
  }

  for (final (locale, title, action) in [
    (const Locale('en'), 'Ingredients & Allergens', 'Review offer'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '配料与过敏原',
      '查看优惠预览',
    ),
  ]) {
    testWidgets('the ingredients form localizes to $locale', (tester) async {
      await _pumpIngredients(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      expect(find.widgetWithText(FilledButton, action), findsOneWidget);
    });
  }
}

const MerchantOfferDetails _sampleDetails = (
  name: 'Roti simulasi',
  category: 0,
  originalPrice: '30000',
  surplusPrice: '15000',
  packages: 2,
  contents: 'Isi simulasi',
  alternatePhoto: false,
);

MerchantOfferTimingDraft _validTiming({
  bool invalidEnd = false,
  String note = '',
}) => MerchantOfferTimingDraft(
  preparedDay: DateTime(2026, 12, 14),
  preparedTime: const TimeOfDay(hour: 14, minute: 0),
  limitDay: DateTime(2026, 12, 14),
  limitTime: const TimeOfDay(hour: 21, minute: 0),
  pickupStart: const TimeOfDay(hour: 18, minute: 0),
  pickupEnd: TimeOfDay(hour: invalidEnd ? 22 : 20, minute: 0),
  storage: MerchantOfferStorageExample.chilled,
  storeNote: note,
);

void _viewport(WidgetTester tester, double width) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 844);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}

Future<void> _pumpIngredients(
  WidgetTester tester, {
  ValueNotifier<MerchantOfferDraft?>? draft,
  Locale locale = const Locale('id'),
  double scale = 1,
  bool startFresh = false,
}) => tester.pumpWidget(
  MaterialApp(
    theme: PanganKitaTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    locale: locale,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: child ?? const SizedBox.shrink(),
    ),
    home: MerchantOfferIngredientsPage(
      entry: draft == null
          ? null
          : (
              owner: draft,
              details: _sampleDetails,
              timing: _validTiming(),
              resume: null,
              startFresh: startFresh,
            ),
    ),
  ),
);

Future<void> _openCaptureRoute(
  WidgetTester tester, {
  String? captures,
  bool large = false,
}) async {
  await tester.runAsync(() async {
    await loadBrandFonts();
    final loader = FontLoader('MaterialIcons')
      ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await loader.load();
  });
  await tester.pumpWidget(
    const RepaintBoundary(key: _captureKey, child: PanganKitaApp()),
  );
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await _tap(tester, find.text('Lihat pratinjau untuk toko'));
  await _tap(tester, find.text('Tambah makanan'));
  if (captures != null) {
    await _capture(tester, captures, large ? 'editor-large-text' : 'editor');
  }
  await _tap(tester, find.text(_entry));
  final entry = tester
      .widget<MerchantOfferTimingPage>(find.byType(MerchantOfferTimingPage))
      .entry!;
  if (captures != null) {
    await _captureStorage(tester, entry, captures, large: large);
  }
  entry.owner.value = (
    details: entry.details,
    timing: _validTiming(),
    ingredients: const MerchantOfferIngredientsDraft(
      ingredients: 'Tepung terigu, susu, telur, mentega, gula, ragi, dan krim.',
      specialNotes: 'Catatan contoh dari toko.',
      allergens: {
        MerchantOfferAllergen.wheat,
        MerchantOfferAllergen.milk,
        MerchantOfferAllergen.egg,
      },
      crossContact: MerchantOfferCrossContact.unknown,
      reviewed: true,
    ),
    savedAt: DateTime(2026, 12, 14),
  );
  await _back(tester);
  await _tap(tester, find.text(_entry));
  await _tap(tester, find.text(_timingNext));
  expect(find.byType(MerchantOfferIngredientsPage), findsOneWidget);
}

Future<void> _captureStorage(
  WidgetTester tester,
  MerchantOfferTimingEntry entry,
  String dir, {
  required bool large,
}) async {
  for (final invalid in [false, true]) {
    entry.owner.value = (
      details: entry.details,
      timing: _validTiming(
        invalidEnd: invalid,
        note: 'Catatan toko contoh untuk pratinjau.',
      ),
      ingredients: null,
      savedAt: DateTime(2026, 12, 14),
    );
    await _back(tester);
    await _tap(tester, find.text(_entry));
    if (invalid) {
      if (large) {
        await _show(tester, find.text('Selesai'));
      }
      await _capture(
        tester,
        dir,
        large ? 'timing-large-text' : 'timing-validation',
      );
    } else {
      if (!large) await _capture(tester, dir, 'timing');
      await _show(tester, find.text('Penyimpanan sejak dibuat'));
      await _capture(
        tester,
        dir,
        large ? 'storage-large-text' : 'timing-instructions',
      );
    }
  }
}

Future<void> _capture(WidgetTester tester, String dir, String suffix) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(_captureKey),
  );
  await tester.runAsync(() async {
    final rendered = await boundary.toImage();
    final bytes = await rendered.toByteData(format: ui.ImageByteFormat.png);
    rendered.dispose();
    await File('$dir/merchant-offer-ingredients-$suffix.png')
        .writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
  });
}

Future<void> _back(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      160,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}

Future<void> _choosePossible(WidgetTester tester) async {
  await _tap(
    tester,
    find.byType(DropdownButtonFormField<MerchantOfferCrossContact>),
  );
  await _tap(tester, find.text('Mungkin terjadi (contoh)').last);
}
