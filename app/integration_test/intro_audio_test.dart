import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

// Run on a dedicated Android device with normal ringer mode and no music.
// The launch smoke test also runs on muted devices, where silence is expected.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.pangankitalabs.pangankita/intro');
  const deadline = Duration(seconds: 2);

  Future<bool?> play() => channel.invokeMethod<bool>('play').timeout(deadline);
  Future<void> stop() => channel.invokeMethod<void>('stop').timeout(deadline);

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
