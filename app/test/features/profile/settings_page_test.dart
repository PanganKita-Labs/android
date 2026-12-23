import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/onboarding/recovery_page.dart';
import 'package:pangankita/features/profile/profile_page.dart';
import 'package:pangankita/features/profile/settings_document_page.dart';
import 'package:pangankita/features/profile/settings_page.dart';
import 'package:pangankita/features/profile/terms_page.dart';

import 'package:pangankita/shared/demo_session.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('profile opens settings and preserves switches on return', (
    tester,
  ) async {
    final session = DemoSession();
    addTearDown(session.dispose);
    await tester.pumpWidget(
      session.wrap(
        MaterialApp(
          theme: PanganKitaTheme.light,
          home: const ProfilePage(),
          routes: {AppRoutes.settings: (_) => const SettingsPage()},
        ),
      ),
    );
    expect(find.byTooltip('Buka Pengaturan'), findsNothing);
    await tester.ensureVisible(find.text('Pengaturan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengaturan'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsPage), findsOneWidget);
    expect(
      find.text('Pilih notifikasi yang ingin kamu terima.'),
      findsOneWidget,
    );
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile).at(2)).value,
      isFalse,
    );
    await tester.ensureVisible(find.text('Promo & penawaran'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Promo & penawaran'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile).at(2)).value,
      isTrue,
    );
    await tester.scrollUntilVisible(
      find.byTooltip('Kembali ke Profil Saya'),
      -150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Kembali ke Profil Saya'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Pengaturan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengaturan'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile).at(2)).value,
      isTrue,
    );
  });

  testWidgets('account links open recovery and document status pages', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const SettingsPage(),
        routes: {
          AppRoutes.recover: (context) => const RecoveryPage(),
          AppRoutes.terms: (context) => const TermsPage(),
          AppRoutes.privacy: (context) => const SettingsDocumentPage.privacy(),
        },
      ),
    );
    await tester.scrollUntilVisible(
      find.text('Pulihkan kata sandi'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Pulihkan kata sandi'));
    await tester.pumpAndSettle();
    expect(find.byType(RecoveryPage), findsOneWidget);
    Navigator.of(tester.element(find.byType(RecoveryPage))).pop();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Syarat & Ketentuan'));
    await tester.tap(find.text('Syarat & Ketentuan'));
    await tester.pumpAndSettle();
    expect(find.byType(TermsPage), findsOneWidget);
    expect(find.text('Tentang layanan'), findsOneWidget);
    Navigator.of(tester.element(find.byType(TermsPage))).pop();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Kebijakan Privasi'));
    await tester.tap(find.text('Kebijakan Privasi'));
    await tester.pumpAndSettle();
    expect(find.text('Data di aplikasi'), findsOneWidget);
  });

  testWidgets('language selection returns Simplified Chinese locale', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    Locale? chosen;
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: SettingsPage(onLocaleChanged: (locale) => chosen = locale),
      ),
    );
    await tester.ensureVisible(find.text('Bahasa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bahasa'));
    await tester.pumpAndSettle();
    expect(find.text('English'), findsWidgets);
    await tester.tap(find.text('简体中文'));
    await tester.pumpAndSettle();
    expect(chosen?.languageCode, 'zh');
    expect(chosen?.scriptCode, 'Hans');
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('settings fits $width at scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(
          MaterialApp(
            theme: PanganKitaTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child ?? const SizedBox.shrink(),
            ),
            home: const SettingsPage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('terms preview remains readable at narrow width', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.6)),
          child: child ?? const SizedBox.shrink(),
        ),
        home: const TermsPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('Pesanan dan pembayaran'), 120);
    expect(tester.takeException(), isNull);
  });
}
