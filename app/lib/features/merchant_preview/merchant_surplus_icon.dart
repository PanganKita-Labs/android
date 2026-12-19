import 'package:flutter/material.dart';

/// Isometric package symbol for the merchant surplus destination.
class MerchantSurplusIcon extends StatelessWidget {
  /// Uses the active or inactive package artwork for a merchant tab.
  const new({required this.selected, this.neutral = false, super.key});

  /// Whether this destination is selected.
  final bool selected;

  /// Neutral outline on the results screen.
  final bool neutral;

  static const _activeSize = 26.0;
  static const _inactiveSize = 24.0;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(selected ? _activeSize : _inactiveSize),
    painter: neutral
        ? const _NeutralPackagePainter()
        : _MerchantSurplusIconPainter(selected: selected),
  );
}

class _MerchantSurplusIconPainter extends CustomPainter {
  const new({required this.selected});

  final bool selected;

  static const _active = Color(0xFF108D47);
  static const _muted = Color(0xFF388D65);
  static const _seam = 2.25;

  @override
  void paint(Canvas canvas, Size size) {
    // Leave the face seams transparent over the white navigation surface.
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
      ..scale(size.width / MerchantSurplusIcon._activeSize)
      ..drawPath(faces, Paint()..color = selected ? _active : _muted)
      ..restore();
  }

  @override
  bool shouldRepaint(_MerchantSurplusIconPainter oldDelegate) =>
      selected != oldDelegate.selected;
}

class _NeutralPackagePainter extends CustomPainter {
  const new();

  static const _outlineWidth = 1.7;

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
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFF657181)
        ..strokeWidth = _outlineWidth
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_NeutralPackagePainter oldDelegate) => false;
}
