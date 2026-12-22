import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pangankita/app/pangan_kita_app.dart';
import 'package:pangankita/features/onboarding/intro_logo.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Restores the UI locale, registers font licenses, and starts the demo.
///
/// Reads `pangankita.ui.locale` before creating [PanganKitaApp].
///
/// Indonesian is used for absent, unknown, or unreadable preferences.
/// English and Simplified Chinese (`zh_Hans`) are restored when recognized.
/// Cart contents and the selected example area are not restored.
Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  _preloadIntroLogo(binding);

  var initialLocale = const Locale('id');
  SharedPreferencesAsync? preferences;
  try {
    preferences = SharedPreferencesAsync();
    final stored = await preferences.getString('pangankita.ui.locale');
    initialLocale = switch (stored) {
      'en' => const Locale('en'),
      'zh_Hans' => const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
      ),
      _ => const Locale('id'),
    };
  } on Exception {
    debugPrint('Unable to load language preference.');
  }
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/Geist-OFL.txt');
    yield LicenseEntryWithLineBreaks(['Geist'], license);
    final satoshiLicense = await rootBundle.loadString(
      'assets/fonts/Satoshi-FFL.txt',
    );
    yield LicenseEntryWithLineBreaks(['Satoshi'], satoshiLicense);
  });
  runApp(PanganKitaApp(initialLocale: initialLocale, preferences: preferences));
}

// Decode alongside preference I/O. The splash reuses the cached image when
// the display size is known and otherwise loads it on the first layout.
void _preloadIntroLogo(WidgetsBinding binding) {
  final display = binding.platformDispatcher;
  if (display.accessibilityFeatures.disableAnimations) return;

  final size = display.implicitView?.physicalSize ?? Size.zero;
  if (size.isEmpty) return;
  final _ = IntroLogo.artworkFor(size).resolve(ImageConfiguration.empty);
}
