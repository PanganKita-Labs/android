import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

const _editor = 'Tambah makanan';
const _timing = 'Lanjut ke waktu & penyimpanan';
const _ingredients = 'Lanjut ke bahan & alergen';
const _save = 'Simpan draf';
const _confirmed = 'Saya sudah memeriksa informasi ini.';
const _sample = MerchantOfferIngredientsDraft(
  ingredients: 'Tepung terigu, susu',
  allergens: {MerchantOfferAllergen.wheat, MerchantOfferAllergen.milk},
  crossContact: MerchantOfferCrossContact.possible,
  reviewed: true,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  test('ingredient declarations belong to the food description', () {
    final saved = _draft();
    expect(matchingIngredients(null, saved.details), isNull);
    expect(matchingIngredients(saved, _details(packages: 4)), same(_sample));
    expect(
      matchingIngredients(saved, _details(price: '10.000')),
      same(_sample),
    );
    expect(matchingIngredients(saved, _details(contents: 'Satu roti')), isNull);
    expect(matchingIngredients(saved, _details(category: 1)), isNull);
    expect(
      matchingIngredients(saved, _details(name: ' Roti susu ', packages: 3)),
      same(_sample),
    );
  });

  testWidgets('editor review uses only the ingredients for this food', (
    tester,
  ) async {
    final owner = await _openDraft(tester);
    final prior = owner.value;
    final review = find.byType(MerchantOfferReviewPage);
    await _tap(tester, 'Tinjau draf');
    expect(
      tester.widget<MerchantOfferReviewPage>(review).offer?.ingredients,
      same(_sample),
    );
    await _tap(tester, 'Kembali ke draf');
    await _edit(tester, find.byType(TextFormField).last, 'Roti dan kacang');
    await _tap(tester, 'Tinjau draf');
    expect(tester.widget<MerchantOfferReviewPage>(review).offer, isNotNull);
    expect(
      tester.widget<MerchantOfferReviewPage>(review).offer?.ingredients,
      isNull,
    );
    expect(owner.value, same(prior));
  });

  testWidgets('canceling a food change restores the original confirmation', (
    tester,
  ) async {
    final owner = await _openDraft(tester);
    final saved = owner.value;
    await _edit(tester, find.byType(TextFormField).first, 'Nasi goreng');
    await _tap(tester, _timing);
    await _tap(tester, _ingredients);
    await _expectIngredients(tester, restored: false);
    expect(owner.value, same(saved));

    for (var step = 3; step > 0; step--) {
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
    }
    expect(owner.value, same(saved));
    await _tap(tester, _editor);
    await _tap(tester, _timing);
    await _tap(tester, _ingredients);
    await _expectIngredients(tester, restored: true);
    expect(owner.value, same(saved));
  });

  testWidgets('saving a new food name in the editor clears old allergens', (
    tester,
  ) async {
    final owner = await _openDraft(tester);
    await _edit(tester, find.byType(TextFormField).first, 'Nasi goreng');
    await _tap(tester, _save);
    expect(owner.value?.details.name, 'Nasi goreng');
    expect(owner.value?.ingredients, isNull);
    await _tap(tester, _timing);
    await _tap(tester, _ingredients);
    await _expectIngredients(tester, restored: false);
  });

  testWidgets('saving new package contents in timing clears old allergens', (
    tester,
  ) async {
    final owner = await _openDraft(tester);
    await _edit(tester, find.byType(TextFormField).last, 'Roti dan kacang');
    await _tap(tester, _timing);
    await _tap(tester, _save);
    expect(owner.value?.details.contents, 'Roti dan kacang');
    expect(owner.value?.ingredients, isNull);
    await _tap(tester, _ingredients);
    await _expectIngredients(tester, restored: false);
  });

  testWidgets('saving unchanged details and timing keeps the declaration', (
    tester,
  ) async {
    final owner = await _openDraft(tester);
    await _tap(tester, _save);
    await _tap(tester, _timing);
    await _tap(tester, _save);
    await _tap(tester, _ingredients);
    await _expectIngredients(tester, restored: true);
    expect(owner.value?.ingredients, same(_sample));
  });
}

MerchantOfferDetails _details({
  String name = 'Roti susu',
  int category = 0,
  int packages = 2,
  String price = '15.000',
  String contents = 'Dua roti susu',
}) => (
  name: name,
  category: category,
  originalPrice: '30.000',
  surplusPrice: price,
  packages: packages,
  contents: contents,
  alternatePhoto: false,
);

MerchantOfferDraft _draft() {
  final day = DateTime(2026, 12, 14);
  return (
    details: _details(),
    timing: MerchantOfferTimingDraft(
      preparedDay: day,
      preparedTime: const TimeOfDay(hour: 12, minute: 0),
      limitDay: day,
      limitTime: const TimeOfDay(hour: 21, minute: 0),
      pickupStart: const TimeOfDay(hour: 18, minute: 0),
      pickupEnd: const TimeOfDay(hour: 20, minute: 0),
      storage: MerchantOfferStorageExample.chilled,
    ),
    ingredients: _sample,
    savedAt: day,
  );
}

Future<ValueNotifier<MerchantOfferDraft?>> _openDraft(
  WidgetTester tester,
) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await openMerchantDashboard(tester);
  final owner = tester.widget<SurplusPage>(find.byType(SurplusPage)).offerDraft
    ..value = _draft();
  await tester.pumpAndSettle();
  await _tap(tester, _editor);
  return owner;
}

Future<void> _expectIngredients(
  WidgetTester tester, {
  required bool restored,
}) async {
  expect(find.byType(MerchantOfferIngredientsPage), findsOneWidget);
  final field = tester.widget<TextFormField>(find.byType(TextFormField).first);
  expect(field.controller?.text, restored ? _sample.ingredients : '');
  final check = find.widgetWithText(CheckboxListTile, _confirmed);
  await _show(tester, check);
  expect(tester.widget<CheckboxListTile>(check).value, restored);
}

Future<void> _edit(WidgetTester tester, Finder field, String value) async {
  await _show(tester, field);
  await tester.enterText(field, value);
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  final target = find.text(label);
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
