import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _assets = 'assets/prototype/';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('only runtime versions of the preview art ship in the bundle', () async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final assets = manifest.listAssets();
    expect(assets, contains('${_assets}preview-food-grid.webp'));
    expect(assets, contains('${_assets}support-coconut-buns.webp'));
    expect(assets, contains('${_assets}hero.png'));
    for (final source in [
      'assets/brand/logo-primary.png',
      '${_assets}preview-food-grid.png',
      '${_assets}support-coconut-buns.png',
      '${_assets}icon-back.png',
      '${_assets}icon-home-filled.png',
      '${_assets}icon-truck.png',
    ]) {
      expect(assets, isNot(contains(source)), reason: source);
    }
  });

  test('the original croissant campaign artwork ships intact', () async {
    const path = '${_assets}hero.png';
    final source = await _decode(await File(path).readAsBytes());
    final shipped = await _bundled(path);
    await _expectSamePixels(shipped, source);
  });

  // A precomputed mip can match host goldens yet round differently on Android.
  for (final name in ['preview-food-grid', 'support-coconut-buns']) {
    test('$name preserves the original dimensions and pixels', () async {
      final path = '$_assets$name';
      final source = await _decode(await File('$path.png').readAsBytes());
      final shipped = await _bundled('$path.webp');
      await _expectSamePixels(shipped, source);
    });
  }
}

Future<ui.Image> _bundled(String path) async {
  final bytes = await rootBundle.load(path);
  return await _decode(Uint8List.sublistView(bytes));
}

Future<ui.Image> _decode(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(bytes);
  try {
    final image = (await codec.getNextFrame()).image;
    addTearDown(image.dispose);
    return image;
  } finally {
    codec.dispose();
  }
}

Future<void> _expectSamePixels(ui.Image shipped, ui.Image expected) async {
  expect(shipped.width, expected.width);
  expect(shipped.height, expected.height);
  final actual = await shipped.toByteData();
  final reference = await expected.toByteData();
  expect(actual, isNotNull);
  expect(reference, isNotNull);
  expect(
    listEquals(
      Uint8List.sublistView(actual!),
      Uint8List.sublistView(reference!),
    ),
    isTrue,
    reason: 'The bundled RGBA pixels must match the source render.',
  );
}
