import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/features/onboarding/intro_logo.dart';
import 'package:pangankita/features/onboarding/welcome_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _introDuration = Duration(milliseconds: 5924);
const _audioTimeout = Duration(seconds: 2);
const _introAudio = MethodChannel('com.pangankitalabs.pangankita/intro');
const _completedKey = 'pangankita.intro.completed';

Future<void> _sound(String command) async {
  try {
    await _introAudio.invokeMethod<void>(command);
  } on MissingPluginException {
    // The audio resource is only packaged on Android.
    return;
  } on PlatformException {
    debugPrint('Intro sound unavailable.');
  }
}

/// Plays the introduction in full until the first completed viewing.
class SplashPage extends StatefulWidget {
  /// Creates the introduction. Without preferences each visit is a first run.
  const new({this.preferences, super.key});

  /// Optional device storage for the completion flag, independent of accounts.
  final SharedPreferencesAsync? preferences;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final _animation = AnimationController(
    vsync: this,
    duration: _introDuration,
  );
  ResizeImage? _artwork;
  AppLifecycleListener? _lifecycle;
  Timer? _waitingForAudio;
  bool _canSkip = false;
  bool _stopped = false;
  bool _leaving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _interrupt();
    } else if (_lifecycle == null && !_leaving) {
      final size = MediaQuery.sizeOf(context);
      if (size.isEmpty) return;
      _artwork = IntroLogo.artworkFor(
        size * MediaQuery.devicePixelRatioOf(context),
      );
      _lifecycle = AppLifecycleListener(onHide: _interrupt);
      unawaited(_restoreCompletion());
      _waitingForAudio = Timer(_audioTimeout, () {
        _startAnimation();
        _stopSound();
      });
      unawaited(_sound('play').then((_) => _startAnimation()));
    }
  }

  Future<void> _restoreCompletion() async {
    try {
      final saved = await widget.preferences?.getAll(
        allowList: const {_completedKey},
      );
      if (mounted && !_leaving && saved?[_completedKey] == true) {
        setState(() => _canSkip = true);
      }
    } on Exception {
      debugPrint('Intro preference unavailable.');
    }
  }

  Future<void> _rememberCompletion() async {
    try {
      await widget.preferences?.setBool(_completedKey, true);
    } on Exception {
      debugPrint('Could not save intro preference.');
    }
  }

  // Only the first of playback, timeout or cancellation can consume the timer.
  void _startAnimation() {
    if (_waitingForAudio == null) return;
    _cancelWait();
    unawaited(
      _animation.forward().then<void>((_) {
        if (!mounted || _leaving) return;
        if (!_canSkip) unawaited(_rememberCompletion());
        _leave();
      }),
    );
  }

  void _cancelWait() {
    _waitingForAudio?.cancel();
    _waitingForAudio = null;
  }

  void _stopSound() {
    _cancelWait();
    if (_stopped) return;
    _stopped = true;
    unawaited(_sound('stop'));
  }

  void _interrupt() {
    if (_leaving) return;
    _leaving = true;
    _animation.stop();
    _stopSound();
    WidgetsBinding.instance.addPostFrameCallback((_) => _openWelcome());
  }

  void _leave() {
    if (_leaving) return;
    _leaving = true;
    if (!_animation.isCompleted) {
      _animation.stop();
      _stopSound();
    }
    _openWelcome();
  }

  void _openWelcome() {
    if (!mounted) return;
    Navigator.pushReplacement<void, void>(
      context,
      PageRouteBuilder<void>(
        settings: const RouteSettings(name: AppRoutes.welcome),
        transitionDuration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 350),
        pageBuilder: (context, animation, secondaryAnimation) =>
            FadeTransition(opacity: animation, child: const WelcomePage()),
      ),
    ).ignore();
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    _animation.dispose();
    unawaited(_artwork?.evict());
    _stopSound();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final artwork = _artwork;
    final logo = Center(
      child: artwork == null
          ? null
          : IntroLogo(progress: _animation, artwork: artwork),
    );
    return Scaffold(
      body: SafeArea(
        child: _canSkip
            ? Semantics(
                button: true,
                label: translateDisplayText(context, 'Lanjut ke sambutan'),
                child: InkWell(onTap: _leave, child: logo),
              )
            : logo,
      ),
    );
  }
}
