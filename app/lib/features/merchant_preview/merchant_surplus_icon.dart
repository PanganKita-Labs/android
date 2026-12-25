import 'package:flutter/material.dart';

/// Isometric package used for Surplus navigation and the offer counter.
class MerchantSurplusIcon extends StatelessWidget {
  /// Outlined destination tinted by the navigation bar.
  const new({super.key}) : _filled = false;

  /// Filled package for the available-offer count.
  const new filled({super.key}) : _filled = true;

  static const _counterSize = 24.0;
  static const _navigationSize = 22.0;

  final bool _filled;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(_filled ? _counterSize : _navigationSize),
    painter: _filled
        ? const _FilledPackagePainter()
        : _OutlinedPackagePainter(IconTheme.of(context).color ?? Colors.black),
  );
}

class _FilledPackagePainter extends CustomPainter {
  const new();

  static const _viewBox = 26.0;
  static const _muted = Color(0xFF388D65);
  static const _seam = 2.25;

  @override
  void paint(Canvas canvas, Size size) {
    // Leave the face seams transparent over the counter surface.
    final faces = Path()
      ..addPolygon(const [
        Offset(13, 0),
        Offset(23.5, 5.75),
        Offset(13, 11.5),
        Offset(2.5, 5.75),
      ], true)
      ..addPolygon(const [
        Offset(1.5, 7.75),
        Offset(13 - _seam / 2, 14),
        Offset(13 - _seam / 2, 25.5),
        Offset(1.5, 19.75),
      ], true)
      ..addPolygon(const [
        Offset(24.5, 7.75),
        Offset(13 + _seam / 2, 14),
        Offset(13 + _seam / 2, 25.5),
        Offset(24.5, 19.75),
      ], true);
    canvas
      ..save()
      ..scale(size.width / _viewBox)
      ..drawPath(faces, Paint()..color = _muted)
      ..restore();
  }

  @override
  bool shouldRepaint(_FilledPackagePainter oldDelegate) => false;
}

class _OutlinedPackagePainter extends CustomPainter {
  const new(this.color);

  final Color color;

  static const _viewBox = 24.0;
  static const _outlineWidth = 2.1;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addPolygon(const [
        Offset(12, 2),
        Offset(22, 7),
        Offset(22, 17),
        Offset(12, 22),
        Offset(2, 17),
        Offset(2, 7),
      ], true)
      ..addPolygon(const [Offset(2, 7), Offset(12, 12), Offset(22, 7)], false)
      ..addPolygon(const [Offset(12, 12), Offset(12, 22)], false);
    canvas
      ..save()
      ..scale(size.width / _viewBox)
      ..drawPath(
        path,
        Paint()
          ..color = color
          ..strokeWidth = _outlineWidth
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_OutlinedPackagePainter oldDelegate) =>
      color != oldDelegate.color;
}
