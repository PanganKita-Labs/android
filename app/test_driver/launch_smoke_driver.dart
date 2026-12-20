import 'package:integration_test/integration_test_driver.dart';

/// Require the device to complete the welcome assertions, even on an empty run.
Future<void> main() => integrationDriver(
  responseDataCallback: (data) async {
    if (data?['welcomeAssertionsComplete'] != true) {
      throw StateError('The Android launch test did not complete.');
    }
  },
);
