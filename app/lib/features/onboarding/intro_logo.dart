import 'package:flutter/material.dart';
import 'package:pangankita/i18n/i18n.dart';

// Coordinates are in the transparent 3375-pixel brand export. Keep the whole
// mark on one canvas so its parts line up exactly when the reveal finishes.
const _artSize = 3375.0;
const _markBottom = 2140.0;
const _pivot = Offset(1700, 1450);
const _finalScale = 1.1;
const _openingScale = 2.5;
const _openingDrop = 240.0;
const _emblemOffset = 260.0;
const _lift = Interval(0, .22, curve: Curves.easeOutCubic);
const _settle = Interval(.22, .82, curve: Curves.easeInOut);
const _lettering = Interval(.65, .81, curve: Curves.easeInOut);

/// Plays the dish, green emblem and lettering reveal at display refresh rate.
class IntroLogo extends StatelessWidget {
  /// Creates a logo driven by the splash page's single playback clock.
  const new({required this.progress, required this.artwork, super.key});

  /// Normalized time in the original intro.
  final Animation<double> progress;

  /// Shared by the emblem and lettering throughout the reveal.
  final ResizeImage artwork;

  /// Decode once at the largest scale used by the reveal on this display.
  /// The source canvas caps memory on very large screens.
  static ResizeImage artworkFor(Size physicalSize) {
    final width = (physicalSize.shortestSide * _openingScale).ceil();
    return ResizeImage(
      const AssetImage('assets/prototype/intro-logo.webp'),
      width: width.clamp(1, _artSize.toInt()),
    );
  }

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: translateDisplayText(context, 'Logo PanganKita'),
    image: true,
    child: RepaintBoundary(
      child: FittedBox(
        child: SizedBox.square(
          dimension: _artSize,
          child: AnimatedBuilder(
            animation: progress,
            builder: _compose,
            child: Image(
              image: artwork,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    ),
  );

  Widget _compose(BuildContext _, Widget? layer) {
    final time = progress.value;
    final remaining = 1 - _settle.transform(time);
    final scale = _finalScale + (_openingScale - _finalScale) * remaining;
    final opacity = _lettering.transform(time);
    final drop =
        _openingDrop * (1 - _lift.transform(time)) + _emblemOffset * remaining;
    return Transform.translate(
      offset: Offset(0, drop),
      child: Transform.scale(
        alignment: Alignment.topLeft,
        origin: _pivot,
        scale: scale,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipPath(clipper: _EmblemClip(time), child: layer),
            if (opacity > 0)
              ClipRect(
                clipper: const _WordmarkClip(),
                child: Opacity(opacity: opacity, child: layer),
              ),
          ],
        ),
      ),
    );
  }
}

class _EmblemClip extends CustomClipper<Path> {
  const new(this.time);

  final double time;

  // Follow the transparent gaps around the orange dish and hand. Reveal the
  // surrounding strokes in order, without recoloring or deforming the logo.
  static const _dish = [
    Offset(1370, 1410),
    Offset(1590, 1070),
    Offset(1880, 1070),
    Offset(2030, 1220),
    Offset(2030, 1400),
    Offset(2300, 1400),
    Offset(2300, 1880),
    Offset(1760, 1850),
    Offset(1480, 1680),
    Offset(1370, 1510),
  ];
  static const _stem = Interval(.25, .41, curve: Curves.easeInOut);
  static const _leaf = Interval(.32, .43, curve: Curves.easeInOut);
  static const _arch = Interval(.33, .46, curve: Curves.easeInOut);
  static const _stemOrigin = Offset(1450, 1670);
  static const _leafOrigin = Offset(1360, 1250);
  static const _archOrigin = Offset(2150, 1270);
  static const _stemRadius = 510.0;
  static const _leafRadius = 316.0;
  static const _archRadius = 850.0;

  @override
  Path getClip(Size size) {
    if (time >= _arch.end) {
      return Path()..addRect(Rect.fromLTWH(0, 0, size.width, _markBottom));
    }
    return Path()
      ..addPolygon(_dish, true)
      ..addOval(_circle(_stemOrigin, _stemRadius, _stem))
      ..addOval(_circle(_leafOrigin, _leafRadius, _leaf))
      ..addOval(_circle(_archOrigin, _archRadius, _arch));
  }

  Rect _circle(Offset center, double radius, Interval interval) =>
      Rect.fromCircle(
        center: center,
        radius: radius * interval.transform(time),
      );

  @override
  bool shouldReclip(_EmblemClip oldClipper) =>
      time != oldClipper.time &&
      time > _stem.begin &&
      oldClipper.time < _arch.end;
}

class _WordmarkClip extends CustomClipper<Rect> {
  const new();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(0, _markBottom, size.width, size.height);

  @override
  bool shouldReclip(_WordmarkClip oldClipper) => false;
}
