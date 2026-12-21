import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/order_detail_page.dart';
import 'package:pangankita/features/orders/reports/order_report_preview_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';

const _entry = 'Laporkan masalah (contoh)';
const _check = 'Periksa isian';
const _addAttachment = 'Tambah foto contoh';
const _sendOption = 'Simulasi pengiriman laporan';
const _photoOption = 'Simulasi unggah foto gagal';
const _send = 'Simulasikan pengiriman';
const _sending = 'Simulasi mengirim…';
const _failed = 'Laporan belum terkirim · simulasi';
const _photoFailed = 'Foto gagal diunggah · simulasi';
const _noPhoto = 'Simulasikan kirim tanpa foto';
const _exampleInput = 'Kemasan contoh terlihat kurang rapat.';
const _checked = 'Isian contoh sudah lengkap. Tidak ada laporan yang dikirim.';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('order navigation opens and dismisses its own example form', (
    tester,
  ) async {
    await _openFromOrder(tester);

    final form = find.byType(OrderReportPreviewPage);
    expect(
      tester.widget<OrderReportPreviewPage>(form).food,
      DemoFood.examples.first,
    );
    expect(
      ModalRoute.of(tester.element(form))?.settings.name,
      AppRoutes.orderReportPreview,
    );
    expect(find.text('1 × ${DemoFood.examples.first.title}'), findsOneWidget);
    expect(find.text(DemoFood.examples.first.merchant), findsOneWidget);
    expect(find.text('DEMO-BUNS · Pemeriksaan lokal'), findsOneWidget);
    expect(find.textContaining('#PK-'), findsNothing);
    final input = find.byType(TextFormField);
    await _show(tester, input);
    await tester.enterText(input, 'Kemasan contoh perlu diperiksa.');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _tap(tester, find.text(_addAttachment));
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(OrderDetailPage), findsOneWidget);

    await _tap(tester, find.text(_entry));
    expect(find.text('Kemasan contoh perlu diperiksa.'), findsNothing);
    expect(find.text(_addAttachment), findsOneWidget);
    expect(find.byTooltip('Hapus foto contoh'), findsNothing);
  });

  testWidgets('missing and short answers never complete the preview', (
    tester,
  ) async {
    await _pumpForm(tester);
    await _tap(tester, find.text(_check));
    expect(find.text('Pilih jenis masalah.'), findsOneWidget);
    expect(find.text('Pilih solusi yang diharapkan.'), findsOneWidget);
    expect(find.text(_checked), findsNothing);

    final quality = find.text('Kualitas makanan');
    await _tap(tester, quality);
    expect(tester.widget<Text>(quality).style?.color, PanganKitaColors.inkDeep);
    await _tap(tester, find.text('Pengembalian dana'));
    final input = find.byType(TextFormField);
    await _show(tester, input);
    await tester.enterText(input, '  123456789  ');
    await _tap(tester, find.text(_check));
    expect(find.text(_checked), findsNothing);

    await tester.enterText(input, '1234567890');
    await _tap(tester, find.text(_check));
    expect(find.text(_checked), findsOneWidget);
    expect(find.byType(OrderReportPreviewPage), findsOneWidget);
    expect(find.text('1234567890'), findsOneWidget);
  });

  testWidgets('one optional sample illustration can be added and removed', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    try {
      await _pumpForm(tester);
      final preview = _attachmentContent(
        find.bySemanticsLabel('Ilustrasi contoh'),
      );
      final add = _attachmentContent(
        find.widgetWithText(OutlinedButton, _addAttachment),
      );
      final remove = _attachmentContent(find.byTooltip('Hapus foto contoh'));

      expect(preview, findsNothing);
      expect(_attachmentContent(find.byType(Image)), findsNothing);
      expect(
        tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
        PreviewPhoto.buns,
      );
      expect(tester.getSize(add).height, greaterThanOrEqualTo(48));
      await _tap(tester, add);
      expect(preview, findsOneWidget);
      expect(tester.widget<OutlinedButton>(add).onPressed, isNull);
      expect(tester.getSize(remove).height, greaterThanOrEqualTo(48));
      await _tap(tester, remove);
      expect(preview, findsNothing);
      expect(tester.widget<OutlinedButton>(add).onPressed, isNotNull);
    } finally {
      semantics.dispose();
    }
  });

  testWidgets('large text puts the photo button below the sample image', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 740);
    addTearDown(tester.view.reset);
    await _pumpForm(tester, scale: 1.6);
    final add = find.widgetWithText(OutlinedButton, _addAttachment);
    await _tap(tester, add);
    await _show(tester, add);
    final remove = find.byTooltip('Hapus foto contoh');
    expect(
      tester.getTopLeft(add).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(remove).dy),
    );
    expect(
      tester.getSize(find.text(_addAttachment)).height,
      lessThanOrEqualTo(40),
    );
    expect(tester.getSize(add).height, greaterThanOrEqualTo(48));
    await _tap(tester, remove);
    expect(tester.widget<OutlinedButton>(add).onPressed, isNotNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the selected fixture supplies the normal order context', (
    tester,
  ) async {
    final food = DemoFood.examples[1];
    final nav = await _pumpApp(tester);
    nav.pushNamed<void>(AppRoutes.orderReportPreview, arguments: food).ignore();
    await tester.pumpAndSettle();

    expect(find.text('DEMO-SOTO · Pemeriksaan lokal'), findsOneWidget);
    expect(find.text('1 × ${food.title}'), findsOneWidget);
    expect(find.text(food.merchant), findsOneWidget);
    expect(
      tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
      PreviewPhoto.soto,
    );
    expect(find.textContaining(DemoFood.examples.first.title), findsNothing);
  });

  for (final option in [_sendOption, _photoOption]) {
    testWidgets('390×844 keeps recovery actions visible for $option', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
      addTearDown(tester.view.reset);
      await _openFromOrder(tester);
      await _completeDemoForm(tester);
      await _tap(tester, find.text(_addAttachment));
      await _selectDemo(tester, option);
      if (option == _sendOption) {
        await _startSimulation(tester, _send);
        await _completeAttempt(tester);
      }
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .jumpTo(0);
      await tester.pumpAndSettle();
      final draft = find.widgetWithText(
        OutlinedButton,
        'Simpan draf di sesi ini',
      );
      expect(draft.hitTestable(), findsOneWidget);
      expect(tester.getBottomLeft(draft).dy, lessThanOrEqualTo(824));
      expect(find.text(_exampleInput), findsOneWidget);
    });
  }

  testWidgets(
    'a filled 390×844 report keeps the primary check above the fold',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetPadding);
      await _openFromOrder(tester);
      await _completeDemoForm(tester);
      await _tap(tester, find.text(_addAttachment));
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .jumpTo(0);
      await tester.pumpAndSettle();

      final action = find.widgetWithText(FilledButton, _check);
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getBottomLeft(action).dy, lessThanOrEqualTo(824));
      expect(tester.getSize(action).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('unknown route argument shows no form or customer data', (
    tester,
  ) async {
    final nav = await _pumpApp(tester);
    nav.pushNamed<void>(AppRoutes.orderReportPreview, arguments: 103).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(OrderReportPreviewPage), findsNothing);
    expect(find.text('Contoh pesanan tidak tersedia.'), findsOneWidget);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('report form fits $width at 1.6× with keyboard insets', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 760);
      tester.view.viewInsets = const FakeViewPadding(bottom: 250);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpForm(tester, scale: 1.6);
      final button = find.widgetWithText(FilledButton, _check);
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
      expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, title, action) in [
    (const Locale('en'), 'Report a problem', 'Check details'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '报告问题',
      '检查内容',
    ),
  ]) {
    testWidgets('form and action are localized in $locale', (tester) async {
      await _pumpForm(tester, locale: locale);
      expect(find.text(title), findsOneWidget);
      final button = find.widgetWithText(FilledButton, action);
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
    });
  }

  testWidgets(
    'customer form simulates sending and keeps a draft only while open',
    (tester) async {
      await _openFromOrder(tester);
      await _completeDemoForm(tester);
      await _tap(tester, find.text(_addAttachment));
      await _selectDemo(tester, _sendOption);
      await _startSimulation(tester, _send);

      final progress = find.widgetWithText(FilledButton, _sending);
      expect(find.text('1 lampiran contoh'), findsOneWidget);
      expect(tester.widget<FilledButton>(progress).onPressed, isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text(_exampleInput), findsOneWidget);
      expect(find.text(_failed), findsNothing);
      await _completeAttempt(tester);

      expect(find.text(_failed), findsOneWidget);
      expect(find.text('DEMO-BUNS · Pemeriksaan lokal'), findsOneWidget);
      expect(find.text(_exampleInput), findsOneWidget);
      expect(
        _attachmentContent(find.bySemanticsLabel('Ilustrasi contoh')),
        findsOneWidget,
      );
      await _startSimulation(tester, 'Simulasikan kirim ulang');
      await _completeAttempt(tester);

      expect(find.text(_failed), findsOneWidget);
      await _tap(tester, find.text('Simpan draf di sesi ini'));
      expect(find.text(_failed), findsNothing);
      expect(find.text(_exampleInput), findsOneWidget);
      expect(
        find.text('Isian tetap di formulir ini sampai halaman ditutup.'),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await _tap(tester, find.text(_check));
      expect(find.text(_checked), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await _selectDemo(tester, _sendOption);
      await _startSimulation(tester, _send);
      await tester.tap(find.byType(BackButton));
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(find.byType(OrderDetailPage), findsOneWidget);
      expect(tester.takeException(), isNull);
      await _tap(tester, find.text(_entry));
      expect(find.text(_exampleInput), findsNothing);
      expect(find.text(_addAttachment), findsOneWidget);
    },
  );

  testWidgets(
    'photo failure may retry, remove, or proceed without an actual file',
    (tester) async {
      await _pumpForm(tester);
      await _selectDemo(tester, _photoOption);
      expect(find.text(_photoFailed), findsOneWidget);
      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
      expect(_attachmentContent(find.byType(Image)), findsNothing);
      await _tap(tester, find.text('Coba lagi'));
      expect(find.text(_photoFailed), findsNothing);
      expect(
        _attachmentContent(find.bySemanticsLabel('Ilustrasi contoh')),
        findsOneWidget,
      );
      expect(
        find.text(
          'Ilustrasi siap dalam simulasi. Tidak ada foto yang diunggah.',
        ),
        findsOneWidget,
      );

      await _selectDemo(tester, _photoOption);
      await _tap(tester, find.widgetWithText(OutlinedButton, 'Hapus'));
      expect(find.text(_photoFailed), findsNothing);
      expect(find.text(_addAttachment), findsOneWidget);

      await _selectDemo(tester, _photoOption);
      await _tap(tester, find.text(_noPhoto));
      expect(find.text('Pilih jenis masalah.'), findsOneWidget);
      expect(find.text(_sending), findsNothing);
      await _completeDemoForm(tester);
      await _startSimulation(tester, _noPhoto);
      expect(find.text(_addAttachment), findsOneWidget);
      expect(
        _attachmentContent(find.bySemanticsLabel('Ilustrasi contoh')),
        findsNothing,
      );
      await _completeAttempt(tester);
      expect(find.text(_failed), findsOneWidget);
      expect(find.text(_exampleInput), findsOneWidget);
    },
  );

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('report simulations fit $width at 1.6× with keyboard insets', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 760);
      tester.view.viewInsets = const FakeViewPadding(bottom: 175);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpForm(tester, scale: 1.6, reduceMotion: true);
      await _selectDemo(tester, _photoOption);
      final retry = find.widgetWithText(OutlinedButton, 'Coba lagi');
      await _show(tester, retry);
      expect(retry.hitTestable(), findsOneWidget);
      await _completeDemoForm(tester);
      await _startSimulation(tester, _noPhoto);
      final progress = tester.widget<CircularProgressIndicator>(
        find.byType(CircularProgressIndicator),
      );
      expect(progress.value, isNotNull);
      expect(tester.takeException(), isNull);
      await _completeAttempt(tester);
      final button = find.widgetWithText(
        FilledButton,
        'Simulasikan kirim ulang',
      );
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
      expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, menu, photoAction, status, noPhoto) in [
    (
      const Locale('en'),
      'Report simulation options',
      'Simulate a photo upload failure',
      'Photo upload failed · simulation',
      'Simulate sending without a photo',
    ),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '报告模拟选项',
      '模拟照片上传失败',
      '照片上传失败 · 模拟',
      '模拟不附照片发送',
    ),
  ]) {
    testWidgets('photo simulation is localized in $locale', (tester) async {
      await _pumpForm(tester, locale: locale);
      await _selectDemo(tester, photoAction, menu: menu);
      expect(find.text(status), findsOneWidget);
      final button = find.widgetWithText(FilledButton, noPhoto);
      await _show(tester, button);
      expect(button.hitTestable(), findsOneWidget);
    });
  }
}

Finder _attachmentContent(Finder child) => find.descendant(
  of: find.byKey(const ValueKey('order-report-attachment')),
  matching: child,
);

Future<void> _openFromOrder(WidgetTester tester) async {
  final nav = await _pumpApp(tester);
  nav.pushNamed<void>(AppRoutes.home).ignore();
  await tester.pumpAndSettle();
  final orders = find.descendant(
    of: find.byType(AppBottomNavigation),
    matching: find.text('Pesanan'),
  );
  await tester.tap(orders);
  await tester.pumpAndSettle();
  await _tap(tester, find.text('Detail Pesanan').first);
  await _tap(tester, find.text(_entry));
}

Future<NavigatorState> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  return tester.state<NavigatorState>(find.byType(Navigator));
}

Future<void> _pumpForm(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
  bool reduceMotion = false,
}) => tester.pumpWidget(
  MaterialApp(
    theme: PanganKitaTheme.light,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    locale: locale,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(scale),
        disableAnimations: reduceMotion,
      ),
      child: child ?? const SizedBox.shrink(),
    ),
    home: OrderReportPreviewPage(food: DemoFood.examples.first),
  ),
);

Future<void> _tap(WidgetTester tester, Finder target) async {
  await _show(tester, target);
  await tester.tap(target);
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

Future<void> _selectDemo(
  WidgetTester tester,
  String choice, {
  String menu = 'Opsi simulasi laporan',
}) async {
  await _tap(tester, find.byTooltip(menu));
  await _tap(
    tester,
    find.descendant(
      of: find.byWidgetPredicate((widget) => widget is PopupMenuItem<Object?>),
      matching: find.text(choice),
    ),
  );
}

Future<void> _completeDemoForm(WidgetTester tester) async {
  await _tap(tester, find.text('Kualitas makanan'));
  await _tap(tester, find.text('Pengembalian dana'));
  final input = find.byType(TextFormField);
  await _show(tester, input);
  await tester.enterText(input, _exampleInput);
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
}

Future<void> _startSimulation(WidgetTester tester, String action) async {
  final button = find.widgetWithText(FilledButton, action);
  await _show(tester, button);
  await tester.tap(button);
  await tester.pump();
  expect(find.text(_sending), findsOneWidget);
}

Future<void> _completeAttempt(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}
