import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

// Use a dedicated Android emulator with no other music playing. Reproduce
// silent-ringer launches with media enabled before running the default suite:
//   adb shell cmd audio set-volume 3 8
//   adb shell cmd audio set-ringer-mode SILENT
// For muted media, set stream 3 to 0 and pass --dart-define=MEDIA_MUTED=true.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.pangankitalabs.pangankita/intro');
  const deadline = Duration(seconds: 2);

  Future<bool?> play() => channel.invokeMethod<bool>('play').timeout(deadline);
  Future<void> stop() => channel.invokeMethod<void>('stop').timeout(deadline);

  if (const bool.fromEnvironment('MEDIA_MUTED')) {
    testWidgets('muted media declines playback and allows cleanup', (
      tester,
    ) async {
      addTearDown(stop);
      expect(await play(), isFalse);
      await stop();
      expect(await play(), isFalse);
    });
    return;
  }

  testWidgets('launch audio starts once and rejects overlapping playback', (
    tester,
  ) async {
    addTearDown(stop);
    expect(await play(), isTrue);
    expect(await play(), isFalse);
  });

  testWidgets(
    'stop cancels a pending start without affecting its replacement',
    (tester) async {
      addTearDown(stop);
      final first = play();
      await stop();
      expect(await first, isFalse);
      expect(await play(), isTrue);
    },
  );

  testWidgets(
    'releasing the preloaded player does not silence the next start',
    (tester) async {
      addTearDown(stop);
      await stop();
      expect(await play(), isTrue);
      await stop();
      expect(await play(), isTrue);
    },
  );
}
