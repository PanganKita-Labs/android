import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/onboarding/intro_logo.dart';
import 'package:pangankita/features/onboarding/splash_page.dart';
import 'package:pangankita/features/onboarding/welcome_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Preferences extends Fake implements SharedPreferencesAsync {
  new({this.unavailable = false});

  final values = <String, bool>{};
  final bool unavailable;

  @override
  Future<Map<String, Object?>> getAll({Set<String>? allowList}) async {
    if (unavailable) throw Exception('Read failed');
    return {for (final key in allowList ?? const <String>{}) key: values[key]};
  }

  @override
  Future<void> setBool(String key, bool value) async {
    if (unavailable) throw Exception('Write failed');
    values[key] = value;
  }
}

void main() {
  const channel = MethodChannel('com.pangankitalabs.pangankita/intro');
  final calls = <String>[];
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;

  setUp(() {
    calls.clear();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  for (final width in [320, 360, 390, 412]) {
    testWidgets('intro covers peak zoom at width $width', (tester) async {
      tester.view.devicePixelRatio = 3;
      tester.view.physicalSize = Size(width * 3.0, 2436);
      tester.view.viewInsets = const FakeViewPadding(bottom: 180);
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetViewInsets);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const PanganKitaApp());
      final logo = tester.widget<IntroLogo>(find.byType(IntroLogo));
      expect(logo.artwork.width, (width * 3 * 2.5).ceil());
      expect(IntroLogo.artworkFor(const Size(1440, 3200)).width, 3375);
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle();
    });
  }

  Completer<void> delayAudio() {
    final ready = Completer<void>();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method == 'play') await ready.future;
      return null;
    });
    return ready;
  }

  testWidgets('slow audio starts in sync without losing the first frames', (
    tester,
  ) async {
    final ready = delayAudio();
    await tester.pumpWidget(const PanganKitaApp());
    final clock = tester.widget<IntroLogo>(find.byType(IntroLogo)).progress;
    await tester.pump(const Duration(milliseconds: 800));
    expect(clock.value, 0);
    expect(calls, ['play']);
    ready.complete();
    await tester.idle();
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(clock.value, closeTo(.51, .02));
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(calls, ['play', 'stop']);
  });

  testWidgets('an unresponsive player is stopped before silent fallback', (
    tester,
  ) async {
    final lateReply = delayAudio();
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump(const Duration(seconds: 2));
    expect(calls, ['play', 'stop']);
    await tester.pumpAndSettle();
    lateReply.complete();
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(calls, ['play', 'stop']);
  });

  testWidgets('disposing during preparation cancels the audio deadline', (
    tester,
  ) async {
    final lateReply = delayAudio();
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpWidget(const SizedBox.shrink());
    lateReply.complete();
    await tester.pump();
    expect(calls, ['play', 'stop']);
    expect(find.byType(WelcomePage), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('failed storage cannot block the first run or enable skipping', (
    tester,
  ) async {
    final preferences = _Preferences(unavailable: true);
    await tester.pumpWidget(PanganKitaApp(preferences: preferences));
    await tester.tap(find.byType(IntroLogo));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SplashPage), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(preferences.values, isEmpty);
  });

  testWidgets('intro advances between source frames and finishes only once', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump();
    final clock = tester.widget<IntroLogo>(find.byType(IntroLogo)).progress;
    await tester.pump(const Duration(milliseconds: 16));
    final first = clock.value;
    await tester.pump(const Duration(milliseconds: 16));
    expect(first, greaterThan(0));
    expect(clock.value, greaterThan(first));
    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(SplashPage), findsOneWidget);
    expect(calls, ['play']);
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(calls, ['play', 'stop']);
  });

  testWidgets('the dish appears before the emblem and the wordmark', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump();
    final intro = find.byType(IntroLogo);
    final mask = find.descendant(of: intro, matching: find.byType(ClipPath));
    final letters = find.descendant(of: intro, matching: find.byType(Opacity));
    final artwork = find.descendant(of: intro, matching: find.byType(Image));
    Path visible() =>
        tester.widget<ClipPath>(mask).clipper!.getClip(tester.getSize(mask));

    // Sample the orange dish and green arch on the original artwork canvas.
    expect(tester.widget<Image>(artwork).fit, BoxFit.contain);
    expect(visible().contains(const Offset(1700, 1300)), isTrue);
    expect(visible().contains(const Offset(1800, 950)), isFalse);
    expect(letters, findsNothing);
    await tester.pump(const Duration(seconds: 3));
    expect(visible().contains(const Offset(1800, 950)), isTrue);
    expect(letters, findsNothing);
    tester.view.physicalSize = const Size(640, 320);
    await tester.pump(const Duration(milliseconds: 1300));
    expect(tester.widget<Opacity>(letters).opacity, inExclusiveRange(0, 1));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.widget<Opacity>(letters).opacity, 1);
    expect(calls, ['play']);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('a tap stops audio immediately and skips the rest of the intro', (
    tester,
  ) async {
    final preferences = _Preferences();
    await tester.pumpWidget(PanganKitaApp(preferences: preferences));
    await tester.pump();
    expect(find.bySemanticsLabel('Lanjut ke sambutan'), findsNothing);
    await tester.tap(find.byType(IntroLogo));
    await tester.pump(const Duration(seconds: 5));
    expect(find.byType(SplashPage), findsOneWidget);
    expect(preferences.values, isEmpty);
    await tester.pumpAndSettle();
    expect(preferences.values, {'pangankita.intro.completed': true});
    expect(find.byType(WelcomePage), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    calls.clear();
    await tester.pumpWidget(PanganKitaApp(preferences: preferences));
    await tester.pump();
    expect(find.bySemanticsLabel('Lanjut ke sambutan'), findsOneWidget);
    await tester.tap(find.byType(IntroLogo));
    expect(calls, ['play', 'stop']);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(WelcomePage), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(SplashPage), findsNothing);
    expect(calls, ['play', 'stop']);
  });

  testWidgets('reduced motion opens Welcome without starting audio', (
    tester,
  ) async {
    final dispatcher = tester.binding.platformDispatcher
      ..accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
        disableAnimations: true,
      );
    addTearDown(dispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pump();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(calls, ['stop']);
  });

  testWidgets('leaving the app stops the intro and resume never replays it', (
    tester,
  ) async {
    final preferences = _Preferences();
    await tester.pumpWidget(PanganKitaApp(preferences: preferences));
    final lifecycle = tester.binding.handleAppLifecycleStateChanged;
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.hidden);
    expect(calls, ['play', 'stop']);
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.resumed);
    expect(preferences.values, isEmpty);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(calls, ['play', 'stop']);
  });

  testWidgets('a platform playback error cannot block the welcome route', (
    tester,
  ) async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      throw PlatformException(code: 'audio_unavailable');
    });
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(calls, ['play', 'stop']);
  });

  testWidgets('disposal while playing releases audio and cancels navigation', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 7));
    expect(calls, ['play', 'stop']);
    expect(find.byType(WelcomePage), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
