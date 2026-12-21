import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/store_setup/merchant_store_setup_page.dart';
import 'package:pangankita/i18n/i18n.dart';

import '../../helpers/font_test_utils.dart';
import '../../helpers/surplus_test_utils.dart' show openMerchantDashboard;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets(
    'merchant Toko opens setup and retains saved values for its session',
    (tester) async {
      await tester.pumpWidget(const PanganKitaApp());
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .pushNamed<void>(AppRoutes.home)
          .ignore();
      await tester.pumpAndSettle();
      await _openSurplus(tester);
      await tester.tap(find.text('Toko'));
      await tester.pumpAndSettle();

      expect(find.byType(MerchantStoreSetupPage), findsOneWidget);
      expect(find.text('2 dari 3 bagian selesai'), findsOneWidget);
      final note = find.byType(TextField);
      await _show(tester, note);
      await tester.enterText(note, 'Ambil contoh di meja depan.');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      final continueButton = find.text('Simpan dan lanjutkan');
      await _show(tester, continueButton);
      await tester.tap(continueButton);
      await tester.pumpAndSettle();
      expect(find.text('Kelola surplus'), findsOneWidget);

      await tester.tap(find.text('Pesanan').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Toko'));
      await tester.pumpAndSettle();
      expect(find.text('3 dari 3 bagian selesai'), findsOneWidget);
      await _show(tester, note);
      expect(
        tester.widget<TextField>(note).controller?.text,
        'Ambil contoh di meja depan.',
      );
      await _leaveSetup(tester);
      await tester.tap(find.text('Surplus').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Toko'));
      await tester.pumpAndSettle();
      await _show(tester, note);
      expect(
        tester.widget<TextField>(note).controller?.text,
        'Ambil contoh di meja depan.',
      );
      await _leaveSetup(tester);
      await tester.tap(
        find.widgetWithIcon(IconButton, Icons.storefront_outlined).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('3 dari 3 bagian selesai'), findsOneWidget);
      expect(
        tester.widget<TextField>(note).controller?.text,
        'Ambil contoh di meja depan.',
      );

      await _leaveSetup(tester);
      await tester.tap(find.byTooltip('Kembali ke Home pembeli'));
      await tester.pumpAndSettle();
      await _openSurplus(tester);
      await tester.tap(find.text('Toko'));
      await tester.pumpAndSettle();
      expect(find.text('3 dari 3 bagian selesai'), findsOneWidget);
      expect(find.text('Ambil contoh di meja depan.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('setup leaves the app-owned offer draft intact', (tester) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();
    await _openSurplus(tester);

    final add = find.text('Tambah makanan');
    await tester.tap(add);
    await tester.pumpAndSettle();
    final name = find.byType(TextFormField).first;
    await _show(tester, name);
    await tester.enterText(name, 'Roti draf integrasi');
    await tester.tap(find.text('Simpan draf'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Toko'));
    await tester.pumpAndSettle();
    final setup = find.byType(MerchantStoreSetupPage);
    expect(setup, findsOneWidget);
    final next = find.text('Simpan dan lanjutkan');
    await _show(tester, next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    final dashboard = find.text('Kelola surplus');
    expect(dashboard, findsOneWidget);
    ScaffoldMessenger.of(tester.element(dashboard)).removeCurrentSnackBar();
    await tester.pumpAndSettle();

    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(find.text('Roti draf integrasi'), findsOneWidget);
    expect(find.textContaining('Draf tersimpan'), findsOneWidget);
  });

  for (final arguments in <Object?>[null, 'not a setup draft']) {
    testWidgets(
      'direct setup accepts registration but rejects invalid args ($arguments)',
      (tester) async {
        await tester.pumpWidget(const PanganKitaApp());
        await tester.pump(const Duration(seconds: 2));
        await tester.pumpAndSettle();
        tester
            .state<NavigatorState>(find.byType(Navigator))
            .pushNamed<void>(
              AppRoutes.merchantStoreSetupPreview,
              arguments: arguments,
            )
            .ignore();
        await tester.pumpAndSettle();
        await tester.tap(find.text('Simpan'));
        await tester.pumpAndSettle();

        if (arguments == null) {
          expect(find.text('3 dari 3 bagian selesai'), findsOneWidget);
          final page = tester.widget<MerchantStoreSetupPage>(
            find.byType(MerchantStoreSetupPage),
          );
          expect(page.session?.setup, isNotNull);
          expect(page.session?.storeName, 'Toko Roti Sore');
          await _show(tester, find.text('Simpan dan lanjutkan'));
          await tester.tap(find.text('Simpan dan lanjutkan'));
          await tester.pumpAndSettle();
          expect(find.byType(MerchantStoreSetupPage), findsNothing);
          return;
        }
        const unavailable = 'Buka persiapan dari halaman toko.';
        expect(find.text(unavailable), findsOneWidget);
        expect(find.text('3 dari 3 bagian selesai'), findsNothing);

        final setup = find.byType(MerchantStoreSetupPage);
        ScaffoldMessenger.of(tester.element(setup)).removeCurrentSnackBar();
        await tester.pumpAndSettle();
        final next = find.text('Simpan dan lanjutkan');
        await _show(tester, next);
        await tester.tap(next);
        await tester.pumpAndSettle();
        expect(setup, findsOneWidget);
        expect(find.text(unavailable), findsOneWidget);
        expect(find.text('3 dari 3 bagian selesai'), findsNothing);
      },
    );
  }

  testWidgets(
    'pickup time is editable and only a valid same-day interval saves',
    (tester) async {
      final draft = MerchantPreviewSession();
      await _pumpSetup(tester, draft: draft);
      await _chooseStart(tester, previous: '18.00', hour: '21');
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();
      expect(find.textContaining('pada hari yang sama'), findsWidgets);
      expect(draft.setup, isNull);

      await _chooseStart(tester, previous: '21.00', hour: '20');
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();
      expect(draft.setup, isNull);

      await _chooseStart(tester, previous: '20.00', hour: '19');
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();
      expect(draft.setup?.start, const TimeOfDay(hour: 19, minute: 0));
      expect(draft.setup?.end, const TimeOfDay(hour: 20, minute: 0));
      expect(find.text('3 dari 3 bagian selesai'), findsOneWidget);
    },
  );

  testWidgets(
    'new store setup counts only valid sections and respects cancel',
    (tester) async {
      final draft = MerchantPreviewSession()
        ..storeName = ''
        ..location = '';
      addTearDown(draft.dispose);
      await _pumpSetup(tester, draft: draft);
      expect(find.text('0 dari 3 bagian selesai'), findsOneWidget);
      expect(find.text('1. Profil toko'), findsOneWidget);
      expect(find.text('2. Lokasi pengambilan'), findsOneWidget);
      expect(find.text('3. Jam pengambilan'), findsOneWidget);
      final fill = find.widgetWithText(TextButton, 'Isi');
      expect(fill, findsNWidgets(2));
      await tester.tap(fill.first);
      await tester.pumpAndSettle();
      final fields = find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextFormField),
      );
      expect(fields, findsNWidgets(2));
      expect(
        tester.getTopLeft(fields.last).dy -
            tester.getBottomLeft(fields.first).dy,
        closeTo(18, 0.01),
      );
      final save = find.widgetWithText(FilledButton, 'Simpan');
      expect(tester.widget<FilledButton>(save).onPressed, isNull);
      await tester.enterText(fields.first, 'Toko awal');
      await tester.tap(find.byType(OutlinedButton).last);
      await tester.pumpAndSettle();
      expect(find.text('0 dari 3 bagian selesai'), findsOneWidget);
      expect(draft.storeName, isEmpty);
      for (final (index, text) in ['Toko roti', 'Medan'].indexed) {
        await tester.tap(fill.first);
        await tester.pumpAndSettle();
        await tester.enterText(fields.first, text);
        await tester.pumpAndSettle();
        await tester.tap(save);
        await tester.pumpAndSettle();
        expect(find.text('${index + 1} dari 3 bagian selesai'), findsOneWidget);
      }
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();
      expect(find.text('3 dari 3 bagian selesai'), findsOneWidget);
      expect(draft.storeName, 'Toko roti');
      expect(draft.location, 'Medan');
    },
  );

  testWidgets('profile and pickup edits are discarded by Later', (
    tester,
  ) async {
    final draft = MerchantPreviewSession();
    await _pumpSetup(tester, draft: draft);
    final edits = tester.widgetList<TextButton>(
      find.widgetWithText(TextButton, 'Ubah'),
    );
    expect(edits, hasLength(2));
    expect(edits.every((button) => button.onPressed != null), isTrue);
    for (var index = 0; index < 2; index++) {
      final button = find.widgetWithText(TextButton, 'Ubah').at(index);
      await _show(tester, button);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      final dialog = find.byType(AlertDialog);
      final field = find
          .descendant(of: dialog, matching: find.byType(TextFormField))
          .first;
      final value = index == 0 ? 'Roti lokal' : 'Medan Barat';
      await tester.enterText(field, value);
      await tester.tap(
        find.descendant(of: dialog, matching: find.text('Simpan')),
      );
      await tester.pumpAndSettle();
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .jumpTo(0);
      await tester.pumpAndSettle();
      expect(find.text(value), findsOneWidget);
      expect(draft.storeName, isNull);
      expect(draft.location, isNull);
    }
    expect(find.textContaining('Jl.'), findsNothing);
    final note = find.byType(TextField);
    await _show(tester, note);
    await tester.enterText(note, 'Jangan simpan catatan uji ini.');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    final later = find.text('Lanjut nanti');
    await _show(tester, later);
    await tester.tap(later);
    await tester.pumpAndSettle();
    expect(find.text('Kelola surplus'), findsOneWidget);
    expect(draft.storeName, isNull);
    expect(draft.location, isNull);
    expect(draft.setup, isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('setup fits width $width, 1.6x text and keyboard insets', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 760);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpSetup(tester, scale: 1.6);
      final note = find.byType(TextField);
      await _show(tester, note);
      final label = find.text('Petunjuk untuk pelanggan');
      expect(
        tester.renderObject<RenderParagraph>(label).didExceedMaxLines,
        isFalse,
      );
      expect(
        tester.getBottomLeft(label).dy,
        lessThan(tester.getTopLeft(note).dy),
      );
      await tester.tap(note);
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pumpAndSettle();
      await _show(tester, note);
      await tester.enterText(note, 'Catatan contoh');
      expect(find.text('Catatan contoh'), findsOneWidget);
      tester.view.resetViewInsets();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await _show(tester, find.text('Simpan dan lanjutkan'));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, progress, action) in [
    (
      const Locale('en'),
      'Set up shop',
      '2 of 3 sections complete',
      'Save and continue',
    ),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '设置店铺',
      '已完成 2 项，共 3 项',
      '保存并继续',
    ),
  ]) {
    testWidgets('setup localizes required controls to $locale', (tester) async {
      await _pumpSetup(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      expect(find.text(progress), findsOneWidget);
      await _show(tester, find.text(action));
      expect(find.text(action), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Future<void> _chooseStart(
  WidgetTester tester, {
  required String previous,
  required String hour,
}) async {
  // The second time control may display the same time after a failed save.
  final button = find.widgetWithText(OutlinedButton, previous).first;
  await _show(tester, button);
  await tester.tap(button);
  await tester.pumpAndSettle();
  final dialog = find.byType(TimePickerDialog);
  final fields = find.descendant(of: dialog, matching: find.byType(TextField));
  expect(fields, findsNWidgets(2));
  for (final field in tester.widgetList<TextField>(fields)) {
    expect(field.decoration?.enabledBorder, isA<OutlineInputBorder>());
    expect(field.decoration?.focusedBorder, isA<OutlineInputBorder>());
  }
  await tester.enterText(fields.first, hour);
  await tester.enterText(fields.last, '00');
  final ok = MaterialLocalizations.of(tester.element(dialog)).okButtonLabel;
  await tester.tap(find.widgetWithText(TextButton, ok));
  await tester.pumpAndSettle();
}

Future<void> _openSurplus(WidgetTester tester) async {
  await openMerchantDashboard(tester);
}

Future<void> _leaveSetup(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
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

Future<void> _pumpSetup(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
  MerchantPreviewSession? draft,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: PanganKitaTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      routes: {
        AppRoutes.merchantSurplusPreview: (context) =>
            const Scaffold(body: Text('Kelola surplus')),
      },
      home: MerchantStoreSetupPage(session: draft),
    ),
  );
  await tester.pumpAndSettle();
}
