import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

const _entry = 'Lanjut ke waktu & penyimpanan';
const _next = 'Lanjut ke bahan & alergen';
const _save = 'Simpan draf';
const _saved = 'Detail dan waktu draf tersimpan.';
Finder _storeNote() => find.descendant(
  of: find.byWidgetPredicate(
    (widget) =>
        widget is Semantics && widget.properties.label == 'Catatan toko',
  ),
  matching: find.byType(TextFormField),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  test('the demo checks order and bounds without a real deadline', () {
    expect(
      const MerchantOfferTimingDraft().issue,
      MerchantOfferTimingIssue.incomplete,
    );
    expect(_example().issue, isNull);
    const two = TimeOfDay(hour: 14, minute: 0);
    const three = TimeOfDay(hour: 15, minute: 0);
    final day = DateTime(2026, 12, 14);
    final missingStorage = MerchantOfferTimingDraft(
      preparedDay: day,
      preparedTime: two,
      limitDay: day,
      limitTime: two,
      pickupStart: three,
      pickupEnd: two,
    );
    expect(missingStorage.issue, MerchantOfferTimingIssue.incomplete);
    expect(
      _example(limit: two, start: three, end: two).issue,
      MerchantOfferTimingIssue.limitOrder,
    );
    expect(
      _example(limit: three, start: three, end: three).issue,
      MerchantOfferTimingIssue.pickupOrder,
    );
    expect(
      _example(
        limitDay: DateTime(2026, 12, 15),
        limit: const TimeOfDay(hour: 0, minute: 0),
        start: two,
      ).issue,
      isNull,
    );
    expect(
      _example(limit: const TimeOfDay(hour: 12, minute: 0)).issue,
      MerchantOfferTimingIssue.limitOrder,
    );
    expect(
      _example(end: const TimeOfDay(hour: 17, minute: 0)).issue,
      MerchantOfferTimingIssue.pickupOrder,
    );
    expect(
      _example(end: const TimeOfDay(hour: 22, minute: 0)).issue,
      MerchantOfferTimingIssue.pickupBounds,
    );
  });

  test('pickup must end strictly before the limit, by even one minute', () {
    final before = _example(end: const TimeOfDay(hour: 20, minute: 59));
    final equal = _example(end: const TimeOfDay(hour: 21, minute: 0));
    final after = _example(end: const TimeOfDay(hour: 21, minute: 1));
    expect(before.issue, isNull);
    expect(before.pickupEndNotBeforeLimit, isFalse);
    for (final entry in [equal, after]) {
      expect(entry.issue, MerchantOfferTimingIssue.pickupBounds);
      expect(entry.pickupEndNotBeforeLimit, isTrue);
      expect(entry.pickupEndSuggestion, const TimeOfDay(hour: 20, minute: 0));
    }
  });

  test(
    'suggests only a strictly earlier valid pickup end for the same day',
    () {
      const late = TimeOfDay(hour: 22, minute: 0);
      const twenty = TimeOfDay(hour: 20, minute: 0);
      final invalid = _example(end: late);
      expect(invalid.pickupEndNotBeforeLimit, isTrue);
      expect(invalid.pickupEndSuggestion, twenty);
      expect(invalid.pickupEnd, late);
      expect(_example().pickupEndSuggestion, isNull);
      final equal = _example(end: const TimeOfDay(hour: 21, minute: 0));
      expect(equal.pickupEndSuggestion, twenty);
      expect(equal.pickupEnd, const TimeOfDay(hour: 21, minute: 0));
      expect(
        _example(
          end: late,
          start: const TimeOfDay(hour: 20, minute: 45),
        ).pickupEndSuggestion,
        const TimeOfDay(hour: 20, minute: 59),
      );
      expect(
        _example(
          end: late,
          start: const TimeOfDay(hour: 20, minute: 59),
        ).pickupEndSuggestion,
        isNull,
      );
      expect(
        _example(
          end: late,
          start: const TimeOfDay(hour: 13, minute: 0),
        ).pickupEndSuggestion,
        isNull,
      );
      expect(
        _example(
          end: late,
          limitDay: DateTime(2026, 12, 15),
        ).pickupEndSuggestion,
        isNull,
      );
      expect(const MerchantOfferTimingDraft().pickupEndSuggestion, isNull);
    },
  );

  test(
    'an over-limit pickup needs preparation and a start before suggesting',
    () {
      final day = DateTime(2026, 12, 14);
      final noPreparationTime = MerchantOfferTimingDraft(
        preparedDay: day,
        limitDay: day,
        limitTime: const TimeOfDay(hour: 21, minute: 0),
        pickupStart: const TimeOfDay(hour: 18, minute: 0),
        pickupEnd: const TimeOfDay(hour: 22, minute: 0),
      );
      final noPickupStart = MerchantOfferTimingDraft(
        preparedDay: day,
        preparedTime: const TimeOfDay(hour: 14, minute: 0),
        limitDay: day,
        limitTime: const TimeOfDay(hour: 21, minute: 0),
        pickupEnd: const TimeOfDay(hour: 22, minute: 0),
      );

      for (final timing in [noPreparationTime, noPickupStart]) {
        expect(timing.pickupEndNotBeforeLimit, isTrue);
        expect(timing.pickupEndSuggestion, isNull);
      }
    },
  );

  for (final locale in [
    const Locale('id'),
    const Locale('en'),
    const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    testWidgets('applies only pickup end at 320 px and 1.6x in $locale', (
      tester,
    ) async {
      _viewport(tester, 320);
      final original = _example(
        end: TimeOfDay(hour: locale.languageCode == 'id' ? 21 : 22, minute: 0),
      );
      final draft = _draft(original);
      addTearDown(draft.dispose);
      await _pumpTiming(tester, draft: draft, locale: locale, scale: 1.6);
      final page = tester.element(find.byType(MerchantOfferTimingPage));
      final labels = lookupAppLocalizations(locale);
      final material = MaterialLocalizations.of(page);
      final suggestedText = material.formatTimeOfDay(
        const TimeOfDay(hour: 20, minute: 0),
        alwaysUse24HourFormat: true,
      );
      final actionText = labels.merchantTimingUseSuggestedEnd(suggestedText);
      final action = find.widgetWithText(FilledButton, actionText);
      await _show(tester, find.text(labels.merchantTimingPickupStart));
      expect(find.text(labels.merchantTimingPickupStart), findsOneWidget);
      await _show(tester, find.text(labels.merchantTimingPickupEnd));
      expect(find.text(labels.merchantTimingPickupEnd), findsOneWidget);
      await _show(tester, find.text(labels.merchantTimingEndAfterLimit));
      expect(find.text(labels.merchantTimingEndAfterLimit), findsOneWidget);
      await _show(tester, action);
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getSize(action).height, greaterThanOrEqualTo(48));
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.text(labels.merchantTimingEndAfterLimit), findsNothing);
      expect(action, findsNothing);
      final replaced = find.byTooltip(labels.merchantTimingPickupEnd);
      if (replaced.evaluate().isEmpty) {
        await tester.scrollUntilVisible(
          replaced,
          -100,
          scrollable: find.byType(Scrollable).first,
        );
      }
      await _show(tester, replaced);
      expect(
        find.descendant(of: replaced, matching: find.text(suggestedText)),
        findsOneWidget,
      );
      expect(draft.value?.timing, same(original));
      await _tapText(tester, labels.merchantOfferSaveDraft);
      final saved = draft.value!.timing!;
      expect(saved.issue, isNull);
      expect(saved.pickupEnd, const TimeOfDay(hour: 20, minute: 0));
      expect(saved.pickupStart, original.pickupStart);
      expect(saved.preparedDay, original.preparedDay);
      expect(saved.preparedTime, original.preparedTime);
      expect(saved.limitDay, original.limitDay);
      expect(saved.limitTime, original.limitTime);
      expect(saved.storage, original.storage);
      expect(saved.storeNote, original.storeNote);
      expect(saved.customerNote, original.customerNote);
      expect(tester.takeException(), isNull);
    });
  }

  final labels = lookupAppLocalizations(const Locale('id'));
  for (final (name, invalid, error) in [
    (
      'limit',
      _example(limit: const TimeOfDay(hour: 12, minute: 0)),
      labels.merchantTimingLimitError,
    ),
    (
      'pickup order',
      _example(end: const TimeOfDay(hour: 17, minute: 0)),
      labels.merchantTimingPickupError,
    ),
    (
      'pickup bounds',
      _example(start: const TimeOfDay(hour: 13, minute: 0)),
      labels.merchantTimingBoundsError,
    ),
  ]) {
    testWidgets('invalid $name stays on Step 2 with inline feedback', (
      tester,
    ) async {
      _viewport(tester, 320);
      final draft = _draft(invalid);
      addTearDown(draft.dispose);
      await _pumpTiming(
        tester,
        draft: draft,
        scale: 1.6,
        allowIngredientsRoute: true,
      );
      expect(find.text(error), findsNothing);
      await _tapText(tester, _next);
      expect(find.text(error).hitTestable(), findsOneWidget);
      expect(find.text('ingredients route'), findsNothing);
      expect(draft.value?.timing, same(invalid));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets(
    'optional instructions use a hint and save only on explicit save',
    (tester) async {
      _viewport(tester, 320);
      final draft = _draft(_example());
      addTearDown(draft.dispose);
      await _pumpTiming(tester, draft: draft, scale: 1.6);
      final labels = lookupAppLocalizations(const Locale('id'));
      final field = find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.hintText == labels.merchantTimingCustomerNote,
      );
      await _show(tester, field);
      expect(find.text(labels.merchantTimingExampleInstructions), findsNothing);
      expect(find.text(labels.merchantTimingExampleConsume), findsNothing);
      expect(find.text(labels.merchantTimingExampleRefrigerate), findsNothing);
      expect(field.hitTestable(), findsOneWidget);
      expect(
        tester.widget<TextField>(field).controller?.text,
        'Catatan pembeli contoh',
      );
      await tester.enterText(field, '');
      await tester.pumpAndSettle();
      expect(find.text(labels.merchantTimingCustomerNote), findsOneWidget);
      const instructions = 'Sebutkan kode pesanan di kasir.';
      await tester.enterText(field, instructions);
      await tester.pumpAndSettle();
      expect(draft.value?.timing?.customerNote, 'Catatan pembeli contoh');
      await _tapText(tester, _save);
      expect(draft.value?.timing?.customerNote, instructions);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('shows the error without a suggestion if no earlier time fits', (
    tester,
  ) async {
    final draft = _draft(
      _example(
        end: const TimeOfDay(hour: 22, minute: 0),
        start: const TimeOfDay(hour: 20, minute: 59),
      ),
    );
    addTearDown(draft.dispose);
    await _pumpTiming(tester, draft: draft);
    final labels = lookupAppLocalizations(const Locale('id'));
    await _show(tester, find.text(labels.merchantTimingEndAfterLimit));
    expect(find.text(labels.merchantTimingEndAfterLimit), findsOneWidget);
    expect(find.byIcon(Icons.lightbulb_outline), findsNothing);
  });

  testWidgets('fresh editor isolates previous timing until explicitly saved', (
    tester,
  ) async {
    _viewport(tester, 390);
    final saved = _example();
    final draft = _draft(saved);
    addTearDown(draft.dispose);
    await _pumpTiming(tester, draft: draft, startFresh: true);
    final customer = find.byType(TextFormField).last;
    await _show(tester, customer);
    expect(tester.widget<TextFormField>(customer).controller?.text, isEmpty);
    expect(draft.value?.timing, same(saved));
    await _tapText(tester, _save);
    expect(draft.value?.timing?.pickupEnd, isNull);
    expect(draft.value?.timing?.customerNote, isEmpty);
  });

  testWidgets('Step 2 explicitly saves the edited Step 1 and note together', (
    tester,
  ) async {
    _viewport(tester, 390);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();

    await openMerchantDashboard(tester);
    await _tapText(tester, 'Tambah makanan');
    final title = find.byType(TextFormField).first;
    await _show(tester, title);
    await tester.enterText(title, 'Nama lama contoh');
    await _tapText(tester, _save);
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
    await _show(tester, title);
    await tester.enterText(title, 'Perubahan dibatalkan');
    await _tapText(tester, _entry);
    await _backFrom(tester, MerchantOfferTimingPage);
    await _backFrom(tester, MerchantOfferEditorPage);
    await _tapText(tester, 'Tambah makanan');
    expect(find.text('Nama lama contoh'), findsOneWidget);
    await _show(tester, title);
    await tester.enterText(title, 'Nama penawaran contoh');
    await _tapText(tester, _entry);
    final timing = find.byType(MerchantOfferTimingPage);
    expect(timing, findsOneWidget);
    expect(
      ModalRoute.of(tester.element(timing))?.settings.name,
      AppRoutes.merchantOfferTimingPreview,
    );
    expect(find.text(_saved), findsNothing);

    final note = find.byType(TextFormField).first;
    await _show(tester, note);
    await tester.enterText(note, 'Catatan simulasi sesi');
    await _tapText(tester, _save);
    expect(find.text(_saved), findsOneWidget);
    await _backFrom(tester, MerchantOfferTimingPage);
    expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
    expect(find.text('Nama penawaran contoh'), findsOneWidget);
    await _tapText(tester, _entry);
    await _show(tester, find.text('Catatan simulasi sesi'));
    expect(find.text(_saved), findsOneWidget);
    await _backFrom(tester, MerchantOfferTimingPage);
    await _backFrom(tester, MerchantOfferEditorPage);
    await _tapText(tester, 'Pesanan');
    await _tapText(tester, 'Surplus');
    await _tapText(tester, 'Tambah makanan');
    expect(find.text('Nama penawaran contoh'), findsOneWidget);
    await _tapText(tester, _entry);
    await _show(tester, find.text('Catatan simulasi sesi'));
    expect(find.text(_saved), findsOneWidget);
  });

  for (final hasWrongOwner in [false, true]) {
    testWidgets(
      'unowned timing route cannot save (wrong owner: $hasWrongOwner)',
      (tester) async {
        _viewport(tester, 390);
        final rogue = _draft(_example());
        final original = rogue.value;
        addTearDown(rogue.dispose);
        await tester.pumpWidget(const PanganKitaApp());
        await tester.pump(const Duration(seconds: 2));
        await tester.pumpAndSettle();
        tester
            .state<NavigatorState>(find.byType(Navigator))
            .pushNamed<void>(
              AppRoutes.merchantOfferTimingPreview,
              arguments: hasWrongOwner
                  ? (
                      owner: rogue,
                      details: _details,
                      resume: null,
                      startFresh: false,
                    )
                  : null,
            )
            .ignore();
        await tester.pumpAndSettle();
        final page = find.byType(MerchantOfferTimingPage);
        expect(tester.widget<MerchantOfferTimingPage>(page).entry, isNull);
        final note = find.byType(TextFormField).first;
        await _show(tester, note);
        await tester.enterText(note, 'Tidak ada pemilik draf');
        await _tapText(tester, _save);
        expect(
          find.text('Draf tidak bisa disimpan dari halaman ini.'),
          findsOneWidget,
        );
        expect(find.text(_saved), findsNothing);
        expect(rogue.value, same(original));
      },
    );
  }

  testWidgets('all timing fields must be set before entering Step 3', (
    tester,
  ) async {
    await _pumpTiming(tester);
    await _tapText(tester, _next);
    expect(
      find.text('Lengkapi tanggal, waktu, dan pilihan penyimpanan.'),
      findsOneWidget,
    );
    expect(find.text('Buka kembali draf dari Surplus.'), findsNothing);
  });

  testWidgets('valid timing with a detached owner points back to the draft', (
    tester,
  ) async {
    final data = _draft(_example());
    addTearDown(data.dispose);
    final prior = data.value;
    await _pumpTiming(tester, draft: data);
    await _pumpTiming(tester);
    await _tapText(tester, _next);
    expect(find.text('Buka kembali draf dari Surplus.'), findsOneWidget);
    expect(data.value, same(prior));
  });

  testWidgets('valid example opens Step 3 without saving on Continue', (
    tester,
  ) async {
    final data = _draft(_example());
    addTearDown(data.dispose);
    final prior = data.value;
    await _pumpTiming(tester, draft: data, allowIngredientsRoute: true);
    await _tapText(tester, _next);
    expect(find.text('ingredients route'), findsOneWidget);
    expect(data.value, same(prior));
    final route = tester.element(find.text('ingredients route'));
    final args =
        ModalRoute.settingsOf(route)!.arguments!
            as MerchantOfferIngredientsEntry;
    expect(args.owner, same(data));
    expect(args.details, _details);

    // Dismiss the route after the awaiting page has been disposed.
    final timing = tester.element(
      find.byType(MerchantOfferTimingPage, skipOffstage: false),
    );
    final navigator = Navigator.of(route)..removeRoute(ModalRoute.of(timing)!);
    await tester.pumpAndSettle();
    expect(
      find.byType(MerchantOfferTimingPage, skipOffstage: false),
      findsNothing,
    );
    navigator
        .pushReplacement<void, void>(
          MaterialPageRoute<void>(builder: (_) => const Scaffold()),
        )
        .ignore();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(data.value, same(prior));
  });

  testWidgets('uses the calendar and clock dialogs for example inputs', (
    tester,
  ) async {
    await _pumpTiming(tester);
    final calendar = find.byTooltip('Tanggal dibuat');
    await _show(tester, calendar);
    await tester.tap(calendar);
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();

    final clock = find.byTooltip('Jam dibuat');
    await _show(tester, clock);
    await tester.tap(clock);
    await tester.pumpAndSettle();
    expect(find.byType(TimePickerDialog), findsOneWidget);
  });

  for (final (width, scale) in [(390.0, 1.0), (320.0, 1.6)]) {
    testWidgets('storage labels stay clear at $width / $scale×', (
      tester,
    ) async {
      _viewport(tester, width);
      final draft = _draft(_example());
      addTearDown(draft.dispose);
      await _pumpTiming(tester, draft: draft, scale: scale);
      final copy = lookupAppLocalizations(const Locale('id'));
      final heading = find.text(copy.merchantTimingStorage);
      final field = find.byType(
        DropdownButtonFormField<MerchantOfferStorageExample>,
      );
      final note = _storeNote();
      final examples = find.text(copy.sellerInstructions);
      await _show(tester, heading);
      expect(
        tester.getRect(field).top - tester.getRect(heading).bottom,
        greaterThanOrEqualTo(12),
      );
      expect(find.text(copy.merchantTimingStorageSelect), findsNothing);
      expect(
        find.text(copy.merchantTimingChilled).hitTestable(),
        findsOneWidget,
      );
      await _show(tester, note);
      expect(
        tester.getRect(note).top - tester.getRect(field).bottom,
        greaterThanOrEqualTo(24),
      );
      expect(
        tester.getRect(examples).top - tester.getRect(note).bottom,
        greaterThanOrEqualTo(24),
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('storage still prompts for a condition before selection', (
    tester,
  ) async {
    _viewport(tester, 390);
    await _pumpTiming(tester);
    final prompt = find.text('Pilih kondisi');
    await _show(tester, prompt);
    final field = find.byType(
      DropdownButtonFormField<MerchantOfferStorageExample>,
    );
    expect(field.hitTestable(), findsOneWidget);
    expect(tester.getRect(field).contains(tester.getCenter(prompt)), isTrue);
    await tester.tap(field);
    await tester.pumpAndSettle();
    await _tapText(tester, 'Dingin');
    expect(prompt, findsNothing);
    expect(find.text('Dingin').hitTestable(), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('timing fits $width at 1.6× with keyboard insets', (
      tester,
    ) async {
      _viewport(tester, width);
      addTearDown(tester.view.resetViewInsets);
      await _pumpTiming(tester, scale: 1.6);
      final note = _storeNote();
      await _show(tester, note);
      await tester.tap(note);
      tester.view.viewInsets = const FakeViewPadding(bottom: 280);
      await tester.pumpAndSettle();
      expect(find.text(_next), findsNothing);
      await _show(tester, note);
      final decorator = find.descendant(
        of: note,
        matching: find.byType(InputDecorator),
      );
      expect(
        tester
            .widget<InputDecorator>(decorator)
            .decoration
            .floatingLabelBehavior,
        FloatingLabelBehavior.always,
      );
      await tester.enterText(note, 'Isian waktu contoh');
      expect(find.text('Isian waktu contoh'), findsOneWidget);
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      final button = find.widgetWithText(FilledButton, _next);
      expect(button.hitTestable(), findsOneWidget);
      expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, action) in [
    (
      const Locale('en'),
      'Timing & storage',
      'Continue to ingredients & allergens',
    ),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '时间与储存',
      '继续填写食材与过敏原',
    ),
  ]) {
    testWidgets('localizes merchant timing in $locale', (tester) async {
      await _pumpTiming(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      expect(find.widgetWithText(FilledButton, action), findsOneWidget);
    });
  }
}

const MerchantOfferDetails _details = (
  name: 'Offer example',
  category: 0,
  originalPrice: '30000',
  surplusPrice: '15000',
  packages: 1,
  contents: 'Sample',
  alternatePhoto: false,
);

ValueNotifier<MerchantOfferDraft?> _draft(MerchantOfferTimingDraft value) =>
    ValueNotifier((
      details: _details,
      timing: value,
      ingredients: null,
      savedAt: DateTime(2026),
    ));

MerchantOfferTimingDraft _example({
  TimeOfDay limit = const TimeOfDay(hour: 21, minute: 0),
  TimeOfDay end = const TimeOfDay(hour: 20, minute: 0),
  TimeOfDay start = const TimeOfDay(hour: 18, minute: 0),
  DateTime? limitDay,
}) => MerchantOfferTimingDraft(
  preparedDay: DateTime(2026, 12, 14),
  preparedTime: const TimeOfDay(hour: 14, minute: 0),
  limitDay: limitDay ?? DateTime(2026, 12, 14),
  limitTime: limit,
  pickupStart: start,
  pickupEnd: end,
  storage: MerchantOfferStorageExample.chilled,
  storeNote: 'Catatan toko contoh',
  customerNote: 'Catatan pembeli contoh',
);

void _viewport(WidgetTester tester, double width) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 844);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}

Future<void> _pumpTiming(
  WidgetTester tester, {
  bool startFresh = false,
  ValueNotifier<MerchantOfferDraft?>? draft,
  Locale locale = const Locale('id'),
  double scale = 1,
  bool allowIngredientsRoute = false,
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
    routes: {
      if (allowIngredientsRoute)
        AppRoutes.merchantOfferIngredientsPreview: (_) =>
            const Scaffold(body: Text('ingredients route')),
    },
    home: MerchantOfferTimingPage(
      entry: draft == null
          ? null
          : (
              owner: draft,
              details: _details,
              resume: null,
              startFresh: startFresh,
            ),
    ),
  ),
);

Future<void> _backFrom(WidgetTester tester, Type page) async {
  await tester.tap(
    find.descendant(of: find.byType(page), matching: find.byType(BackButton)),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String text) async {
  final target = find.text(text);
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      180,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}
