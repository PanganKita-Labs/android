import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';

/// Decorative image for a labeled demo item, with a neutral fallback.
class PreviewThumbnail extends StatelessWidget {
  /// Fits the [photo] in a square of [size] logical pixels.
  const new(this.photo, {required this.size, super.key});

  /// Missing or unspecified products show the neutral icon.
  final PreviewPhoto? photo;

  /// Side length of the thumbnail.
  final double size;

  static const _tileFraction = .32;

  @override
  Widget build(BuildContext context) {
    final tile = photo;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: ClipRRect(
          borderRadius: const BorderRadius.all(
            Radius.circular(PanganKitaRadii.control),
          ),
          child: tile == null
              ? const Icon(Icons.restaurant_outlined)
              : Transform.scale(
                  scale: 1 / _tileFraction,
                  alignment: tile._center,
                  child: Image.asset('assets/prototype/preview-food-grid.webp'),
                ),
        ),
      ),
    );
  }
}

/// Tile centers in the original three-by-three synthetic food image.
enum PreviewPhoto {
  /// Cream croissant.
  croissant(-1, -1),

  /// Chocolate bun.
  chocolate(0, -1),

  /// Coconut buns.
  buns(1, -1),

  /// Soto soup.
  soto(-1, 0),

  /// Chicken floss bread.
  roti(0, 0),

  /// Fried chicken.
  chicken(1, 0),

  /// Rice and rendang.
  rendang(-1, 1),

  /// Garlic bread.
  garlic(0, 1),

  /// Example packaging.
  package(1, 1);

  new(this._x, this._y);

  // Inset all four edges to avoid sampling a neighboring tile.
  static const _offset = .98;
  final double _x;
  final double _y;
  Alignment get _center => Alignment(_x * _offset, _y * _offset);

  /// Selects the illustration of a known product without opening user files.
  static PreviewPhoto? forProduct(String id) => switch (id) {
    'buns' => buns,
    'roti' => roti,
    'chicken' => chicken,
    'soto' => soto,
    'rendang' => rendang,
    'garlic-bread' => garlic,
    _ => null,
  };
}
