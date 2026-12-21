import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/onboarding/account_picker_page.dart';
import 'package:pangankita/features/onboarding/auth_page.dart';
import 'package:pangankita/features/onboarding/otp_page.dart';
import 'package:pangankita/features/onboarding/role_page.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_account.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/font_test_utils.dart';

class _Preferences extends Fake implements SharedPreferencesAsync {
  new({this.failed = false});

  final values = <String, Object?>{};
  final bool failed;

  @override
  Future<Map<String, Object?>> getAll({Set<String>? allowList}) async {
    if (failed) throw Exception('Preference storage not available');
    return {for (final key in allowList ?? const <String>{}) key: values[key]};
  }

  @override
  Future<void> remove(String key) async => values.remove(key);

  @override
  Future<void> setString(String key, String value) async {
    if (failed) throw Exception('Preference storage not available');
    values[key] = value;
  }

  @override
  Future<void> setBool(String key, bool value) async => values[key] = value;
}

Future<DemoSession> _start(WidgetTester tester) async {
  final session = DemoSession();
  addTearDown(session.dispose);
  await tester.pumpWidget(
    session.wrap(
      MaterialApp(
        theme: PanganKitaTheme.light,
        home: const AuthPage.login(),
        routes: {
          AppRoutes.login: (_) => const AuthPage.login(),
          AppRoutes.chooseRole: (_) => const RolePage(),
          AppRoutes.chooseAccount: (_) => const AccountPickerPage(),
          AppRoutes.register: (_) => const RolePage(registration: true),
          AppRoutes.registerDetails: (_) => const AuthPage.register(),
          AppRoutes.verify: (_) => const OtpPage(),
          AppRoutes.location: (_) => const Scaffold(body: Text('Area')),
          AppRoutes.home: (_) => const Scaffold(body: Text('Buyer home')),
          AppRoutes.merchantSurplusPreview: (_) =>
              const Scaffold(body: Text('Merchant home')),
          AppRoutes.merchantStoreSetupPreview: (_) =>
              const Scaffold(body: Text('Store setup')),
        },
      ),
    ),
  );
  await tester.pumpAndSettle();
  return session;
}

Future<void> _tap(WidgetTester tester, Finder action) async {
  await tester.ensureVisible(action);
  await tester.pumpAndSettle();
  await tester.tap(action);
  await tester.pumpAndSettle();
}

Future<void> _verify(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).first, '5102');
  await _tap(tester, find.text('Verifikasi'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  test(
    'remembering a role survives restart without storing contact fields',
    () async {
      final device = _Preferences();
      final first = DemoAccount()..preferences = device;
      final next = DemoAccount()..preferences = device;
      addTearDown(first.dispose);
      addTearDown(next.dispose);
      await first.choose(AccountRole.merchant, remember: true);
      await first.setEnabled(NoticeChannel.promotions, enabled: true);
      await first.setEnabled(NoticeChannel.orders, enabled: false);
      first
        ..phone = '0812'
        ..toggleFavorite(DemoFood.buns)
        ..markRead([0, 1]);
      expect(device.values, {
        'pangankita.role.vincent': 'merchant',
        'pangankita.notifications.orders': false,
        'pangankita.notifications.promotions': true,
      });
      await next.restoreChannels();
      await next.restoreRole();
      next.open('Vincent@example.com');
      expect(next.isMerchant, isTrue);
      expect(next.enabled(NoticeChannel.promotions), isTrue);
      expect(next.enabled(NoticeChannel.orders), isFalse);
      expect(next.enabled(NoticeChannel.messages), isTrue);
      expect(next.hasUnreadNotices, isTrue);
      expect(next.phone, isEmpty);
      expect(next.isFavorite(DemoFood.buns), isTrue);
      await next.choose(AccountRole.buyer, remember: false);
      expect(device.values.containsKey('pangankita.role.vincent'), isFalse);
      expect(next.remembersRole, isFalse);
      expect(next.isMerchant, isFalse);
    },
  );

  test('single roles are isolated from a saved dual-role preference', () async {
    final account = DemoAccount();
    addTearDown(account.dispose);
    await account.choose(AccountRole.merchant, remember: true);
    account
      ..toggleFavorite(DemoFood.buns)
      ..open('buyer@example.com');
    expect(account.canSwitch, isFalse);
    expect(account.isMerchant, isFalse);
    expect(account.isFavorite(DemoFood.buns), isTrue);
    account.switchRole();
    expect(account.isMerchant, isFalse);
    account.open('mawar@example.com');
    expect(account.isMerchant, isTrue);
    expect(account.canSwitch, isFalse);
    expect(account.hasUnreadNotices, isFalse);
    account.open('vincent@example.com');
    expect(account.isFavorite(DemoFood.buns), isFalse);
    expect(account.isMerchant, isTrue);
  });

  test(
    'storage failures leave role selection and session switching usable',
    () async {
      final device = _Preferences(failed: true);
      final account = DemoAccount()..preferences = device;
      addTearDown(account.dispose);
      await account.restoreRole();
      expect(account.remembersRole, isFalse);
      await account.choose(AccountRole.merchant, remember: true);
      expect(account.isMerchant, isTrue);
      expect(device.values, isEmpty);
      account.switchRole();
      expect(account.isMerchant, isFalse);
    },
  );

  test('registration and edits compare normalized profile addresses', () {
    final account = DemoAccount();
    addTearDown(account.dispose);
    final own = AccountEmail('  Vincent@Example.com ');
    expect(account.registered(own), isTrue);
    expect(account.emailInUse(own), isFalse);
    expect(account.emailInUse(AccountEmail(' MAWAR@example.com ')), isTrue);
    account.open(' Buyer@Example.com ');
    final id = account.identity;
    account.open('buyer@example.com');
    expect(account.identity, id);
  });

  test('logout detaches personal edits while keeping provider names fixed', () {
    final account = DemoAccount();
    addTearDown(account.dispose);
    account.updateProfile((
      name: 'Rini',
      email: 'rini@example.com',
      phone: '0812',
      avatar: DemoAccount.defaultAvatar,
    ));
    expect(account.name, 'Rini');
    expect(account.emailInUse(AccountEmail('mawar@example.com')), isTrue);
    account.signOut();
    expect(account.email, isEmpty);
    expect(account.phone, isEmpty);
    expect(account.name, isEmpty);
    expect(account.favorites, isEmpty);
    expect(account.canSwitch, isFalse);
    expect(DemoAccount.providers.first.name, 'Vincent');
    account.open(DemoAccount.providers.first.email);
    expect(account.name, 'Rini');
    expect(account.identity, 'vincent');
  });

  testWidgets(
    'social login, saved role and profile switching share one session',
    (tester) async {
      final session = await _start(tester);
      await _tap(tester, find.byType(OutlinedButton).first);
      await _tap(tester, find.text('Vincent'));
      expect(find.text('Masuk sebagai siapa?'), findsOneWidget);
      await _tap(tester, find.byType(Checkbox));
      await _tap(tester, find.text('Pembeli'));
      expect(find.text('Buyer home'), findsOneWidget);
      expect(session.account.remembersRole, isTrue);
      final nav = tester.state<NavigatorState>(find.byType(Navigator));
      expect(nav.canPop(), isFalse);
      nav.pushNamed<void>(AppRoutes.login).ignore();
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField).first,
        'vincent@example.com',
      );
      await tester.enterText(find.byType(TextField).last, 'Test1234');
      await _tap(tester, find.text('Masuk'));
      expect(find.text('Buyer home'), findsOneWidget);
      nav.pushNamed<void>(AppRoutes.chooseRole).ignore();
      await tester.pumpAndSettle();
      expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
      await _tap(tester, find.byType(Checkbox));
      await _tap(tester, find.text('Mitra Toko'));
      expect(session.account.remembersRole, isFalse);
      expect(find.text('Merchant home'), findsOneWidget);
    },
  );

  testWidgets('Back from a dual role picker cancels sign-in', (tester) async {
    final session = await _start(tester);
    await _tap(tester, find.byType(OutlinedButton).first);
    await _tap(tester, find.text('Vincent'));
    expect(find.byType(RolePage), findsOneWidget);
    await _tap(tester, find.byType(BackButton));
    expect(find.byType(AccountPickerPage), findsOneWidget);
    expect(session.account.identity, isEmpty);
    await _tap(tester, find.text('Nadia'));
    expect(find.text('Merchant home'), findsOneWidget);
    expect(session.account.identity, 'nadia');
    expect(session.account.canSwitch, isFalse);
  });

  testWidgets('merchant signup carries entered store and email through OTP', (
    tester,
  ) async {
    final session = await _start(tester);
    await _tap(tester, find.text('Daftar'));
    await _tap(tester, find.text('Mitra Toko'));
    expect(find.text('Nama toko'), findsOneWidget);
    expect(find.byType(OutlinedButton), findsNWidgets(3));
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, 'Toko Rini');
    await tester.enterText(fields.at(1), 'mawar@example.com');
    await tester.enterText(fields.at(2), 'Test1234');
    await tester.enterText(fields.last, 'Test1234');
    await _tap(tester, find.text('Daftar'));
    expect(find.text('Email sudah digunakan.'), findsOneWidget);
    expect(find.byType(OtpPage), findsNothing);
    await tester.enterText(fields.at(1), 'rini@example.com');
    await _tap(tester, find.text('Daftar'));
    expect(find.byType(OtpPage), findsOneWidget);
    expect(session.account.identity, 'vincent');
    await _verify(tester);
    expect(find.text('Store setup'), findsOneWidget);
    expect(session.account.storeName, 'Toko Rini');
    expect(session.account.email, 'rini@example.com');
    expect(session.account.isMerchant, isTrue);
    expect(session.account.canSwitch, isFalse);
  });

  testWidgets(
    'social signup respects the chosen role, including cancellation',
    (tester) async {
      final session = await _start(tester);
      await _tap(tester, find.text('Daftar'));
      await _tap(tester, find.text('Pembeli'));
      await _tap(tester, find.byType(OutlinedButton).last);
      await _tap(tester, find.text('Nadia'));
      await _verify(tester);
      expect(find.text('Area'), findsOneWidget);
      final nav = tester.state<NavigatorState>(find.byType(Navigator))..pop();
      await tester.pumpAndSettle();
      expect(session.account.identity, 'vincent');
      await _tap(tester, find.text('Verifikasi'));
      nav.pop('Medan Kota');
      await tester.pumpAndSettle();
      expect(find.text('Buyer home'), findsOneWidget);
      expect(session.account.isMerchant, isFalse);
      expect(session.account.canSwitch, isFalse);
      expect(session.account.name, 'Nadia');
      expect(session.area, 'Medan Kota');
    },
  );
}
