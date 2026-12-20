import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';

part 'promotion_art.dart';

const _compactDotsTop = 80.0;
const _compactTextHeight = 123.0;
const _compactPhotoSpace = 103.0;
const _photoSpace = 130.0;
const _compactTitleSize = 16.0;
const _titleSize = 17.5;
const _titleSpacing = -.43;
const _titleHeight = 1.15;
const _dotGap = 4.0;
const _activeWidth = 15.0;
const _dotSize = 5.0;
const _featuredCount = 3;
const _swipeThreshold = 28.0;
const _bannerRadius = BorderRadius.all(Radius.circular(17));

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Manual carousel of featured local listings. No rotation timer is needed.
class HeroBanner extends StatefulWidget {
  /// Creates the home banner with the first listing selected.
  const new({super.key});

  @override
  State<HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends State<HeroBanner> {
  int _index = 0;
  double _drag = 0;

  void _move(int step) =>
      setState(() => _index = (_index + step) % _featuredCount);

  void _finish(DragEndDetails _) {
    if (_drag.abs() >= _swipeThreshold) _move(_drag < 0 ? 1 : -1);
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    excludeFromSemantics: true,
    onHorizontalDragStart: (_) => _drag = 0,
    onHorizontalDragUpdate: (update) => _drag += update.delta.dx,
    onHorizontalDragEnd: _finish,
    child: LayoutBuilder(builder: _layout),
  );

  Widget _layout(BuildContext context, BoxConstraints constraints) {
    const narrowWidth = 326.0;
    const largeText = 1.15;
    final stacked =
        constraints.maxWidth < narrowWidth ||
        MediaQuery.textScalerOf(context).scale(1) > largeText;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff06532d), Color(0xff11723f)],
          end: Alignment.topRight,
        ),
        borderRadius: _bannerRadius,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          _PromotionArt(food: DemoFood.examples[_index], stacked: stacked),
          _PromotionCopy(food: DemoFood.examples[_index], stacked: stacked),
          Positioned(
            right: 0,
            top: stacked ? _compactDotsTop : null,
            bottom: stacked ? null : 0,
            child: _NextOffer(index: _index, onNext: () => _move(1)),
          ),
        ],
      ),
    );
  }
}

class _PromotionCopy extends StatelessWidget {
  const new({required this.food, required this.stacked});
  final DemoFood food;
  final bool stacked;

  String get _name => switch (food.id) {
    'buns' => 'Mawar Coconut Buns',
    'soto' => food.merchant,
    _ => food.title,
  };

  @override
  Widget build(BuildContext context) {
    final action = _OrderNow(food: food);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              minHeight: stacked ? _compactTextHeight : 0,
            ),
            padding: EdgeInsets.only(
              right: stacked ? _compactPhotoSpace : _photoSpace,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Discount(food: food),
                const SizedBox(height: 5),
                Text(
                  _name,
                  style: TextStyle(
                    fontFamily: PanganKitaTheme.emphasisFontFamily,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: stacked ? _compactTitleSize : _titleSize,
                    letterSpacing: _titleSpacing,
                    height: _titleHeight,
                  ),
                ),
                if (!stacked) ...[const SizedBox(height: 3), action],
              ],
            ),
          ),
          if (stacked) action,
        ],
      ),
    );
  }
}

class _Discount extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: const BoxDecoration(
      color: Color(0xffffe3a4),
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
    child: Text.rich(
      TextSpan(
        text: _labels(context).uiSave,
        children: [
          TextSpan(
            text: '${food.savingPercent}%',
            style: const TextStyle(
              fontFamily: PanganKitaTheme.emphasisFontFamily,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      style: const TextStyle(
        fontSize: 12,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: Color(0xff67370b),
      ),
    ),
  );
}

class _OrderNow extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => FilledButton(
    style: FilledButton.styleFrom(
      backgroundColor: PanganKitaColors.brandAccent,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 36),
      tapTargetSize: MaterialTapTargetSize.padded,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      textStyle: const TextStyle(
        fontFamily: PanganKitaTheme.emphasisFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.28,
        shadows: [
          Shadow(color: Color(0x99000000), blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
    ),
    onPressed: () =>
        Navigator.pushNamed<void>(context, AppRoutes.product(food.id)).ignore(),
    child: Text(_labels(context).discoveryOrder),
  );
}

class _NextOffer extends StatelessWidget {
  const new({required this.index, required this.onNext});
  final int index;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: true,
    label: _labels(context).discoverySlide('${index + 1}', '$_featuredCount'),
    child: InkWell(
      onTap: onNext,
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 21, 10, 10),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        child: Row(
          spacing: _dotGap,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < _featuredCount; i++)
              Container(
                width: i == index ? _activeWidth : _dotSize,
                height: _dotSize,
                decoration: BoxDecoration(
                  color: i == index
                      ? PanganKitaColors.brandPrimary
                      : const Color(0xffc7d2ca),
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
