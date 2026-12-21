import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/features/messaging/support_page.dart';
import 'package:pangankita/i18n/i18n.dart';

Future<void> openMerchantFromHome(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await openMerchantDashboard(tester);
}

void setViewport(WidgetTester tester, double width) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 830);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}

Future<void> pump(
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
      routes: {AppRoutes.support: (_) => const SupportPage()},
      home: SurplusPage(
        session: MerchantPreviewSession(),
        offerDraft: draft,
        copyDraft: copyDraft,
      ),
    ),
  );
}

Future<void> tap(WidgetTester tester, Finder target) async {
  await reveal(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> reveal(WidgetTester tester, Finder target) async {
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

/// Enters the merchant route explicitly after the buyer shortcut was removed.
Future<void> openMerchantDashboard(WidgetTester tester) async {
  expect(find.text('Lihat pratinjau untuk toko'), findsNothing);
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.merchantSurplusPreview)
      .ignore();
  await tester.pumpAndSettle();
  expect(find.byType(SurplusPage), findsOneWidget);
}
