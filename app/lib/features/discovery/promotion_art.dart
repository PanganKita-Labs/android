part of 'hero_banner.dart';

/// Positions the packaged food photos inside the reference banner.
class _PromotionArt extends StatelessWidget {
  const new({required this.food, required this.stacked});
  final DemoFood food;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final crop = switch (food.id) {
      'buns' => (width: 224.0, top: -15.0, right: -30.0),
      'soto' => (width: 185.0, top: -32.0, right: -30.0),
      _ => (width: 235.0, top: -53.0, right: -48.0),
    };
    const topInset = 3.0;
    const rightInset = -12.0;
    const compact = 143.0;
    final extent = stacked ? compact : crop.width;
    return Positioned(
      top: stacked ? topInset : crop.top,
      right: stacked ? rightInset : crop.right,
      child: SizedBox.square(
        dimension: extent,
        child: ClipPath(
          clipper: _FoodCrop(food.id),
          child: Image.asset(
            food.id == 'buns'
                ? 'assets/prototype/support-coconut-buns.webp'
                : food.image,
            fit: BoxFit.cover,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}

/// Outlines of the three square fixture photos, in a 500-unit view box.
/// Each segment ends in a point, optionally preceded by one or two controls.
class _FoodCrop extends CustomClipper<Path> {
  const new(this.id);
  final String id;
  static const _side = 500.0;
  static const _buns = <List<double>>[
    [65, 342],
    [66, 297, 89, 266, 128, 240],
    [145, 229, 176, 220],
    [145, 204, 123, 175, 129, 141],
    [133, 119, 155, 101],
    [155, 97],
    [169, 89],
    [179, 87],
    [187, 79],
    [198, 77],
    [201, 70],
    [219, 66],
    [213, 55],
    [229, 61],
    [239, 54],
    [250, 62],
    [266, 59],
    [280, 61],
    [285, 57],
    [288, 66],
    [303, 69],
    [345, 90, 374, 121, 363, 182],
    [399, 173, 421, 182],
    [471, 194, 500, 239],
    [500, 331],
    [494, 378, 405, 396, 339, 371],
    [313, 461, 76, 450, 65, 342],
  ];
  static const _soup = <List<double>>[
    [0, _side],
    [0, 240, 131, 100, 316, 112],
    [444, 125, 500, 196],
    [500, 500],
  ];
  static const _bread = <List<double>>[
    [100, _side],
    [119, 342],
    [135, 273],
    [146, 245],
    [252, 144],
    [261, 130, 278, 136],
    [407, 193],
    [411, 209],
    [395, 273],
    [396, 285],
    [415, 268],
    [443, 250],
    [500, 241],
    [500, 500],
  ];

  @override
  Path getClip(Size size) {
    final path = Path();
    final segments = switch (id) {
      'buns' => _buns,
      'soto' => _soup,
      _ => _bread,
    };
    path.moveTo(segments.first.first, segments.first.last);
    for (final segment in segments.skip(1)) {
      _draw(path, segment);
    }
    path.close();
    return path.transform(
      Matrix4.diagonal3Values(
        size.width / _side,
        size.height / _side,
        1,
      ).storage,
    );
  }

  static void _draw(Path path, List<double> segment) {
    switch (segment) {
      case [final x, final y]:
        path.lineTo(x, y);
      case [final a, final b, final x, final y]:
        path.quadraticBezierTo(a, b, x, y);
      case [final a, final b, final c, final d, final x, final y]:
        path.cubicTo(a, b, c, d, x, y);
    }
  }

  @override
  bool shouldReclip(_FoodCrop oldClipper) => oldClipper.id != id;
}
