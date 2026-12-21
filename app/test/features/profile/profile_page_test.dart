import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/discovery/location_selection_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/features/onboarding/auth_page.dart';
import 'package:pangankita/features/onboarding/role_page.dart';
import 'package:pangankita/features/profile/profile_page.dart';
import 'package:pangankita/shared/demo_session.dart';

import '../../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('Home avatar opens profile and back returns Home', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const HomePage(),
        routes: {AppRoutes.profile: (_) => const ProfilePage()},
      ),
    );
    await tester.tap(find.byTooltip('Buka profil'));
    await tester.pumpAndSettle();
    expect(find.text('Profil Saya'), findsOneWidget);
    expect(find.text('Riwayat Pesanan'), findsOneWidget);
    await tester.tap(find.byTooltip('Kembali ke Beranda'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('two Profile area selections update the same Home session', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushReplacementNamed(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Buka profil'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Lokasi Saya'),
      180,
      scrollable: find
          .descendant(
            of: find.byType(ProfilePage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lokasi Saya'));
    await tester.pumpAndSettle();
    expect(find.byType(LocationSelectionPage), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Medan Tembung'),
      180,
      scrollable: find
          .descendant(
            of: find.byType(LocationSelectionPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.text('Medan Tembung'));
    await tester.tap(find.text('Gunakan Lokasi Ini'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfilePage), findsOneWidget);
    await tester.tap(find.text('Lokasi Saya'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<LocationSelectionPage>(find.byType(LocationSelectionPage))
          .initialArea,
      'Medan Tembung',
    );
    await tester.scrollUntilVisible(
      find.text('Medan Kota'),
      180,
      scrollable: find
          .descendant(
            of: find.byType(LocationSelectionPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.text('Medan Kota'));
    await tester.tap(find.text('Gunakan Lokasi Ini'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byTooltip('Kembali ke Beranda'),
      -180,
      scrollable: find
          .descendant(
            of: find.byType(ProfilePage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.byTooltip('Kembali ke Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('Medan Kota'), findsOneWidget);
  });

  testWidgets(
    'profile cancels role change, logs out then opens merchant home',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester.pumpWidget(const PanganKitaApp());
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      final nav = tester.state<NavigatorState>(find.byType(Navigator));
      nav.pushNamed<void>(AppRoutes.profile).ignore();
      await tester.pumpAndSettle();
      final account = DemoSession.of(tester.element(find.byType(ProfilePage)))
          .account;
      await tester.scrollUntilVisible(find.text('Ganti peran'), 150);
      await tester.tap(find.text('Ganti peran'));
      await tester.pumpAndSettle();
      expect(find.byType(RolePage), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(account.identity, 'vincent');
      await tester.scrollUntilVisible(find.text('Keluar'), 150);
      await tester.ensureVisible(find.text('Keluar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      expect(account.identity, isEmpty);
      expect(nav.canPop(), isFalse);
      expect(find.byType(AuthPage), findsOneWidget);
      await tester.tap(find.byType(OutlinedButton).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Vincent'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mitra Toko'));
      await tester.pumpAndSettle();
      expect(account.isMerchant, isTrue);
      expect(nav.canPop(), isFalse);
      expect(find.byType(SurplusPage), findsOneWidget);
    },
  );

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('profile fits $width at scale $scale', (tester) async {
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
            home: const ProfilePage(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
