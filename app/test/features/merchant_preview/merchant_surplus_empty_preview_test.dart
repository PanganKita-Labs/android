import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' as surplus;

const _menu = 'Opsi toko';
const _entry = 'Surplus kosong';
const _title = 'Belum ada penawaran aktif';
const _add = 'Tambah makanan';
const _resume = 'Lanjutkan draf (1)';
const _save = 'Simpan draf';
const _sample = 'Croissant isi krim';
const _noDraft = 'Belum ada draf tersimpan.';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('merchant empty preview does not change the normal sample list', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.openMerchantFromHome(tester);
    expect(find.text(_sample), findsOneWidget);
    expect(find.text(_title), findsNothing);

    tester.widget<SurplusPage>(find.byType(SurplusPage)).offerDraft.value =
        null;
    await _openEmpty(tester);
    expect(find.text(_title), findsOneWidget);
    expect(find.text(_sample), findsNothing);
    expect(find.byKey(const ValueKey('empty-offer-tray')), findsOneWidget);
    final active = find
        .ancestor(of: find.text('Aktif'), matching: find.byType(DecoratedBox))
        .first;
    final style =
        tester.widget<DecoratedBox>(active).decoration as BoxDecoration;
    expect(style.color, isNotNull);
    expect((style.border! as Border).bottom.width, 3);
    expect(find.byType(Divider), findsNothing);
    expect(find.byType(Image), findsNothing);
    final page = find.byType(SurplusPage);
    expect(
      ModalRoute.of(tester.element(page))?.settings.name,
      AppRoutes.merchantSurplusPreview,
    );

    await surplus.reveal(tester, find.text(_noDraft));
    expect(find.text(_noDraft), findsOneWidget);
    expect(find.text(_resume), findsNothing);
    final draftTab = find.widgetWithText(TextButton, 'Draf');
    await surplus.reveal(tester, draftTab);
    expect(tester.widget<TextButton>(draftTab).onPressed, isNull);

    await surplus.tap(tester, find.widgetWithText(FilledButton, _add));
    _expectBlankEditor(tester);
    await _setName(tester, 'Belum menyimpan contoh');
    await _editorBack(tester);
    await surplus.reveal(tester, find.text(_noDraft));
    expect(find.text(_resume), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(_title), findsNothing);
    expect(find.text(_sample), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SurplusPage), findsNothing);
    expect(find.text('Lihat pratinjau untuk toko'), findsNothing);
  });

  testWidgets('blank Editor cancels safely and replaces only on Save', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.openMerchantFromHome(tester);
    await surplus.tap(tester, find.text(_add));
    await _setName(tester, 'Draf simulasi tersimpan');
    await surplus.tap(tester, find.text(_save));
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
    await _editorBack(tester);
    await _openEmpty(tester);
    final saved = find.widgetWithText(OutlinedButton, _resume);
    await surplus.reveal(tester, saved);
    expect(saved.hitTestable(), findsOneWidget);
    expect(find.text(_noDraft), findsNothing);

    await surplus.tap(tester, find.widgetWithText(FilledButton, _add));
    final editor = find.byType(MerchantOfferEditorPage);
    expect(
      ModalRoute.of(tester.element(editor))?.settings.name,
      AppRoutes.merchantOfferEditorPreview,
    );
    _expectBlankEditor(tester);
    final labels = lookupAppLocalizations(const Locale('id'));
    expect(find.text(labels.merchantEmptyEditorFresh), findsOneWidget);
    expect(find.textContaining('Draf tersimpan'), findsNothing);
    await _setName(tester, 'Isian baru tanpa simpan');
    await _editorBack(tester);

    await surplus.tap(tester, saved);
    await surplus.reveal(tester, find.text('Draf simulasi tersimpan'));
    expect(find.text('Draf simulasi tersimpan'), findsOneWidget);
    expect(find.text('Isian baru tanpa simpan'), findsNothing);
    expect(find.text('30.000'), findsOneWidget);
    expect(
      tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
      PreviewPhoto.croissant,
    );
    await _editorBack(tester);

    await surplus.tap(tester, find.widgetWithText(FilledButton, _add));
    _expectBlankEditor(tester);
    await _setName(tester, 'Draf baru disimpan dengan sengaja');
    await surplus.tap(tester, find.text(_save));
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
    expect(find.text(labels.merchantEmptyEditorFresh), findsNothing);
    await _setName(tester, 'Perubahan belum disimpan');
    expect(find.text(labels.merchantEmptyEditorFresh), findsNothing);
    await _editorBack(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await surplus.tap(tester, find.text(labels.merchantSurplusDraftTab));
    expect(find.byIcon(Icons.description_outlined), findsOneWidget);
    await surplus.tap(tester, saved);
    await surplus.reveal(
      tester,
      find.text('Draf baru disimpan dengan sengaja'),
    );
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
    surplus.setViewport(tester, 390);
    final foreign = ValueNotifier<MerchantOfferDraft?>(null);
    addTearDown(foreign.dispose);
    await surplus.openMerchantFromHome(tester);
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(
          AppRoutes.merchantOfferEditorPreview,
          arguments: (owner: foreign, startFresh: true),
        )
        .ignore();
    await tester.pumpAndSettle();
    await surplus.tap(tester, find.text(_save));
    final labels = lookupAppLocalizations(const Locale('id'));
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text(labels.merchantOfferSaveUnavailable),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('Draf tersimpan'), findsNothing);
    expect(foreign.value, isNull);
  });

  testWidgets('closed tab returns to the normal Surplus closed view', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.pump(tester);
    await _openEmpty(tester);

    await surplus.tap(tester, find.widgetWithText(TextButton, 'Ditutup'));
    expect(find.text(_title), findsNothing);
    final closed = find.text(
      lookupAppLocalizations(const Locale('id')).merchantCopyClosedSample,
    );
    await surplus.reveal(tester, closed);
    expect(closed, findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('empty merchant preview fits $width at 1.6× text', (
      tester,
    ) async {
      surplus.setViewport(tester, width);
      await surplus.pump(tester, scale: 1.6);
      await _openEmpty(tester);

      final heading = tester.renderObject<RenderParagraph>(
        find.text('Kelola surplus'),
      );
      expect(heading.didExceedMaxLines, isFalse);
      final add = find.widgetWithText(FilledButton, _add);
      await surplus.reveal(tester, add);
      expect(add.hitTestable(), findsOneWidget);
      expect(tester.getSize(add).height, greaterThanOrEqualTo(48));
      await surplus.reveal(tester, find.text(_noDraft));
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
      await surplus.pump(tester, locale: locale);
      await surplus.tap(tester, find.byTooltip(labels.merchantFailureMenu));
      await surplus.tap(tester, find.text(labels.merchantEmptyEntry));
      expect(find.text(labels.merchantEmptyTitle), findsOneWidget);
      expect(find.text(labels.merchantSurplusNav), findsOneWidget);
      final add = find.widgetWithText(FilledButton, labels.merchantEmptyAdd);
      await surplus.reveal(tester, add);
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

Future<void> _openEmpty(WidgetTester tester) async {
  await surplus.tap(tester, find.byTooltip(_menu));
  await surplus.tap(tester, find.text(_entry));
}

Future<void> _setName(WidgetTester tester, String name) async {
  final field = find.byType(TextFormField).first;
  await surplus.reveal(tester, field);
  await tester.enterText(field, name);
  await tester.pumpAndSettle();
}

Future<void> _editorBack(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}
