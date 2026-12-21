import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:ui' show FramePhase, FrameTiming;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/features/onboarding/welcome_page.dart';
import 'package:pangankita/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized()
    ..framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('consumer and merchant frame timings', (tester) async {
    final frames = <FrameTiming>[];
    final windows = <Map<String, Object>>[];
    void collect(List<FrameTiming> batch) => frames.addAll(batch);
    binding.addTimingsCallback(collect);
    addTearDown(() => binding.removeTimingsCallback(collect));

    await app.main();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    final hz = View.of(nav.context).display.refreshRate;
    debugPrintSynchronously('PK start $hz profile=$kProfileMode');

    for (var cycle = 0; cycle < 6; cycle++) {
      await _runCycle(tester, nav, cycle, windows);
      debugPrintSynchronously('PK cycle $cycle');
      await tester.pump(const Duration(milliseconds: 500));
    }

    // The engine batches timings. Match timestamps, not callback delivery time.
    await tester.pump(const Duration(seconds: 2));
    await _exportTimings(windows, frames);
  });
}

Future<void> _runCycle(
  WidgetTester tester,
  NavigatorState nav,
  int cycle,
  List<Map<String, Object>> windows,
) async {
  final cache = PaintingBinding.instance.imageCache;

  Future<void> measure(String label, Future<void> Function() action) async {
    final start = developer.Timeline.now;
    await action();
    windows.add({
      'cycle': cycle,
      'journey': label,
      'start': start,
      'end': developer.Timeline.now,
      'bytes': cache.currentSizeBytes,
      'live': cache.liveImageCount,
      'pending': cache.pendingImageCount,
    });
  }

  Future<void> visit(String route) async {
    nav.pushNamed<void>(route).ignore();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 250));
    nav.pop();
    await tester.pumpAndSettle();
  }

  await measure('feed', () => _scrollFeed(tester, nav));
  await measure('food', () => visit(AppRoutes.foodInformation('buns')));
  await measure('support', () => visit(AppRoutes.support));
  await measure('merchant', () => _openEditor(tester, nav));

  final field = tester.state<EditableTextState>(
    find.byType(EditableText).first,
  );
  await measure('keyboard', () async {
    field.requestKeyboard();
    await tester.pump(const Duration(milliseconds: 750));
    await tester.pumpAndSettle();
  });
  await measure('typing', () => _typeName(tester, field));
  await measure('return', () async {
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 450));
    nav.pop();
    await tester.pumpAndSettle();
    nav.pop();
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
  });
}

Future<void> _scrollFeed(WidgetTester tester, NavigatorState nav) async {
  nav.pushNamed<void>(AppRoutes.home).ignore();
  await tester.pumpAndSettle();
  final list = find
      .descendant(of: find.byType(HomePage), matching: find.byType(Scrollable))
      .first;
  final position = tester.state<ScrollableState>(list).position;
  expect(position.maxScrollExtent, greaterThan(0));
  for (final target in [position.maxScrollExtent, 0.0]) {
    await position.animateTo(
      target,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOut,
    );
  }
  nav.pop();
  await tester.pumpAndSettle();
}

Future<void> _openEditor(WidgetTester tester, NavigatorState nav) async {
  nav.pushNamed<void>(AppRoutes.merchantSurplusPreview).ignore();
  await tester.pumpAndSettle();
  final surplus = tester.widget<SurplusPage>(find.byType(SurplusPage));
  nav
      .pushNamed<void>(
        AppRoutes.merchantOfferEditorPreview,
        arguments: surplus.offerDraft,
      )
      .ignore();
  await tester.pumpAndSettle();
  expect(find.byType(MerchantOfferEditorPage), findsOneWidget);
}

Future<void> _typeName(WidgetTester tester, EditableTextState field) async {
  const name = 'Roti cokelat contoh';
  for (var i = 1; i <= name.length; i++) {
    field.updateEditingValue(
      TextEditingValue(
        text: name.substring(0, i),
        selection: TextSelection.collapsed(offset: i),
      ),
    );
    await tester.pump(const Duration(milliseconds: 90));
  }
  expect(field.widget.controller.text, name);
}

Future<void> _exportTimings(
  List<Map<String, Object>> windows,
  List<FrameTiming> frames,
) async {
  // A single burst of several thousand timings can lose batches in logcat.
  // Throttle output only after the final measurement window has closed.
  for (final window in windows) {
    debugPrintThrottled('PK window ${jsonEncode(window)}');
  }
  expect(frames, isNotEmpty);
  final rows = [
    for (final frame in frames)
      [
        frame.timestampInMicroseconds(FramePhase.vsyncStart),
        frame.buildDuration.inMicroseconds,
        frame.rasterDuration.inMicroseconds,
        frame.totalSpan.inMicroseconds,
      ],
  ];
  for (var i = 0; i < rows.length; i += 25) {
    final chunk = rows.skip(i).take(25).toList();
    debugPrintThrottled('PK frames ${jsonEncode(chunk)}');
  }
  await debugPrintDone;
  debugPrintSynchronously('PK done ${rows.length}');
}
