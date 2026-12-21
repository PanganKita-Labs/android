import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';

part 'promotion_art.dart';

const _compactPhotoSpace = 107.0;
const _photoSpace = 124.0;
const _compactTitleSize = 16.0;
const _titleSize = 18.0;
const _titleSpacing = -.43;
const _titleHeight = 1.15;
const _dotGap = 5.0;
const _dotWidth = 11.0;
const _dotHeight = 4.0;
const _indicatorSize = Size(76, 22);
const _swipeThreshold = 28.0;
const _bannerRadius = BorderRadius.all(Radius.circular(17));

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Manual carousel of featured local listings. No rotation timer is needed.
class HeroBanner extends StatelessWidget {
  /// Creates the home banner with the first listing selected.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = DemoSession.maybeOf(context)?.catalog ?? DemoFood.examples;
    final available = {for (final food in catalog) food.id: food};
    // Only feature the original pastry campaign in its pickup area.
    final ids = available.containsKey('croissant')
        ? const ['croissant', 'buns', 'roti']
        : const ['buns', 'soto', 'roti'];
    final offers = [
      for (final id in ids)
        if (available[id] case final DemoFood food) food,
    ];
    if (offers.isEmpty) return const SizedBox.shrink();
    return _OfferCarousel(
      key: ValueKey(offers.map((food) => food.id).join('/')),
      offers: offers,
    );
  }
}

class _OfferCarousel extends StatefulWidget {
  const new({required this.offers, required super.key});
  final List<DemoFood> offers;

  @override
  State<_OfferCarousel> createState() => _OfferCarouselState();
}

class _OfferCarouselState extends State<_OfferCarousel> {
  int _index = 0;
  double _drag = 0;

  void _move(int step) =>
      setState(() => _index = (_index + step) % widget.offers.length);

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
    const narrowWidth = 315.0;
    const largeText = 1.15;
    final stacked =
        constraints.maxWidth < narrowWidth ||
        MediaQuery.textScalerOf(context).scale(1) > largeText;
    final food = widget.offers[_index];
    return Container(
      constraints: const BoxConstraints(minHeight: 141),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff075b32), PanganKitaColors.brandPrimaryStrong],
        ),
        borderRadius: _bannerRadius,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          _PromotionArt(food: food, stacked: stacked),
          _PromotionCopy(food: food, stacked: stacked),
          Positioned(
            right: 0,
            bottom: 0,
            child: _NextOffer(
              index: _index,
              count: widget.offers.length,
              onNext: () => _move(1),
            ),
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
    final titleStyle = TextStyle(
      fontFamily: PanganKitaTheme.emphasisFontFamily,
      color: Colors.white,
      fontWeight: FontWeight.w700,
      fontSize: stacked ? _compactTitleSize : _titleSize,
      letterSpacing: _titleSpacing,
      height: _titleHeight,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              right: stacked ? _compactPhotoSpace : _photoSpace,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _FlashSaleBadge(),
                const SizedBox(height: 3),
                I18nText(_name, style: titleStyle),
                Text(
                  _labels(context).uiSaveValue('${food.savingPercent}'),
                  style: titleStyle,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 86, top: 3),
            child: _OrderNow(food: food),
          ),
        ],
      ),
    );
  }
}

class _FlashSaleBadge extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    decoration: const BoxDecoration(
      color: Color(0x25ffffff),
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
    child: Text(
      _labels(context).uiFLASHSALE,
      style: const TextStyle(
        fontSize: 9,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: Colors.white,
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
      minimumSize: const Size(0, 32),
      tapTargetSize: MaterialTapTargetSize.padded,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      textStyle: const TextStyle(
        fontFamily: PanganKitaTheme.emphasisFontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 1.28,
        shadows: [
          Shadow(color: Color(0x99000000), blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
    ),
    onPressed: () =>
        Navigator.pushNamed<void>(context, AppRoutes.product(food.id)).ignore(),
    child: Text(_labels(context).uiOrderNow, textAlign: TextAlign.center),
  );
}

class _NextOffer extends StatelessWidget {
  const new({required this.index, required this.count, required this.onNext});
  final int index;
  final int count;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: count > 1,
    label: count > 1
        ? _labels(context).discoverySlide('${index + 1}', '$count')
        : null,
    child: InkWell(
      onTap: count > 1 ? onNext : null,
      child: Container(
        margin: const EdgeInsets.fromLTRB(6, 17, 6, 9),
        width: _indicatorSize.width,
        height: _indicatorSize.height,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        child: Row(
          spacing: _dotGap,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < count; i++)
              Container(
                width: _dotWidth,
                height: _dotHeight,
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
