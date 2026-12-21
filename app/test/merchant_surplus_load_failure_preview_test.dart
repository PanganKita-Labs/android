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

import 'helpers/font_test_utils.dart';

const _menu = 'Opsi pratinjau toko';
const _entry = 'Simulasi gagal memuat';
const _title = 'Gagal memuat penawaran';
const _retry = 'Coba lagi';
const _draft = 'Buka draf tersimpan';
const _support = 'Hubungi kami (demo)';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('real merchant entry shows a simulation and retries locally', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _openMerchantFromHome(tester);

    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text(_title), findsNothing);
    await _openFailure(tester);

    expect(find.text(_title), findsOneWidget);
    expect(find.text('Croissant isi krim'), findsNothing);
    expect(find.byIcon(Icons.cloud_queue_rounded), findsOneWidget);
    expect(find.byIcon(Icons.refresh_rounded), findsOneWidget);
    expect(find.text('Butuh bantuan?'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    expect(find.textContaining('tanpa menghubungi server'), findsOneWidget);
    final page = find.byType(SurplusPage);
    expect(
      ModalRoute.of(tester.element(page))?.settings.name,
      AppRoutes.merchantSurplusPreview,
    );

    final retry = find.widgetWithText(FilledButton, _retry);
    await _reveal(tester, retry);
    await tester.tap(retry);
    await tester.pump();
    expect(find.text(_title), findsOneWidget);
    expect(tester.widget<FilledButton>(retry).onPressed, isNull);
    expect(find.textContaining('Mencoba lagi daftar contoh.'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text(_title), findsNothing);
    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(
      ModalRoute.of(tester.element(page))?.settings.name,
      AppRoutes.merchantSurplusPreview,
    );
    expect(find.text('Tambah makanan'), findsOneWidget);
  });

  testWidgets(
    'draft and support buttons never report fake data or leave Surplus',
    (tester) async {
      _setViewport(tester, 390);
      await _pump(tester);
      await _openFailure(tester);

      expect(find.text('Draf (1)'), findsNothing);
      expect(find.textContaining('Tidak ada draf'), findsNothing);
      await _tap(tester, find.widgetWithText(OutlinedButton, _draft));
      final absent = find.text(
        'Tidak ada draf yang tersimpan dalam sesi pratinjau ini.',
      );
      await _reveal(tester, absent);
      expect(absent, findsOneWidget);

      await _tap(tester, find.widgetWithText(TextButton, _support));
      final disconnected = find.text(
        'Kontak bantuan toko tidak tersambung dalam simulasi ini.',
      );
      await _reveal(tester, disconnected);
      expect(disconnected, findsOneWidget);
      expect(absent, findsNothing);
      expect(find.byType(SurplusPage), findsOneWidget);

      await tester.drag(find.byType(Scrollable).first, const Offset(0, 490));
      await tester.pumpAndSettle();
      await _tap(tester, find.widgetWithText(TextButton, 'Draf'));
      await _reveal(tester, absent);
      expect(absent, findsOneWidget);
      expect(find.text('Draf (1)'), findsNothing);
    },
  );

  testWidgets(
    'closed exits the simulated view and opens the normal closed tab',
    (tester) async {
      _setViewport(tester, 390);
      await _pump(tester);
      await _openFailure(tester);

      await _tap(tester, find.widgetWithText(TextButton, 'Ditutup'));
      expect(find.text(_title), findsNothing);
      final closed = find.text(
        lookupAppLocalizations(const Locale('id')).merchantCopyClosedSample,
      );
      await _reveal(tester, closed);
      expect(closed, findsOneWidget);
    },
  );

  testWidgets('system back cancels retry; next back returns to Home', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _openMerchantFromHome(tester);
    await _openFailure(tester);
    final retry = find.widgetWithText(FilledButton, _retry);
    await _reveal(tester, retry);
    await tester.tap(retry);
    await tester.pump();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(_title), findsNothing);
    expect(find.byType(SurplusPage), findsOneWidget);
    expect(find.text('Croissant isi krim'), findsOneWidget);

    await _openFailure(tester);
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();
    expect(find.text(_title), findsOneWidget);
    expect(tester.widget<FilledButton>(retry).onPressed, isNotNull);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SurplusPage), findsNothing);
    expect(find.text('Lihat pratinjau untuk toko'), findsOneWidget);
  });

  testWidgets('back returns to closed but retry returns to active', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _openMerchantFromHome(tester);
    await _tap(tester, find.text('Ditutup'));
    await _openFailure(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(
      find.text(
        lookupAppLocalizations(const Locale('id')).merchantCopyClosedSample,
      ),
      findsOneWidget,
    );
    await _openFailure(tester);
    await _tap(tester, find.text(_retry));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Croissant isi krim'), findsOneWidget);
  });

  testWidgets('the fallback reopens only the actual saved session draft', (
    tester,
  ) async {
    _setViewport(tester, 390);
    await _openMerchantFromHome(tester);
    await _tap(tester, find.text('Tambah makanan'));
    final name = find.byType(TextFormField).first;
    await _reveal(tester, name);
    await tester.enterText(name, 'Draf roti contoh yang disimpan');
    await _tap(tester, find.text('Simpan draf'));
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );
    await _tap(tester, find.byType(BackButton));
    await _openFailure(tester);

    expect(find.text('Draf (1)'), findsOneWidget);
    await _tap(
      tester,
      find.widgetWithText(OutlinedButton, 'Buka draf tersimpan (1)'),
    );
    final editor = find.byType(MerchantOfferEditorPage);
    expect(
      ModalRoute.of(tester.element(editor))?.settings.name,
      AppRoutes.merchantOfferEditorPreview,
    );
    expect(
      tester.widget<TextFormField>(name).controller?.text,
      'Draf roti contoh yang disimpan',
    );
    expect(
      find.textContaining('Draf tersimpan untuk sesi ini'),
      findsOneWidget,
    );
    await _tap(tester, find.byType(BackButton));
    expect(find.text(_title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('failure actions fit $width with 1.6× text', (tester) async {
      _setViewport(tester, width);
      await _pump(tester, scale: 1.6);
      await _openFailure(tester);

      final heading = tester.renderObject<RenderParagraph>(
        find.text('Kelola surplus'),
      );
      expect(heading.didExceedMaxLines, isFalse);

      final draft = find.widgetWithText(OutlinedButton, _draft);
      await _reveal(tester, draft);
      expect(draft.hitTestable(), findsOneWidget);
      expect(tester.getSize(draft).height, greaterThanOrEqualTo(48));
      expect(
        tester
            .renderObject<RenderParagraph>(find.text(_draft))
            .didExceedMaxLines,
        isFalse,
      );

      await _tap(tester, draft);
      final feedback = find.textContaining('Tidak ada draf yang tersimpan');
      await _reveal(tester, feedback);
      expect(feedback.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final locale in [
    const Locale('en'),
    const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ]) {
    testWidgets('the simulated failure localizes to $locale', (tester) async {
      final labels = lookupAppLocalizations(locale);
      await _pump(tester, locale: locale);
      await _tap(tester, find.byTooltip(labels.merchantFailureMenu));
      await _tap(tester, find.text(labels.merchantFailureEntry));

      expect(find.text(labels.merchantFailureTitle), findsOneWidget);
      expect(find.text(labels.merchantSurplusNav), findsOneWidget);
      await _reveal(tester, find.text(labels.merchantFailureRetry));
      expect(
        find.widgetWithText(FilledButton, labels.merchantFailureRetry),
        findsOneWidget,
      );
    });
  }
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

Future<void> _openFailure(WidgetTester tester) async {
  await _tap(tester, find.byTooltip(_menu));
  await _tap(tester, find.text(_entry));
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
