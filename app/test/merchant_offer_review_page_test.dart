import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_review_data.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_review_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_timing_draft.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import 'helpers/font_test_utils.dart';

const _entry = 'Tinjau draf contoh';
const _back = 'Kembali ke draf';
const _draftSaved = 'Draf tersimpan untuk sesi ini';
const MerchantOfferReviewData _example = (
  name: 'A sample offering',
  category: 'Pastry',
  contents: 'Sample package contents for layout',
  originalPrice: 30000,
  surplusPrice: 15000,
  packages: 3,
  alternatePhoto: false,
  timing: null,
  ingredients: MerchantOfferIngredientsDraft(
    ingredients: 'Example ingredients for a long, wrapping description',
    specialNotes: 'Example notes from this store',
    allergens: {MerchantOfferAllergen.egg, MerchantOfferAllergen.wheat},
    crossContact: MerchantOfferCrossContact.possible,
  ),
);
const MerchantOfferReviewData _invalidExample = (
  name: 'Wrong price',
  category: 'Pastry',
  contents: 'Sample contents',
  originalPrice: 10000,
  surplusPrice: 15000,
  packages: 1,
  alternatePhoto: false,
  timing: null,
  ingredients: null,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets(
    'read-only summary uses the entered schedule and never publishes',
    (tester) async {
      _viewport(tester, 390, 1);
      final timing = MerchantOfferTimingDraft(
        preparedDay: DateTime(2026, 12, 14),
        preparedTime: const TimeOfDay(hour: 14, minute: 0),
        limitDay: DateTime(2026, 12, 14),
        limitTime: const TimeOfDay(hour: 21, minute: 0),
        pickupStart: const TimeOfDay(hour: 18, minute: 0),
        pickupEnd: const TimeOfDay(hour: 20, minute: 0),
        storage: MerchantOfferStorageExample.chilled,
      );
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('id'),
          theme: PanganKitaTheme.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MerchantOfferReviewPage(
            offer: (
              name: 'Croissant isi krim',
              category: 'Roti & kue',
              contents: '1 croissant',
              originalPrice: 30000,
              surplusPrice: 15000,
              packages: 3,
              alternatePhoto: false,
              timing: timing,
              ingredients: null,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('WIB'), findsNWidgets(3));
      final labels = lookupAppLocalizations(const Locale('id'));
      expect(find.text(labels.merchantTimingChilled), findsOneWidget);
      expect(find.text(labels.merchantReviewMissing), findsOneWidget);
      expect(find.text(labels.merchantIngredientsNone), findsNothing);
      expect(find.text(labels.merchantIngredientsCross), findsNothing);
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
    },
  );
  testWidgets('explicitly listing none differs from unanswered allergens', (
    tester,
  ) async {
    _viewport(tester, 390, 1);
    const locale = Locale('id');
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: PanganKitaTheme.light,
        home: const MerchantOfferReviewPage(
          offer: (
            name: 'Contoh draf',
            category: 'Roti & kue',
            contents: '1 roti',
            originalPrice: 30000,
            surplusPrice: 15000,
            packages: 1,
            alternatePhoto: false,
            timing: null,
            ingredients: MerchantOfferIngredientsDraft(
              ingredients: 'Bahan contoh',
              specialNotes: '   ',
              allergens: {},
              crossContact: MerchantOfferCrossContact.unknown,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final labels = lookupAppLocalizations(locale);
    await _show(tester, find.text(labels.merchantIngredientsNone));
    expect(find.text(labels.merchantIngredientsNone), findsOneWidget);
    expect(find.text(labels.merchantIngredientsSpecial), findsNothing);
    expect(find.text(labels.merchantIngredientsCrossUnknown), findsOneWidget);
    expect(find.text(labels.merchantIngredientsCrossPossible), findsNothing);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
  });

  test('revalidates the shape and amounts without substituting a sample', () {
    expect(merchantOfferReviewData(_example), _example);
    expect(merchantOfferReviewData(_invalidExample), isNull);
    expect(merchantOfferReviewData(null), isNull);
  });

  testWidgets(
    'current fields survive review, without changing the saved draft',
    (tester) async {
      _viewport(tester, 390, 1);
      await _openEditor(tester);
      final labels = lookupAppLocalizations(const Locale('id'));
      await _enterField(tester, 0, 'Nama contoh yang tersimpan');
      await _tap(tester, find.text(labels.merchantOfferSaveDraft));
      expect(find.textContaining(_draftSaved), findsOneWidget);

      await _enterField(tester, 0, 'Tinjau roti contoh');
      await _enterField(tester, 1, '40.000');
      await _enterField(tester, 2, '18.000');
      await _enterField(tester, 3, 'Dua potong roti contoh per paket');
      await _tap(tester, find.text(labels.merchantOfferBakery));
      await _tap(tester, find.text(labels.merchantOfferSnacks).last);
      await _tap(tester, find.text(labels.merchantOfferChangePhoto));
      await _tap(tester, find.text(labels.merchantOfferChocolateBread).last);
      await _openReview(tester);
      final page = find.byType(MerchantOfferReviewPage);
      expect(find.text('Tinjau roti contoh'), findsOneWidget);
      expect(find.text('Rp40.000'), findsOneWidget);
      expect(find.text('Rp18.000'), findsOneWidget);
      expect(find.text(labels.merchantOfferSavings(55)), findsOneWidget);
      expect(find.text(labels.merchantReviewPackages(3)), findsOneWidget);
      expect(
        tester
            .widget<PreviewThumbnail>(
              find.descendant(
                of: page,
                matching: find.byType(PreviewThumbnail),
              ),
            )
            .photo,
        PreviewPhoto.chocolate,
      );
      await _show(tester, find.text('Dua potong roti contoh per paket'));
      expect(find.text(labels.merchantOfferSnacks), findsOneWidget);
      await _show(tester, find.text(labels.merchantReviewAllergens));
      expect(find.text(labels.merchantReviewMissing), findsWidgets);
      await _show(tester, find.byType(Checkbox));
      expect(tester.widget<Checkbox>(find.byType(Checkbox)).onChanged, isNull);
      final publish = find.widgetWithText(FilledButton, 'Terbitkan penawaran');
      expect(tester.widget<FilledButton>(publish).onPressed, isNull);
      expect(find.text('Ubah'), findsNWidgets(5));

      await _tap(tester, find.text(_back));
      expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
      expect(find.textContaining(_draftSaved), findsNothing);
      expect(_fieldValue(tester, 0), 'Tinjau roti contoh');
      expect(_fieldValue(tester, 1), '40.000');
      expect(_fieldValue(tester, 3), 'Dua potong roti contoh per paket');
      await _openReview(tester);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(_fieldValue(tester, 2), '18.000');

      await _tap(tester, find.byType(BackButton));
      await _tap(tester, find.text('Tambah makanan'));
      expect(_fieldValue(tester, 0), 'Nama contoh yang tersimpan');
      expect(_fieldValue(tester, 2), '15.000');
      expect(find.textContaining(_draftSaved), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('incomplete Editor fields keep focus on validation', (
    tester,
  ) async {
    _viewport(tester, 390, 1);
    await _openEditor(tester);
    await _enterField(tester, 0, '');
    await _tap(tester, find.text(_entry));
    final labels = lookupAppLocalizations(const Locale('id'));
    expect(
      find.text(labels.merchantOfferRequired).hitTestable(),
      findsOneWidget,
    );
    expect(find.byType(MerchantOfferReviewPage), findsNothing);
    expect(find.textContaining(_draftSaved), findsNothing);
  });

  for (final argument in <Object?>[null, 'not an offer', _invalidExample]) {
    testWidgets('review rejects a missing or invalid route ($argument)', (
      tester,
    ) async {
      _viewport(tester, 390, 1);
      await _openHome(tester);
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed<void>(
            AppRoutes.merchantOfferReviewPreview,
            arguments: argument,
          )
          .ignore();
      await tester.pumpAndSettle();
      final labels = lookupAppLocalizations(const Locale('id'));
      expect(find.text(labels.merchantReviewUnavailable), findsOneWidget);
      expect(find.text(labels.merchantReviewDraft), findsNothing);
      expect(find.text(_back), findsNothing);
      expect(find.byType(PreviewThumbnail), findsNothing);
      await _tap(tester, find.byType(BackButton));
      expect(find.byType(MerchantOfferReviewPage), findsNothing);
    });
  }

  for (final (width, locale) in [
    (320.0, const Locale('id')),
    (360.0, const Locale('en')),
    (390.0, const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')),
    (412.0, const Locale('id')),
  ]) {
    testWidgets(
      'review is localized and readable at $width / 1.6× in $locale',
      (tester) async {
        _viewport(tester, width, 1.6);
        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: PanganKitaTheme.light,
            home: const MerchantOfferReviewPage(offer: _example),
          ),
        );
        await tester.pumpAndSettle();
        final labels = lookupAppLocalizations(locale);
        expect(
          find.text(labels.merchantReviewTitle).hitTestable(),
          findsOneWidget,
        );
        final separator = locale.languageCode == 'zh' ? '、' : ', ';
        final selection = [
          labels.merchantIngredientsWheat,
          labels.merchantIngredientsEgg,
        ].join(separator);
        final ingredients = find.text(
          'Example ingredients for a long, wrapping description',
        );
        await _show(tester, ingredients);
        expect(ingredients.hitTestable(), findsOneWidget);
        expect(find.text('Example notes from this store'), findsOneWidget);
        await _show(tester, find.text(selection));
        expect(find.text(selection).hitTestable(), findsOneWidget);
        expect(
          find.text(labels.merchantIngredientsCrossPossible),
          findsOneWidget,
        );
        expect(find.text(labels.merchantIngredientsNone), findsNothing);
        final note = find.text(labels.merchantReviewPreviewNote);
        await _show(tester, note);
        expect(note.hitTestable(), findsOneWidget);
        final back = find.widgetWithText(TextButton, labels.merchantReviewBack);
        expect(back.hitTestable(), findsOneWidget);
        expect(tester.getSize(back).height, greaterThanOrEqualTo(48));
        expect(tester.takeException(), isNull);
      },
    );
  }
}

void _viewport(WidgetTester tester, double width, double scale) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 844);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

Future<void> _openHome(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
}

Future<void> _openEditor(WidgetTester tester) async {
  await _openHome(tester);
  await _tap(tester, find.text('Lihat pratinjau untuk toko'));
  await _tap(tester, find.text('Tambah makanan'));
  expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
}

Future<void> _openReview(WidgetTester tester) async {
  await _tap(tester, find.text(_entry));
  final page = find.byType(MerchantOfferReviewPage);
  expect(
    ModalRoute.of(tester.element(page))?.settings.name,
    AppRoutes.merchantOfferReviewPreview,
  );
}

Future<void> _enterField(WidgetTester tester, int index, String text) async {
  final field = find.byType(TextFormField).at(index);
  await _show(tester, field);
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

String? _fieldValue(WidgetTester tester, int index) => tester
    .widget<TextFormField>(find.byType(TextFormField).at(index))
    .controller
    ?.text;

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
