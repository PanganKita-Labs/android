import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

const _timing = 'Lanjut ke waktu & penyimpanan';
const _ingredients = 'Lanjut ke bahan & alergen';
const _review = 'Tinjau penawaran';
const _confirmed = 'Saya sudah memeriksa informasi ini.';
const _newIngredients = 'Tepung terigu, susu dan ragi';
const _newNote = 'Contoh petunjuk baru';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  const confirmation = 'Harga, stok dan informasi makanan sudah benar.';
  const publish = 'Terbitkan penawaran';
  testWidgets('publishing requires handling and cross-contact declarations', (
    tester,
  ) async {
    final owner = await _openReview(tester);
    final before = owner.value;
    final session = DemoSession.of(
      tester.element(find.byType(MerchantOfferReviewPage)),
    );
    final initial = session.listings.length;
    await _tap(tester, find.text(confirmation));
    await _tap(tester, find.text(publish));
    expect(find.byType(MerchantOfferIngredientsPage), findsOneWidget);
    expect(
      find.text('Lengkapi petunjuk untuk pelanggan dan kontak silang.'),
      findsOneWidget,
    );
    expect(owner.value, same(before));
    expect(session.listings, hasLength(initial));
  });

  testWidgets(
    'publishing uses the reviewed snapshot and updates available stock',
    (tester) async {
      final owner = await _openReview(tester, complete: true);
      final session = DemoSession.of(
        tester.element(find.byType(MerchantOfferReviewPage)),
      );
      final id = session.nextListingId;
      final initial = session.listings.length;
      await _tap(tester, find.text(confirmation));
      await _tap(tester, find.text(publish));
      expect(session.listings, hasLength(initial + 1));
      final item = session.listingFor(id)!;
      expect(item.available, 2);
      expect(item.reserved, 0);
      expect(item.ingredients, _newIngredients);
      expect(item.handling, 'Simpan sesuai petunjuk toko.');
      expect(item.allergens, contains('Susu'));
      expect(item.contact, isNotEmpty);
      expect(item.food.priceRupiah, 15000);
      expect(owner.value, isNull);
      await _tap(tester, find.byTooltip('Tambah stok'));
      expect(session.listingFor(id)?.available, 3);
      expect(session.listingFor(id)?.reserved, 0);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(SurplusPage), findsOneWidget);
      expect(owner.value, isNull);
    },
  );

  testWidgets(
    'Step 4 shows the unsaved offer and Back never saves or publishes',
    (tester) async {
      final owner = await _openReview(tester);
      final prior = owner.value;
      expect(find.text('Langkah 4 dari 4 · Periksa kembali'), findsOneWidget);
      expect(find.text('Pratinjau pembeli'), findsOneWidget);
      expect(find.text('Roti contoh'), findsOneWidget);
      expect(find.text('Sisa 2 paket'), findsOneWidget);
      expect(find.text('Hemat 50%'), findsOneWidget);
      expect(find.text('Harga awal'), findsOneWidget);
      await _tap(tester, find.text('Ringkas'));
      expect(find.text('Harga awal'), findsNothing);
      await _tap(tester, find.text('Lihat detail'));
      expect(find.text('Harga awal'), findsOneWidget);
      expect(find.text('Waktu pembuatan'), findsOneWidget);
      expect(find.text('14 Des 2026 · 12.00 WIB'), findsOneWidget);
      expect(find.text('14 Des 2026 · 21.00 WIB'), findsOneWidget);
      expect(find.text('Penanganan khusus'), findsOneWidget);
      expect(find.text('Sisa 2 paket'), findsOneWidget);
      expect(find.text('Edit'), findsNWidgets(3));
      await _tap(tester, find.text('Ringkas'));
      expect(find.text('Harga awal'), findsNothing);
      expect(find.text('Lihat detail'), findsOneWidget);
      expect(owner.value, same(prior));
      expect(find.text('Gandum, Susu'), findsOneWidget);
      final timing = find.text('Dingin');
      await _tap(tester, timing);
      expect(
        find.textContaining('Waktu pembuatan: 14 Des 2026 · 12.00 WIB'),
        findsOneWidget,
      );
      expect(
        find.textContaining(
          'Batas konsumsi dari toko: 14 Des 2026 · 21.00 WIB',
        ),
        findsOneWidget,
      );
      await _tap(tester, timing);
      expect(find.textContaining('Waktu pembuatan:'), findsNothing);
      expect(find.text(_newIngredients), findsOneWidget);
      expect(find.textContaining(_newNote), findsOneWidget);
      final publish = find.widgetWithText(FilledButton, 'Terbitkan penawaran');
      expect(tester.widget<FilledButton>(publish).onPressed, isNull);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await _expectCurrentAnswers(tester);
      expect(owner.value, same(prior));
    },
  );

  testWidgets(
    'editing ingredients returns to the unsaved form until Save Draft',
    (tester) async {
      final owner = await _openReview(tester);
      final prior = owner.value;
      expect(find.text('Ringkas'), findsOneWidget);
      await _tap(tester, find.text('Edit').at(2));
      await _expectCurrentAnswers(tester);
      await _enter(tester, find.byType(TextFormField).last, 'Catatan tambahan');
      await _tap(tester, find.text(_confirmed));
      await _tap(tester, find.text(_review));
      expect(find.text('Catatan tambahan'), findsOneWidget);
      expect(owner.value, same(prior));
      await _tap(tester, find.text('Kembali ke draf'));
      _expectRoute(
        tester,
        MerchantOfferIngredientsPage,
        AppRoutes.merchantOfferIngredientsPreview,
      );
      final saved = owner.value;
      expect(saved, isNot(same(prior)));
      expect(saved?.details, prior?.details);
      expect(saved?.timing?.storeNote, _newNote);
      expect(saved?.ingredients?.ingredients, _newIngredients);
      expect(saved?.ingredients?.specialNotes, 'Catatan tambahan');
      expect(saved?.ingredients?.reviewed, isTrue);
      expect(saved?.ingredients?.allergens, {
        MerchantOfferAllergen.wheat,
        MerchantOfferAllergen.milk,
      });

      // A later edit returns answers to Timing without another implicit save.
      await _tap(tester, find.text(_review));
      await _tap(tester, find.text('Edit').at(1));
      _expectRoute(
        tester,
        MerchantOfferTimingPage,
        AppRoutes.merchantOfferTimingPreview,
      );
      expect(owner.value, same(saved));
      await _tap(tester, find.text(_ingredients));
      await _expectCurrentAnswers(tester);
      expect(find.text('Catatan tambahan'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(owner.value, same(saved));
    },
  );

  testWidgets('editing timing keeps the pending ingredients and confirmation', (
    tester,
  ) async {
    final owner = await _openReview(tester);
    final prior = owner.value;
    await _tap(tester, find.text('Edit').at(1));
    _expectRoute(
      tester,
      MerchantOfferTimingPage,
      AppRoutes.merchantOfferTimingPreview,
    );
    await _show(tester, find.text(_newNote));
    await _enter(tester, find.byType(TextFormField).first, 'Revisi waktu');
    await _tap(tester, find.text(_ingredients));
    await _expectCurrentAnswers(tester);
    await _tap(tester, find.text(_review));
    expect(find.textContaining('Revisi waktu'), findsOneWidget);
    expect(find.text(_newIngredients), findsOneWidget);
    expect(owner.value, same(prior));
  });

  testWidgets(
    'editing price keeps pending later steps and recalculates savings',
    (tester) async {
      final owner = await _openReview(tester);
      final prior = owner.value;
      await _tap(tester, find.text('Edit').first);
      _expectRoute(
        tester,
        MerchantOfferEditorPage,
        AppRoutes.merchantOfferEditorPreview,
      );
      await _enter(tester, find.byType(TextFormField).at(2), '12.000');
      await _tap(tester, find.text(_timing));
      await _show(tester, find.text(_newNote));
      await _tap(tester, find.text(_ingredients));
      await _expectCurrentAnswers(tester);
      await _tap(tester, find.text(_review));
      expect(find.text('Rp12.000'), findsNWidgets(2));
      expect(find.text('Hemat 60%'), findsOneWidget);
      expect(owner.value, same(prior));
    },
  );

  testWidgets(
    'changing the food keeps pending timing but clears declarations',
    (tester) async {
      final owner = await _openReview(tester);
      final prior = owner.value;
      await _tap(tester, find.text('Edit').first);
      await _enter(tester, find.byType(TextFormField).first, 'Nasi goreng');
      await _tap(tester, find.text(_timing));
      await _show(tester, find.text(_newNote));
      expect(find.text(_newNote), findsOneWidget);
      await _tap(tester, find.text(_ingredients));
      _expectRoute(
        tester,
        MerchantOfferIngredientsPage,
        AppRoutes.merchantOfferIngredientsPreview,
      );
      final field = tester.widget<TextFormField>(
        find.byType(TextFormField).first,
      );
      expect(field.controller?.text, isEmpty);
      final check = find.widgetWithText(CheckboxListTile, _confirmed);
      await _show(tester, check);
      expect(tester.widget<CheckboxListTile>(check).value, isFalse);
      await _tap(tester, find.text(_review));
      expect(find.text('Isi bahan utama terlebih dahulu.'), findsOneWidget);
      expect(find.byType(MerchantOfferReviewPage), findsNothing);
      expect(owner.value, same(prior));
    },
  );

  testWidgets('Step 1 Save keeps the latest schedule and same-food answers', (
    tester,
  ) async {
    final owner = await _openReview(tester);
    await _tap(tester, find.text('Edit').first);
    await _enter(tester, find.byType(TextFormField).at(2), '12.000');
    await _tap(tester, find.text('Simpan draf'));
    expect(owner.value?.details.surplusPrice, '12.000');
    expect(owner.value?.timing?.storeNote, _newNote);
    expect(owner.value?.ingredients?.ingredients, _newIngredients);
    expect(owner.value?.ingredients?.reviewed, isTrue);
  });

  testWidgets('missing artwork blocks Continue but allows a partial draft', (
    tester,
  ) async {
    final owner = await _freshEditor(tester);
    final prior = owner.value;
    await _tap(tester, find.text(_timing));
    expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
    expect(find.text('Belum memilih foto makanan'), findsOneWidget);
    expect(owner.value, same(prior));
    await _tap(tester, find.text('Simpan draf'));
    expect(owner.value?.details.name, 'Roti baru');
    expect(owner.value?.details.alternatePhoto, isNull);
    expect(owner.value?.timing, isNull);
    expect(owner.value?.ingredients, isNull);
  });

  testWidgets('Edit details after a later save ends fresh-draft mode', (
    tester,
  ) async {
    final owner = await _freshEditor(tester);
    final banner = find.textContaining('Draf baru. Simpan draf');
    expect(banner, findsOneWidget);
    await _tap(tester, find.text('Ubah foto'));
    await _tap(tester, find.text('Croissant isi krim'));
    await _tap(tester, find.text(_timing));
    final route = tester.element(find.text('Timing route'));
    final entry =
        ModalRoute.settingsOf(route)!.arguments! as MerchantOfferTimingEntry;
    expect(entry.startFresh, isTrue);
    expect(entry.owner, same(owner));

    // Simulate Step 4 Save, then a second visit with Edit details.
    final example = _draft();
    final revision = (
      details: entry.details,
      timing: example.timing!,
      ingredients: example.ingredients!,
    );
    owner.value = (
      details: revision.details,
      timing: revision.timing,
      ingredients: revision.ingredients,
      savedAt: DateTime(2026, 12, 15),
    );
    final saved = owner.value;
    Navigator.pop(route, revision);
    await tester.pumpAndSettle();
    expect(banner, findsNothing);
    expect(owner.value, same(saved));
    await _enter(tester, find.byType(TextFormField).first, 'Roti lain');
    await _tap(tester, find.text('Simpan draf'));
    expect(owner.value?.details.name, 'Roti lain');
    expect(owner.value?.timing, same(revision.timing));
    expect(owner.value?.ingredients, isNull);
  });
}

Future<ValueNotifier<MerchantOfferDraft?>> _freshEditor(
  WidgetTester tester,
) async {
  final owner = ValueNotifier<MerchantOfferDraft?>(_draft());
  addTearDown(owner.dispose);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('id'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: MerchantOfferEditorPage(draft: owner, startFresh: true),
      routes: {
        AppRoutes.merchantOfferTimingPreview: (_) =>
            const Scaffold(body: Text('Timing route')),
      },
    ),
  );
  await tester.pumpAndSettle();
  final fields = find.byType(TextFormField);
  await _enter(tester, fields.first, 'Roti baru');
  await _tap(tester, find.byType(DropdownButtonFormField<int>));
  await _tap(tester, find.text('Roti & kue').last);
  await _enter(tester, fields.at(1), '30.000');
  await _enter(tester, fields.at(2), '15.000');
  await _enter(tester, fields.last, 'Satu roti');
  return owner;
}

MerchantOfferDraft _draft({bool complete = false}) {
  final day = DateTime(2026, 12, 14);
  return (
    details: (
      name: 'Roti contoh',
      category: 0,
      originalPrice: '30.000',
      surplusPrice: '15.000',
      packages: 2,
      contents: 'Dua roti',
      alternatePhoto: false,
    ),
    timing: MerchantOfferTimingDraft(
      preparedDay: day,
      preparedTime: const TimeOfDay(hour: 12, minute: 0),
      limitDay: day,
      limitTime: const TimeOfDay(hour: 21, minute: 0),
      pickupStart: const TimeOfDay(hour: 18, minute: 0),
      pickupEnd: const TimeOfDay(hour: 20, minute: 0),
      storage: MerchantOfferStorageExample.chilled,
      customerNote: complete ? 'Simpan sesuai petunjuk toko.' : '',
    ),
    ingredients: MerchantOfferIngredientsDraft(
      crossContact: complete ? MerchantOfferCrossContact.possible : null,
      ingredients: 'Tepung terigu',
      allergens: const {MerchantOfferAllergen.wheat},
      reviewed: true,
    ),
    savedAt: day,
  );
}

Future<ValueNotifier<MerchantOfferDraft?>> _openReview(
  WidgetTester tester, {
  bool complete = false,
}) async {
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
  final prior = _draft(complete: complete);
  final owner = tester.widget<SurplusPage>(find.byType(SurplusPage)).offerDraft
    ..value = prior;
  await tester.pumpAndSettle();
  await _tap(tester, find.text('Tambah makanan'));
  await _tap(tester, find.text(_timing));
  await _enter(tester, find.byType(TextFormField).first, _newNote);
  await _tap(tester, find.text(_ingredients));
  await _enter(tester, find.byType(TextFormField).first, _newIngredients);
  await _tap(tester, find.widgetWithText(FilterChip, 'Susu'));
  await _tap(tester, find.text(_confirmed));
  await _tap(tester, find.text(_review));
  _expectRoute(
    tester,
    MerchantOfferReviewPage,
    AppRoutes.merchantOfferReviewPreview,
  );
  expect(find.text('Edit'), findsNWidgets(3));
  expect(owner.value, same(prior));
  return owner;
}

void _expectRoute(WidgetTester tester, Type page, String path) {
  expect(ModalRoute.of(tester.element(find.byType(page)))?.settings.name, path);
}

Future<void> _expectCurrentAnswers(WidgetTester tester) async {
  _expectRoute(
    tester,
    MerchantOfferIngredientsPage,
    AppRoutes.merchantOfferIngredientsPreview,
  );
  await _show(tester, find.text(_newIngredients));
  final milk = find.widgetWithText(FilterChip, 'Susu');
  expect(tester.widget<FilterChip>(milk).selected, isTrue);
  final check = find.widgetWithText(CheckboxListTile, _confirmed);
  await _show(tester, check);
  expect(tester.widget<CheckboxListTile>(check).value, isTrue);
}

Future<void> _enter(WidgetTester tester, Finder target, String text) async {
  await _show(tester, target);
  await tester.enterText(target, text);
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
