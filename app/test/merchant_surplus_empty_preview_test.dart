import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import 'helpers/font_test_utils.dart';

const _menu = 'Opsi pratinjau toko';
const _entry = 'Simulasi surplus kosong';
const _title = 'Belum ada penawaran aktif';
const _add = 'Tambah makanan';
const _resume = 'Lanjutkan draf tersimpan (1 draf)';
const _save = 'Simpan draf';
const _sample = 'Croissant isi krim';
const _noDraft = 'Belum ada draf tersimpan di sesi pratinjau ini.';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('merchant empty preview does not change the normal sample list', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _openMerchantFromHome(tester);
    expect(find.text(_sample), findsOneWidget);
    expect(find.text(_title), findsNothing);

    await _openEmpty(tester);
    expect(find.text(_title), findsOneWidget);
    expect(find.text(_sample), findsNothing);
    expect(find.byKey(const ValueKey('empty-offer-tray')), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    final page = find.byType(SurplusPage);
    expect(
      ModalRoute.of(tester.element(page))?.settings.name,
      AppRoutes.merchantSurplusPreview,
    );

    await _reveal(tester, find.text(_noDraft));
    expect(find.text(_noDraft), findsOneWidget);
    expect(find.text(_resume), findsNothing);
    final draftTab = find.widgetWithText(TextButton, 'Draf');
    await _reveal(tester, draftTab);
    expect(tester.widget<TextButton>(draftTab).onPressed, isNull);

    await _tap(tester, find.widgetWithText(FilledButton, _add));
    _expectBlankEditor(tester);
    await _setName(tester, 'Belum menyimpan contoh');
    await _editorBack(tester);
    await _reveal(tester, find.text(_noDraft));
    expect(find.text(_resume), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(_title), findsNothing);
    expect(find.text(_sample), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SurplusPage), findsNothing);
    expect(find.text('Lihat pratinjau untuk toko'), findsOneWidget);
  });

  testWidgets('blank Editor cancels safely and replaces only on Save', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _openMerchantFromHome(tester);
    await _tap(tester, find.text(_add));
    await _setName(tester, 'Draf simulasi tersimpan');
    await _tap(tester, find.text(_save));
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );
    await _editorBack(tester);
    await _openEmpty(tester);
    final saved = find.widgetWithText(OutlinedButton, _resume);
    await _reveal(tester, saved);
    expect(saved.hitTestable(), findsOneWidget);
    expect(find.text(_noDraft), findsNothing);

    await _tap(tester, find.widgetWithText(FilledButton, _add));
    final editor = find.byType(MerchantOfferEditorPage);
    expect(
      ModalRoute.of(tester.element(editor))?.settings.name,
      AppRoutes.merchantOfferEditorPreview,
    );
    _expectBlankEditor(tester);
    final labels = lookupAppLocalizations(const Locale('id'));
    expect(find.text(labels.merchantEmptyEditorFresh), findsOneWidget);
    expect(find.textContaining('Draf tersimpan untuk sesi ini'), findsNothing);
    await _setName(tester, 'Isian baru tanpa simpan');
    await _editorBack(tester);

    await _tap(tester, saved);
    await _reveal(tester, find.text('Draf simulasi tersimpan'));
    expect(find.text('Draf simulasi tersimpan'), findsOneWidget);
    expect(find.text('Isian baru tanpa simpan'), findsNothing);
    expect(find.text('30.000'), findsOneWidget);
    expect(
      tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
      PreviewPhoto.croissant,
    );
    await _editorBack(tester);

    await _tap(tester, find.widgetWithText(FilledButton, _add));
    _expectBlankEditor(tester);
    await _setName(tester, 'Draf baru disimpan dengan sengaja');
    await _tap(tester, find.text(_save));
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );
    expect(find.text(labels.merchantEmptyEditorFresh), findsNothing);
    await _setName(tester, 'Perubahan belum disimpan');
    expect(find.text(labels.merchantEmptyEditorFresh), findsNothing);
    await _editorBack(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await _tap(tester, find.text(labels.merchantSurplusDraftTab));
    expect(find.byIcon(Icons.description_outlined), findsOneWidget);
    await _tap(tester, saved);
    await _reveal(tester, find.text('Draf baru disimpan dengan sengaja'));
    expect(find.text('Draf baru disimpan dengan sengaja'), findsOneWidget);
    expect(find.text('Draf simulasi tersimpan'), findsNothing);
    expect(
      tester
          .widget<DropdownButtonFormField<int>>(
            find.byType(DropdownButtonFormField<int>),
          )
          .initialValue,
      isNull,
    );
    expect(
      tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
      isNull,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('foreign fresh owner cannot save or report success', (
    tester,
  ) async {
    _setViewport(tester, 390);
    final foreign = ValueNotifier<MerchantOfferDraft?>(null);
    addTearDown(foreign.dispose);
    await _openMerchantFromHome(tester);
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(
          AppRoutes.merchantOfferEditorPreview,
          arguments: (owner: foreign, startFresh: true),
        )
        .ignore();
    await tester.pumpAndSettle();
    await _tap(tester, find.text(_save));
    final labels = lookupAppLocalizations(const Locale('id'));
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text(labels.merchantOfferSaveUnavailable),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('Draf tersimpan untuk sesi ini'), findsNothing);
    expect(foreign.value, isNull);
  });

  testWidgets('closed tab returns to the normal Surplus closed view', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _pump(tester);
    await _openEmpty(tester);

    await _tap(tester, find.widgetWithText(TextButton, 'Ditutup'));
    expect(find.text(_title), findsNothing);
    final closed = find.text(
      lookupAppLocalizations(const Locale('id')).merchantCopyClosedSample,
    );
    await _reveal(tester, closed);
    expect(closed, findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('empty merchant preview fits $width at 1.6× text', (
      tester,
    ) async {
      _setViewport(tester, width);
      await _pump(tester, scale: 1.6);
      await _openEmpty(tester);

      final heading = tester.renderObject<RenderParagraph>(
        find.text('Kelola surplus'),
      );
      expect(heading.didExceedMaxLines, isFalse);
      final add = find.widgetWithText(FilledButton, _add);
      await _reveal(tester, add);
      expect(add.hitTestable(), findsOneWidget);
      expect(tester.getSize(add).height, greaterThanOrEqualTo(48));
      await _reveal(tester, find.text(_noDraft));
      expect(
        tester
            .renderObject<RenderParagraph>(find.text(_noDraft))
            .didExceedMaxLines,
        isFalse,
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final locale in [
    const Locale('en'),
    const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    testWidgets('empty merchant preview localizes to $locale', (tester) async {
      final labels = lookupAppLocalizations(locale);
      await _pump(tester, locale: locale);
      await _tap(tester, find.byTooltip(labels.merchantEmptyMenu));
      await _tap(tester, find.text(labels.merchantEmptyEntry));
      expect(find.text(labels.merchantEmptyTitle), findsOneWidget);
      expect(find.text(labels.merchantSurplusNav), findsOneWidget);
      final add = find.widgetWithText(FilledButton, labels.merchantEmptyAdd);
      await _reveal(tester, add);
      expect(add.hitTestable(), findsOneWidget);
    });
  }
}

void _expectBlankEditor(WidgetTester tester) {
  final fields = tester.widgetList<TextFormField>(find.byType(TextFormField));
  expect(fields.map((field) => field.controller?.text), everyElement(isEmpty));
  expect(fields.length, 4);
  expect(find.text('1'), findsOneWidget);
  expect(find.text('3'), findsNothing);
  expect(
    tester
        .widget<DropdownButtonFormField<int>>(
          find.byType(DropdownButtonFormField<int>),
        )
        .initialValue,
    isNull,
  );
  expect(
    tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
    isNull,
  );
}

Future<void> _openMerchantFromHome(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await _tap(tester, find.text('Lihat pratinjau untuk toko'));
}

Future<void> _openEmpty(WidgetTester tester) async {
  await _tap(tester, find.byTooltip(_menu));
  await _tap(tester, find.text(_entry));
}

Future<void> _setName(WidgetTester tester, String name) async {
  final field = find.byType(TextFormField).first;
  await _reveal(tester, field);
  await tester.enterText(field, name);
  await tester.pumpAndSettle();
}

Future<void> _editorBack(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

void _setViewport(WidgetTester tester, double width) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 830);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}

Future<void> _pump(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
}) async {
  final copyDraft = ValueNotifier<MerchantOfferCopyDraft?>(null);
  addTearDown(copyDraft.dispose);
  final draft = ValueNotifier<MerchantOfferDraft?>(null);
  addTearDown(draft.dispose);
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      theme: PanganKitaTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child ?? const SizedBox.shrink(),
      ),
      home: SurplusPage(offerDraft: draft, copyDraft: copyDraft),
    ),
  );
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  await _reveal(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _reveal(WidgetTester tester, Finder target) async {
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
