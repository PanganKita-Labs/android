import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/discovery/location_selection_page.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/discovery/search_page.dart';
import 'package:pangankita/features/onboarding/account_picker_page.dart';
import 'package:pangankita/features/onboarding/auth_page.dart';
import 'package:pangankita/features/onboarding/auth_validation.dart';
import 'package:pangankita/features/onboarding/otp_page.dart';
import 'package:pangankita/features/onboarding/password_success_page.dart';
import 'package:pangankita/features/onboarding/recovery_page.dart';
import 'package:pangankita/features/onboarding/role_page.dart';
import 'package:pangankita/features/onboarding/splash_page.dart';
import 'package:pangankita/features/onboarding/welcome_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/models/demo_food.dart';

import '../helpers/font_test_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);
  Future<void> welcome(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  test('validation rejects malformed email and weak passwords', () {
    expect(AuthValidation.email('example@food.id'), isNull);
    expect(AuthValidation.email('bad address@food.id'), isNotNull);
    expect(AuthValidation.email('bad@food'), isNotNull);
    expect(AuthValidation.password('short1'), isNotNull);
    expect(AuthValidation.password('onlyletters'), isNotNull);
    expect(AuthValidation.password('GoodPassword1'), isNull);
  });

  testWidgets('splash continues to welcome and preserves the brand', (
    tester,
  ) async {
    await welcome(tester);
    expect(find.byType(WelcomePage), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'PanganKita');
    expect(app.theme?.textTheme.bodyMedium?.fontFamily, 'Satoshi');
    expect(app.theme?.textTheme.headlineLarge?.fontFamily, 'Geist');
    expect(
      app.theme?.filledButtonTheme.style?.textStyle?.resolve({})?.fontFamily,
      'Geist',
    );
    expect(app.theme?.colorScheme.primary, PanganKitaColors.brandPrimary);
  });

  testWidgets('opening logo stays visible then fades to Daftar Sekarang', (
    tester,
  ) async {
    const channel = MethodChannel('com.pangankitalabs.pangankita/intro');
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(channel, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const PanganKitaApp());
    expect(find.byType(SplashPage), findsOneWidget);
    expect(find.bySemanticsLabel('Logo PanganKita'), findsOneWidget);
    // Start the ticker after the audio channel acknowledges playback.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 5824));
    expect(find.byType(WelcomePage), findsNothing);
    // Advance just past the animation's final tick, then start the route fade.
    await tester.pump(const Duration(milliseconds: 101));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 175));
    final fade = tester.widget<FadeTransition>(
      find
          .ancestor(
            of: find.byType(WelcomePage),
            matching: find.byType(FadeTransition),
          )
          .first,
    );
    expect(fade.opacity.value, closeTo(.5, .05));
    await tester.pumpAndSettle();
    expect(find.byType(SplashPage), findsNothing);
    expect(find.text('Daftar Sekarang'), findsOneWidget);
    final registerLabel = tester.widget<Text>(find.text('Daftar Sekarang'));
    expect(registerLabel.style?.fontFamily, 'Geist');
    expect(registerLabel.style?.fontWeight, FontWeight.w700);
  });

  testWidgets('login validates input and opens the local feed', (tester) async {
    await welcome(tester);
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Kolom wajib diisi.'), findsNWidgets(2));
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@food.id');
    await tester.enterText(find.byType(TextFormField).at(1), 'DemoPass1');
    await tester.tap(find.byTooltip('Tampilkan password'));
    await tester.pump();
    expect(find.byTooltip('Sembunyikan password'), findsOneWidget);
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('registration requires matching passwords and the demo OTP', (
    tester,
  ) async {
    await welcome(tester);
    await tester.ensureVisible(find.text('Daftar Sekarang'));
    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar sebagai siapa?'), findsOneWidget);
    await tester.tap(find.text('Pembeli'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Demo');
    await tester.enterText(fields.at(1), 'demo@food.id');
    await tester.enterText(fields.at(2), 'DemoPass1');
    await tester.enterText(fields.at(3), 'WrongPass1');
    await tester.ensureVisible(find.text('Daftar').first);
    await tester.tap(find.text('Daftar').first);
    await tester.pumpAndSettle();
    expect(find.text('Konfirmasi kata sandi tidak cocok.'), findsOneWidget);
    await tester.enterText(fields.at(3), 'DemoPass1');
    await tester.ensureVisible(find.text('Daftar').first);
    await tester.tap(find.text('Daftar').first);
    await tester.pumpAndSettle();
    expect(find.byType(OtpPage), findsOneWidget);
    await tester.tap(find.text('Verifikasi'));
    await tester.pump();
    expect(find.text('Kode tidak cocok. Coba lagi.'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '5102');
    await tester.tap(find.text('Verifikasi'));
    await tester.pumpAndSettle();
    expect(find.byType(LocationSelectionPage), findsOneWidget);
    await tester.tap(find.text('Gunakan Lokasi Ini'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('password recovery verifies OTP and returns to login', (
    tester,
  ) async {
    await welcome(tester);
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lupa kata sandi?'));
    await tester.pumpAndSettle();
    expect(find.text('Lupa Password?'), findsOneWidget);
    await tester.tap(find.text('Kirim Kode OTP'));
    await tester.pumpAndSettle();
    expect(find.text('Kolom wajib diisi.'), findsOneWidget);
    await tester.enterText(
      find.byType(TextFormField).first,
      'vincent@example.com',
    );
    await tester.tap(find.text('Kirim Kode OTP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '5102');
    await tester.tap(find.text('Verifikasi'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'NewPassword1');
    await tester.enterText(find.byType(TextFormField).at(1), 'NewPassword1');
    await tester.tap(find.text('Simpan kata sandi'));
    await tester.pumpAndSettle();
    expect(find.byType(PasswordSuccessPage), findsOneWidget);
    await tester.ensureVisible(find.text('Kembali ke Login'));
    await tester.tap(find.text('Kembali ke Login'));
    await tester.pumpAndSettle();
    expect(find.text('Selamat datang kembali'), findsOneWidget);
  });

  testWidgets('search, category filters, empty results and details work', (
    tester,
  ) async {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const HomePage(),
        routes: {
          AppRoutes.search: (_) => const SearchPage(),
          for (final food in DemoFood.examples)
            AppRoutes.product(food.id): (context) =>
                ProductDetailPage(food: food, cart: cart),
        },
      ),
    );
    await tester.pumpAndSettle();
    final homeSearch = tester.widget<TextField>(find.byType(TextField));
    expect(homeSearch.readOnly, isTrue);
    expect(homeSearch.canRequestFocus, isFalse);
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(find.byType(SearchPage), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).focusNode?.hasFocus,
      isTrue,
    );
    await tester.enterText(find.byType(TextField), 'Mawar');
    await tester.pumpAndSettle();
    expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsOneWidget);
    await tester.ensureVisible(find.text('Mawar Coconut Buns (Isi 5 pcs)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mawar Coconut Buns (Isi 5 pcs)'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
    expect(find.text('Mawar Coconut Buns'), findsOneWidget);
    expect(
      tester.widget<ProductDetailPage>(find.byType(ProductDetailPage)).food.id,
      'buns',
    );
    expect(
      tester.widget<Text>(find.text('Rp65.000')).style?.decoration,
      TextDecoration.lineThrough,
    );
    expect(find.text('Flash Sale'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byType(TextField),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'no such food');
    await tester.pumpAndSettle();
    expect(find.text('Belum ketemu makananmu'), findsWidgets);
    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pumpAndSettle();
    expect(find.text('Pencarian populer'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Roti & Pastry'));
    await tester.pumpAndSettle();
    expect(find.text('Roti Abon Ayam'), findsOneWidget);
    expect(find.text('Mawar Coconut Buns (Isi 5 pcs)'), findsNothing);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    await tester.tap(find.byTooltip('Filter makanan'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Roti & Pastry'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Roti Abon Ayam'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Roti Abon Ayam'), findsOneWidget);
    expect(find.text('Mawar Coconut\nBuns (Isi 5 pcs)'), findsNothing);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('screens fit width $width at text scale $scale', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 844);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        for (final page in <Widget>[
          const WelcomePage(),
          const AuthPage.login(),
          const AuthPage.register(),
          const RolePage(),
          const RolePage(registration: true),
          const AccountPickerPage(),
          const RecoveryPage(),
          const OtpPage(),
          const AuthPage.password(),
          const PasswordSuccessPage(),
          const HomePage(),
        ]) {
          await tester.pumpWidget(
            MaterialApp(
              theme: PanganKitaTheme.light,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(scale),
                  viewInsets: const EdgeInsets.only(bottom: 280),
                ),
                child: child ?? const SizedBox.shrink(),
              ),
              home: page,
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '$page');
          await tester.pumpWidget(const SizedBox.shrink());
        }
      });
    }
  }
}
