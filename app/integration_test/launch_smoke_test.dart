import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/onboarding/splash_page.dart';
import 'package:pangankita/features/onboarding/welcome_page.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Android launches and transitions from splash to welcome', (
    tester,
  ) async {
    await tester.pumpWidget(const PanganKitaApp());
    expect(find.byType(SplashPage), findsOneWidget);

    // Audio preparation can span idle frames before the first animation tick.
    await tester.pump(const Duration(seconds: 3));
    // Allow the full intro and route fade to run on the device clock.
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 15),
    );

    expect(find.byType(WelcomePage), findsOneWidget);
    expect(find.text('Daftar Sekarang'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(tester.takeException(), isNull);
    binding.reportData = {'welcomeAssertionsComplete': true};
  });
}
