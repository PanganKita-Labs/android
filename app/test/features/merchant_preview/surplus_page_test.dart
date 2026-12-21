import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  late ValueNotifier<MerchantOfferDraft?> draft;
  late ValueNotifier<MerchantOfferCopyDraft?> copyDraft;
  setUp(() {
    draft = ValueNotifier<MerchantOfferDraft?>(null);
    copyDraft = ValueNotifier<MerchantOfferCopyDraft?>(null);
    addTearDown(draft.dispose);
    addTearDown(copyDraft.dispose);
  });
  testWidgets('merchant surplus preview separates its sample tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SurplusPage(
          session: MerchantPreviewSession(),
          offerDraft: draft,
          copyDraft: copyDraft,
        ),
      ),
    );

    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text('Pratinjau toko · data dan stok contoh'), findsNothing);

    await tester.tap(find.text('Draf'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada draf tersimpan.'), findsOneWidget);
    expect(find.text('Croissant isi krim'), findsNothing);

    await tester.tap(find.text('Ditutup'));
    await tester.pumpAndSettle();
    expect(find.text('Croissant isi krim'), findsOneWidget);
    expect(find.text('Tawarkan lagi'), findsOneWidget);
    expect(find.text('Rp15.000'), findsNothing);
  });

  testWidgets('merchant tools are separate from buyer home', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const HomePage(),
        routes: {
          AppRoutes.merchantSurplusPreview: (context) => SurplusPage(
            session: MerchantPreviewSession(),
            offerDraft: draft,
            copyDraft: copyDraft,
          ),
        },
      ),
    );
    await openMerchantDashboard(tester);
    expect(find.text('Kelola surplus'), findsOneWidget);
  });

  testWidgets(
    'switches locale and exposes selected Surplus tabs and quantities',
    (tester) async {
      final locale = ValueNotifier(const Locale('id'));
      addTearDown(locale.dispose);
      final semantics = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          ValueListenableBuilder<Locale>(
            valueListenable: locale,
            builder: (context, language, child) => MaterialApp(
              theme: PanganKitaTheme.light,
              locale: language,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: SurplusPage(
                session: MerchantPreviewSession(),
                offerDraft: draft,
                copyDraft: copyDraft,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Aktif (2)'), findsOneWidget);
        expect(find.text('3 tersedia · 4 dipesan'), findsOneWidget);
        locale.value = const Locale('en');
        await tester.pumpAndSettle();
        expect(find.text('Manage surplus'), findsOneWidget);
        expect(find.text('Offers'), findsOneWidget);
        expect(find.text('Results'), findsOneWidget);
        expect(find.text('Active (2)'), findsOneWidget);
        expect(find.text('3 available · 4 reserved'), findsOneWidget);
        expect(find.text('Aktif (2)'), findsNothing);
        final drafts = find.text('Drafts');
        await tester.ensureVisible(drafts);
        await tester.tap(drafts);
        await tester.pumpAndSettle();
        expect(find.text('No saved drafts yet.'), findsOneWidget);
        expect(
          tester
              .getSemantics(find.bySemanticsLabel('Drafts'))
              .getSemanticsData()
              .flagsCollection
              .isSelected,
          Tristate.isTrue,
        );
        locale.value = const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        );
        await tester.pumpAndSettle();
        final zh = lookupAppLocalizations(locale.value);
        expect(find.text(zh.merchantSurplusDraftEmpty), findsOneWidget);
        final closed = find.text(zh.merchantSurplusClosedTab);
        await tester.ensureVisible(closed);
        await tester.tap(closed);
        await tester.pumpAndSettle();
        expect(find.text(zh.merchantCopyClosedSample), findsOneWidget);
        expect(find.text(zh.merchantCopyEntry), findsOneWidget);
        expect(tester.takeException(), isNull);
      } finally {
        semantics.dispose();
      }
    },
  );

  testWidgets('the 390 px dashboard pairs prices and summarizes stock once', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: SurplusPage(
          session: MerchantPreviewSession(),
          offerDraft: draft,
          copyDraft: copyDraft,
        ),
      ),
    );
    await tester.pumpAndSettle();
    final price = find.text('Rp15.000');
    final original = find.text('Rp30.000');
    expect(
      tester.getCenter(original).dy,
      closeTo(tester.getCenter(price).dy, 2),
    );
    expect(
      tester.getTopLeft(original).dx,
      greaterThan(tester.getTopRight(price).dx),
    );
    expect(find.text('8 paket tersedia'), findsOneWidget);
    expect(find.text('Kelola'), findsNWidgets(2));
    expect(find.byType(MerchantSurplusIcon), findsWidgets);
    expect(
      tester
          .widgetList<PreviewThumbnail>(find.byType(PreviewThumbnail))
          .map((item) => item.photo),
      [PreviewPhoto.croissant, PreviewPhoto.chocolate],
    );
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('merchant preview fits $width with larger text', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: SurplusPage(
              session: MerchantPreviewSession(),
              offerDraft: draft,
              copyDraft: copyDraft,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
