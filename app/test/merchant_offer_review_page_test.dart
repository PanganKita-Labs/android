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

  test('English review uses singular and plural pack counts', () {
    final copy = lookupAppLocalizations(const Locale('en'));
    expect(copy.merchantFinalPackages(1), '1 pack');
    expect(copy.merchantFinalPackages(2), '2 packs');
  });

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

  final timing = _finalTiming();
  for (final (reason, argument) in [
    ('missing timing', _finalReview(null)),
    ('incomplete timing', _finalReview(const MerchantOfferTimingDraft())),
    ('pickup at the limit', _finalReview(_finalTiming(endHour: 21))),
    ('missing declaration', _finalReview(timing, ingredients: null)),
    (
      'unanswered allergens',
      _finalReview(
        timing,
        ingredients: const MerchantOfferIngredientsDraft(
          ingredients: 'Contoh bahan',
          reviewed: true,
        ),
      ),
    ),
    (
      'unreviewed answers',
      _finalReview(timing, ingredients: _example.ingredients),
    ),
    (
      'blank main ingredients',
      _finalReview(
        timing,
        ingredients: const MerchantOfferIngredientsDraft(
          ingredients: '   ',
          allergens: {},
          reviewed: true,
        ),
      ),
    ),
    ('zero packages', _finalReview(timing, packages: 0)),
    ('negative packages', _finalReview(timing, packages: -1)),
    ('price equal to original', _finalReview(timing, surplusPrice: 65000)),
  ]) {
    testWidgets('direct Step 4 rejects $reason without offering actions', (
      tester,
    ) async {
      expect(argument.validated, isNull);
      await _openFinalReview(tester, argument);
      final labels = lookupAppLocalizations(const Locale('id'));
      expect(find.text(labels.merchantReviewUnavailable), findsOneWidget);
      expect(find.text(labels.sellerStepFour), findsNothing);
      expect(find.text(labels.merchantFinalEdit), findsNothing);
      expect(find.text(labels.merchantOfferSaveDraft), findsNothing);
      expect(find.text(labels.merchantFinalPublish), findsNothing);
      expect(find.byType(PreviewThumbnail), findsNothing);
    });
  }

  testWidgets('direct Step 4 preserves an explicit empty allergen answer', (
    tester,
  ) async {
    final argument = _finalReview(
      timing,
      ingredients: const MerchantOfferIngredientsDraft(
        ingredients: 'Contoh bahan',
        allergens: {},
        reviewed: true,
      ),
    );
    expect(argument.validated, argument.offer);
    await _openFinalReview(tester, argument);
    final labels = lookupAppLocalizations(const Locale('id'));
    expect(find.text(labels.sellerStepFour), findsOneWidget);
    final none = find.text(labels.merchantIngredientsNone);
    await _show(tester, none);
    expect(none.hitTestable(), findsOneWidget);
    // Only the two optional entries are missing. An explicit empty selection
    // must be kept distinct from missing cross-contact or handling notes.
    final missing = find.text(labels.merchantReviewMissing);
    expect(missing, findsNWidgets(2));
    for (final label in [
      labels.merchantIngredientsCross,
      labels.sellerHandling,
    ]) {
      final row = find
          .ancestor(of: find.text(label), matching: find.byType(Row))
          .first;
      expect(find.descendant(of: row, matching: missing), findsOneWidget);
    }
    expect(find.text(labels.merchantFinalUnavailable), findsOneWidget);
    expect(find.text(labels.merchantFinalPublish), findsNothing);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, labels.merchantOfferSaveDraft),
          )
          .onPressed,
      isNotNull,
    );
  });

  for (final locale in const [
    Locale('id'),
    Locale('en'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    for (final width in [320.0, 360.0, 390.0, 412.0]) {
      for (final scale in [1.0, 1.6]) {
        testWidgets(
          'Step 4 wraps long answers at $width / $scale× in $locale',
          (tester) async {
            _viewport(tester, width, scale);
            final argument = _finalReview(timing);
            expect(argument.validated, isNotNull);
            await tester.pumpWidget(
              MaterialApp(
                theme: PanganKitaTheme.light,
                locale: locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: MerchantOfferReviewPage(
                  offer: argument.validated,
                  finalStep: true,
                ),
              ),
            );
            await tester.pumpAndSettle();
            final labels = lookupAppLocalizations(locale);
            expect(
              find.text(labels.sellerStepFour).hitTestable(),
              findsOneWidget,
            );
            for (final target in [
              find.text(argument.offer.name),
              find.textContaining(argument.offer.contents),
              find.textContaining(timing.customerNote),
              find.text(_longAnswers.ingredients),
              find.text(_longAnswers.specialNotes),
              find.textContaining(labels.merchantIngredientsCrossPossible),
            ]) {
              await _show(tester, target);
              expect(target.hitTestable(), findsOneWidget);
            }
            final save = find.widgetWithText(
              FilledButton,
              labels.merchantOfferSaveDraft,
            );
            expect(save.hitTestable(), findsOneWidget);
            expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
            expect(
              find.text(labels.merchantFinalUnavailable).hitTestable(),
              findsOneWidget,
            );
            expect(find.text(labels.merchantFinalPublish), findsNothing);
            expect(find.byType(FilledButton), findsOneWidget);
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }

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

const _longAnswers = MerchantOfferIngredientsDraft(
  ingredients: 'Tepung terigu, susu, telur, mentega, gula, ragi dan krim susu.',
  specialNotes:
      'Catatan contoh yang panjang untuk paket roti isi pilihan toko.',
  allergens: {
    MerchantOfferAllergen.wheat,
    MerchantOfferAllergen.milk,
    MerchantOfferAllergen.egg,
  },
  crossContact: MerchantOfferCrossContact.possible,
  reviewed: true,
);

MerchantOfferTimingDraft _finalTiming({int endHour = 20}) {
  final day = DateTime(2026, 12, 14);
  return MerchantOfferTimingDraft(
    preparedDay: day,
    preparedTime: const TimeOfDay(hour: 14, minute: 0),
    limitDay: day,
    limitTime: const TimeOfDay(hour: 21, minute: 0),
    pickupStart: const TimeOfDay(hour: 18, minute: 0),
    pickupEnd: TimeOfDay(hour: endHour, minute: 0),
    storage: MerchantOfferStorageExample.chilled,
    storeNote: 'Petunjuk contoh dari toko untuk paket yang dipilih.',
    customerNote: 'Catatan tambahan untuk pelanggan setelah mengambil paket.',
  );
}

MerchantFinalReview _finalReview(
  MerchantOfferTimingDraft? timing, {
  MerchantOfferIngredientsDraft? ingredients = _longAnswers,
  int packages = 3,
  int surplusPrice = 26000,
}) => MerchantFinalReview((
  name: 'Paket croissant mentega dan roti isi krim pilihan toko',
  category: 'Roti & kue',
  contents: 'Dua croissant mentega dan dua roti isi krim dalam satu kotak',
  originalPrice: 65000,
  surplusPrice: surplusPrice,
  packages: packages,
  alternatePhoto: false,
  timing: timing,
  ingredients: ingredients,
));

Future<void> _openFinalReview(
  WidgetTester tester,
  MerchantFinalReview argument,
) async {
  _viewport(tester, 390, 1);
  await _openHome(tester);
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<Object?>(
        AppRoutes.merchantOfferReviewPreview,
        arguments: argument,
      )
      .ignore();
  await tester.pumpAndSettle();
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
