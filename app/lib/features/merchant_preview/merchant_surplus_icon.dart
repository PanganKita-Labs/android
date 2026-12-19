import 'package:flutter/material.dart';

/// Isometric package symbol for the merchant surplus destination.
class MerchantSurplusIcon extends StatelessWidget {
  /// Keeps the package green on both merchant screens.
  const new({required this.selected, super.key});

  /// Whether this destination is selected.
  final bool selected;

  static const _activeSize = 26.0;
  static const _inactiveSize = 24.0;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(selected ? _activeSize : _inactiveSize),
    painter: _MerchantSurplusIconPainter(selected: selected),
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
