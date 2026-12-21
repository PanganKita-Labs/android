import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/features/messaging/support_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' as surplus;

const _menu = 'Opsi toko';
const _entry = 'Gagal memuat';
const _title = 'Gagal memuat penawaran';
const _retry = 'Coba lagi';
const _draft = 'Buka draf';
const _support = 'Hubungi kami';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('real merchant entry shows a simulation and retries locally', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.openMerchantFromHome(tester);

    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text(_title), findsNothing);
    await _openFailure(tester);

    expect(find.text(_title), findsOneWidget);
    expect(find.text('Croissant isi krim'), findsNothing);
    expect(find.byIcon(Icons.cloud_queue_rounded), findsOneWidget);
    expect(find.byIcon(Icons.refresh_rounded), findsOneWidget);
    expect(find.text('Butuh bantuan?'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    expect(
      find.textContaining('Periksa koneksi dan coba lagi.'),
      findsOneWidget,
    );
    final page = find.byType(SurplusPage);
    expect(
      ModalRoute.of(tester.element(page))?.settings.name,
      AppRoutes.merchantSurplusPreview,
    );

    final retry = find.widgetWithText(FilledButton, _retry);
    await surplus.reveal(tester, retry);
    await tester.tap(retry);
    await tester.pump();
    expect(find.text(_title), findsOneWidget);
    expect(tester.widget<FilledButton>(retry).onPressed, isNull);
    expect(find.textContaining('Mencoba lagi…'), findsOneWidget);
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
    'missing drafts give feedback and support opens the local help page',
    (tester) async {
      surplus.setViewport(tester, 390);
      await surplus.pump(tester);
      await _openFailure(tester);

      expect(find.text('Draf (1)'), findsNothing);
      expect(find.textContaining('Tidak ada draf'), findsNothing);
      await surplus.tap(tester, find.widgetWithText(OutlinedButton, _draft));
      final absent = find.text('Tidak ada draf tersimpan.');
      await surplus.reveal(tester, absent);
      expect(absent, findsOneWidget);

      await surplus.tap(tester, find.widgetWithText(TextButton, _support));
      expect(find.byType(SupportPage), findsOneWidget);
      expect(absent, findsNothing);
      expect(find.byType(SurplusPage), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(SurplusPage), findsOneWidget);

      await tester.drag(find.byType(Scrollable).first, const Offset(0, 490));
      await tester.pumpAndSettle();
      await surplus.tap(tester, find.widgetWithText(TextButton, 'Draf'));
      await surplus.reveal(tester, absent);
      expect(absent, findsOneWidget);
      expect(find.text('Draf (1)'), findsNothing);
    },
  );

  testWidgets(
    'closed exits the simulated view and opens the normal closed tab',
    (tester) async {
      surplus.setViewport(tester, 390);
      await surplus.pump(tester);
      await _openFailure(tester);

      await surplus.tap(tester, find.widgetWithText(TextButton, 'Ditutup'));
      expect(find.text(_title), findsNothing);
      final closed = find.text(
        lookupAppLocalizations(const Locale('id')).merchantCopyClosedSample,
      );
      await surplus.reveal(tester, closed);
      expect(closed, findsOneWidget);
    },
  );

  testWidgets('system back cancels retry; next back returns to Home', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.openMerchantFromHome(tester);
    await _openFailure(tester);
    final retry = find.widgetWithText(FilledButton, _retry);
    await surplus.reveal(tester, retry);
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
    expect(find.text('Lihat pratinjau untuk toko'), findsNothing);
  });

  testWidgets('back returns to closed but retry returns to active', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.openMerchantFromHome(tester);
    await surplus.tap(tester, find.text('Ditutup'));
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
    await surplus.tap(tester, find.text(_retry));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Croissant isi krim'), findsOneWidget);
  });

  testWidgets('the fallback reopens only the actual saved session draft', (
    tester,
  ) async {
    surplus.setViewport(tester, 390);
    await surplus.openMerchantFromHome(tester);
    await surplus.tap(tester, find.text('Tambah makanan'));
    final name = find.byType(TextFormField).first;
    await surplus.reveal(tester, name);
    await tester.enterText(name, 'Draf roti contoh yang disimpan');
    await surplus.tap(tester, find.text('Simpan draf'));
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
    await surplus.tap(tester, find.byType(BackButton));
    await _openFailure(tester);

    expect(find.text('Draf (1)'), findsOneWidget);
    await surplus.tap(
      tester,
      find.widgetWithText(OutlinedButton, 'Buka draf (1)'),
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
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
    await surplus.tap(tester, find.byType(BackButton));
    expect(find.text(_title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('failure actions fit $width with 1.6× text', (tester) async {
      surplus.setViewport(tester, width);
      await surplus.pump(tester, scale: 1.6);
      await _openFailure(tester);

      final heading = tester.renderObject<RenderParagraph>(
        find.text('Kelola surplus'),
      );
      expect(heading.didExceedMaxLines, isFalse);

      final draft = find.widgetWithText(OutlinedButton, _draft);
      await surplus.reveal(tester, draft);
      expect(draft.hitTestable(), findsOneWidget);
      expect(tester.getSize(draft).height, greaterThanOrEqualTo(48));
      expect(
        tester
            .renderObject<RenderParagraph>(find.text(_draft))
            .didExceedMaxLines,
        isFalse,
      );

      await surplus.tap(tester, draft);
      final feedback = find.textContaining('Tidak ada draf tersimpan');
      await surplus.reveal(tester, feedback);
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
      await surplus.pump(tester, locale: locale);
      await surplus.tap(tester, find.byTooltip(labels.merchantFailureMenu));
      await surplus.tap(tester, find.text(labels.merchantFailureEntry));

      expect(find.text(labels.merchantFailureTitle), findsOneWidget);
      expect(find.text(labels.merchantSurplusNav), findsOneWidget);
      await surplus.reveal(tester, find.text(labels.merchantFailureRetry));
      expect(
        find.widgetWithText(FilledButton, labels.merchantFailureRetry),
        findsOneWidget,
      );
    });
  }
}

Future<void> _openFailure(WidgetTester tester) async {
  await surplus.tap(tester, find.byTooltip(_menu));
  await surplus.tap(tester, find.text(_entry));
}
