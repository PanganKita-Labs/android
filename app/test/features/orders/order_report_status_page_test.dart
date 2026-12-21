import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/order_detail_page.dart';
import 'package:pangankita/features/orders/order_help_sheet.dart';
import 'package:pangankita/features/orders/reports/order_report_status_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

import '../../helpers/font_test_utils.dart';

const _previewEntry = 'Laporkan masalah';
const _reportStatus = 'Status laporan';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadBrandFonts);

  testWidgets('order help links a submitted report to that same purchase', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushNamed<void>(AppRoutes.home)
        .ignore();
    await tester.pumpAndSettle();

    await _tap(tester, 'Pesanan');
    final detail = find.text('Detail Pesanan');
    if (detail.evaluate().isEmpty) {
      await tester.scrollUntilVisible(detail, 150);
    }
    await tester.ensureVisible(detail.first);
    await tester.tap(detail.first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Buka Bantuan Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text(_previewEntry), findsNothing);
    await _tap(tester, 'Pesanan tidak sesuai');
    expect(
      find.text('Laporkan masalah dan sertakan rincian pesanan.'),
      findsOneWidget,
    );
    await _tap(tester, _previewEntry);
    await _fileReport(tester);

    final report = find.byType(OrderReportStatusPage);
    expect(report, findsOneWidget);
    expect(
      ModalRoute.of(tester.element(report))?.settings.name,
      AppRoutes.orderReportStatusPreview,
    );
    expect(find.text(_reportStatus), findsOneWidget);
    expect(find.text('LP-0241 · Pesanan MWR-028'), findsOneWidget);
    expect(find.textContaining('Mawar'), findsOneWidget);
    await tester.tap(
      find.descendant(of: report, matching: find.byType(BackButton)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(OrderHelpSheet), findsOneWidget);
    expect(find.text('Hubungi CS'), findsOneWidget);
  });

  testWidgets(
    'the timeline and example refund never claim a financial result',
    (tester) async {
      await _pumpPreview(tester);
      final events = [
        'Laporan diterima',
        'Bukti sedang diperiksa',
        'Keputusan laporan',
      ].map((event) => tester.getTopLeft(find.text(event)).dy).toList();
      expect(events, orderedEquals([...events]..sort()));
      expect(find.text('Mawar Coconut Buns · 1 paket kurang'), findsOneWidget);
      expect(find.text('Belum diputuskan'), findsOneWidget);
      expect(find.textContaining('dana diterima'), findsNothing);
      expect(find.byType(TextField), findsNothing);
    },
  );

  for (final (size, scale) in <(Size, double)>[
    (const Size(390, 844), 1),
    (const Size(320, 740), 1.6),
  ]) {
    testWidgets(
      'review timeline connectors follow the markers at ${size.width}',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        tester.view.padding = const FakeViewPadding(top: 24, bottom: 16);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetPadding);
        await _pumpPreview(tester, scale: scale);

        final received = find.byIcon(Icons.check_circle);
        final review = find.byIcon(Icons.radio_button_checked);
        final decision = find.byIcon(Icons.radio_button_unchecked);
        final solid = find.descendant(
          of: find.ancestor(of: received, matching: find.byType(Stack)).first,
          matching: find.byType(ColoredBox),
        );
        final dashed = find.descendant(
          of: find.ancestor(of: review, matching: find.byType(Stack)).first,
          matching: find.byType(CustomPaint),
        );
        expect(
          tester.widget<ColoredBox>(solid).color,
          PanganKitaColors.brandPrimaryStrong,
        );
        expect(
          dashed,
          paints
            ..rect(
              rect: const Rect.fromLTWH(0, 0, 2, 4),
              color: PanganKitaColors.navigationInactive,
            )
            ..rect(
              rect: const Rect.fromLTWH(0, 8, 2, 4),
              color: PanganKitaColors.navigationInactive,
            ),
        );
        expect(tester.getCenter(dashed).dx, tester.getCenter(review).dx);
        expect(tester.getCenter(dashed).dx, tester.getCenter(decision).dx);
        expect(
          tester.getTopLeft(dashed).dy,
          greaterThan(tester.getBottomLeft(review).dy),
        );
        expect(
          tester.getBottomLeft(dashed).dy,
          lessThan(tester.getTopLeft(decision).dy),
        );
        if (scale > 1) {
          final copy = find.text('Rincian diperiksa bersama toko.');
          expect(tester.getSize(copy).height, greaterThan(32));
        } else {
          final badge = find.ancestor(
            of: find.text('Belum diputuskan'),
            matching: find.byType(Chip),
          );
          expect(tester.getSize(badge).height, lessThanOrEqualTo(32));
          expect(
            find.text('Mawar Coconut Buns · 1 paket kurang').hitTestable(),
            findsOneWidget,
          );
          expect(find.text('Lihat').hitTestable(), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets(
    'opens a built-in attachment illustration, then returns to the same status',
    (tester) async {
      await _pumpPreview(tester);
      await _tap(tester, 'Lihat');
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Lampiran'), findsOneWidget);
      expect(
        tester.widget<PreviewThumbnail>(find.byType(PreviewThumbnail)).photo,
        PreviewPhoto.package,
      );
      final image = tester.widget<Image>(find.byType(Image));
      expect(image.image, isA<AssetImage>());
      expect(
        (image.image as AssetImage).assetName,
        'assets/prototype/preview-food-grid.webp',
      );
      await _tap(tester, 'Tutup');
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Sedang ditinjau'), findsOneWidget);
    },
  );

  testWidgets('adding information or seeking help never sends anything', (
    tester,
  ) async {
    await _pumpPreview(tester);
    await _tap(tester, 'Tambahkan informasi');
    expect(find.text('Foto kemasan diperlukan'), findsOneWidget);
    await _selectStatus(tester, 'Sedang ditinjau');
    await _tap(tester, 'Hubungi bantuan');
    expect(find.text('Help'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('report fits width $width and 1.6x text', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 700);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await _pumpPreview(tester, scale: 1.6);
      expect(find.text(_reportStatus), findsOneWidget);
      await _tap(tester, 'Lihat');
      expect(tester.takeException(), isNull);
      await _tap(tester, 'Tutup');
      final bottomAction = find.text('Hubungi bantuan');
      await _show(tester, bottomAction);
      expect(bottomAction.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (locale, heading, review, pending) in [
    (const Locale('en'), 'Report status', 'Under review', 'Decision pending'),
    (
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      '报告状态',
      '审核中',
      '尚未作出决定',
    ),
  ]) {
    testWidgets('report headings and decision localized in $locale', (
      tester,
    ) async {
      await _pumpPreview(tester, locale: locale);
      expect(find.text(heading), findsOneWidget);
      expect(find.text(review), findsOneWidget);
      expect(find.text(pending), findsOneWidget);
    });
  }

  testWidgets('report requests more evidence and closes only on confirmation', (
    tester,
  ) async {
    await _openFromActualOrder(tester);
    final detail = find.byType(OrderDetailPage, skipOffstage: false);
    expect(detail, findsOneWidget);
    final originalOrder = ModalRoute.of(tester.element(detail));

    await _selectStatus(tester, 'Perlu informasi tambahan');
    expect(find.text('Foto kemasan diperlukan'), findsOneWidget);
    expect(find.text('Belum diputuskan'), findsOneWidget);
    expect(find.text('Pengembalian dana diterima'), findsNothing);

    await _selectStatus(tester, 'Konfirmasi penerimaan');
    expect(find.byType(AlertDialog), findsOneWidget);
    await _tap(tester, 'Konfirmasi');
    expect(find.text('Laporan selesai'), findsOneWidget);
    expect(find.text('Pengembalian dana diterima'), findsOneWidget);
    expect(find.text('Rp32.000'), findsOneWidget);
    final session = DemoSession.read(
      tester.element(find.byType(OrderReportStatusPage)),
    )!;
    expect(session.reports['MWR-028']?.closed, isTrue);
    expect(
      session.reports['MWR-028']?.details,
      'Saya hanya menerima satu dari dua paket.',
    );
    expect(find.text('Foto kemasan diperlukan'), findsNothing);
    await _tap(tester, 'Masih ada masalah?');
    expect(find.byType(OrderReportStatusPage), findsNothing);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(OrderReportStatusPage), findsOneWidget);
    await _tap(tester, 'Kembali ke pesanan');

    expect(find.byType(OrderReportStatusPage), findsNothing);
    expect(find.byType(OrderHelpSheet), findsNothing);
    expect(
      ModalRoute.of(tester.element(find.byType(OrderDetailPage))),
      same(originalOrder),
    );
  });

  testWidgets(
    'canceling a reply discards input, valid reply updates this report',
    (tester) async {
      await _pumpPreview(tester);
      await _selectStatus(tester, 'Perlu informasi tambahan');
      for (final action in ['Tambahkan informasi', 'Balas tanpa foto']) {
        await _tap(tester, action);
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.byType(TextField), findsOneWidget);
        expect(
          find.byType(PreviewThumbnail),
          action == 'Balas tanpa foto' ? findsNothing : findsOneWidget,
        );
        if (action == 'Balas tanpa foto') {
          expect(
            tester
                .widget<FilledButton>(
                  find.widgetWithText(FilledButton, 'Kirim'),
                )
                .onPressed,
            isNull,
          );
        }
        await tester.enterText(find.byType(TextField), 'Draf');
        await _tap(tester, 'Batal');
        expect(find.text('Draf'), findsNothing);
      }
      expect(find.text('Foto kemasan diperlukan'), findsOneWidget);
      await _tap(tester, 'Balas tanpa foto');
      await tester.enterText(find.byType(TextField), 'Satu paket');
      await _tap(tester, 'Kirim');
      expect(find.text('Satu paket'), findsOneWidget);
      expect(find.text('Bukti sedang diperiksa'), findsOneWidget);
      expect(find.text('Foto kemasan diperlukan'), findsNothing);
    },
  );

  for (final width in [320.0, 360.0, 390.0, 412.0]) {
    testWidgets('report preview states fit $width and 1.6x text', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 680);
      tester.view.viewInsets = const FakeViewPadding(bottom: 140);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      await _pumpPreview(tester, scale: 1.6);
      await _selectStatus(tester, 'Perlu informasi tambahan');
      final reply = find.text('Balas tanpa foto');
      await _show(tester, reply);
      expect(reply.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);

      await _selectStatus(tester, 'Konfirmasi penerimaan');
      expect(find.byType(AlertDialog), findsOneWidget);
      await _tap(tester, 'Konfirmasi');
      expect(find.text('Pengembalian dana diterima'), findsOneWidget);
      final returnAction = find.text('Kembali ke pesanan');
      await _show(tester, returnAction);
      expect(returnAction.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (
        locale,
        menu,
        request,
        photo,
        confirmReceipt,
        confirm,
        closed,
        outcome,
      )
      in [
        (
          const Locale('en'),
          'Report options',
          'More information needed',
          'Packaging photo requested',
          'Confirm receipt',
          'Confirm',
          'Report closed',
          'Refund received',
        ),
        (
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
          '反馈选项',
          '需要补充信息',
          '需要包装照片',
          '确认收到',
          '确认',
          '报告已结束',
          '已收到退款',
        ),
      ]) {
    testWidgets('both example variants are localized in $locale', (
      tester,
    ) async {
      await _pumpPreview(tester, locale: locale);
      await _selectStatus(tester, request, menu: menu);
      expect(find.text(photo), findsOneWidget);
      await _selectStatus(tester, confirmReceipt, menu: menu);
      await _tap(tester, confirm);
      expect(find.text(closed), findsOneWidget);
      await _show(tester, find.text(outcome));
      expect(find.text(outcome), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

Future<void> _pumpPreview(
  WidgetTester tester, {
  Locale locale = const Locale('id'),
  double scale = 1,
}) => tester.pumpWidget(
  MaterialApp(
    theme: PanganKitaTheme.light,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: child ?? const SizedBox.shrink(),
    ),
    home: const OrderReportStatusPage(),
    routes: {AppRoutes.support: (_) => const Scaffold(body: Text('Help'))},
  ),
);

Future<void> _tap(WidgetTester tester, String label) async {
  final target = find.text(label);
  await _show(tester, target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _show(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      145,
      scrollable: find.byType(Scrollable).last,
    );
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}

Future<void> _openFromActualOrder(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(const PanganKitaApp());
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed<void>(AppRoutes.home)
      .ignore();
  await tester.pumpAndSettle();
  await _tap(tester, 'Pesanan');
  final detail = find.text('Detail Pesanan').first;
  await _show(tester, detail);
  await tester.tap(detail);
  await tester.pumpAndSettle();
  await tester.tap(find.byTooltip('Buka Bantuan Pesanan'));
  await tester.pumpAndSettle();
  await _tap(tester, 'Pesanan tidak sesuai');
  await _tap(tester, _previewEntry);
  await _fileReport(tester);
}

Future<void> _selectStatus(
  WidgetTester tester,
  String status, {
  String menu = 'Opsi laporan',
}) async {
  final options = find.byTooltip(menu);
  if (options.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      options,
      -145,
      scrollable: find.byType(Scrollable).last,
    );
  }
  await _show(tester, options);
  await tester.tap(options);
  await tester.pumpAndSettle();
  final choice = find.descendant(
    of: find.byWidgetPredicate((widget) => widget is PopupMenuItem<Object?>),
    matching: find.text(status),
  );
  await tester.tap(choice);
  await tester.pumpAndSettle();
}

Future<void> _fileReport(WidgetTester tester) async {
  await _tap(tester, 'Pesanan tidak sesuai');
  await _tap(tester, 'Pengembalian dana');
  await tester.enterText(
    find.byType(TextFormField),
    'Saya hanya menerima satu dari dua paket.',
  );
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  await _tap(tester, 'Tambah foto');
  await _tap(tester, 'Periksa isian');
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpAndSettle();
  await _tap(tester, 'Kirim laporan');
}
