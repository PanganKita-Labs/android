import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/paired_actions.dart';

const _markerPositions = [
  Alignment(.2, .18),
  Alignment(-.48, -.5),
  Alignment(.55, -.4),
  Alignment(-.55, .6),
];
const Color _mapInk = PanganKitaColors.inkCool;
const _streetStep = 44.0;
const _blockInset = 5.0;
const _mainRoadWidth = 18.0;
const _mainRoadStart = .42;
const _mainRoadEnd = .58;
const _parkLeft = .76;
const _parkTop = .38;
const _parkWidth = .24;
const _parkHeight = .27;
const _mapInset = 14.0;
const _mapActionGap = 6.0;
const _mapBottomInset = 12.0;
const _mapLabelInset = 12.0;
const _pinSelectedSize = 62.0;
const _pinSize = 34.0;
const _pinLabelSize = 11.0;
const _sheetHeightFraction = .48;
const _chipIconSize = 20.0;
const _pinBorderWidth = 3.0;
const _locationDiameter = 80.0;
const _locationDotDiameter = 27.0;
const _locationDotBorder = 4.0;
const _sheetImageSize = 116.0;
const _parcelInset = 12.0;
const _parcelWidth = 13.0;
const _parcelHeight = 18.0;
const _crossRoadWidth = 12.0;
const _roadBorderWidth = 6.0;
const _sheetHandleWidth = 34.0;
const _sheetHandleHeight = 4.0;

bool _isMapTab(BuildContext context) =>
    ModalRoute.settingsOf(context)?.arguments == NearbyOrigin.bottomNavigation;

/// Display-only map of four local merchant examples.
class NearbyMapPage extends StatefulWidget {
  /// Creates the map without device location or live map tiles.
  const new({super.key});

  @override
  State<NearbyMapPage> createState() => _NearbyMapPageState();
}

/// Owns the selected fixture merchant for the nearby-map preview.
///
/// A marker tap updates a page-local index, and the details panel reads the
/// corresponding item from a fixed fixture list. No GPS lookup is performed.
class _NearbyMapPageState extends State<NearbyMapPage> {
  static const _tabMinHeight = 748.0;
  static const _mapMinHeight = 320.0;
  static const _listActionSpace = 70.0;
  static const _navigation = AppBottomNavigation(
    selectedIndex: AppBottomNavigation.mapIndex,
  );
  int _selected = 0;
  String? _filter;
  final List<DemoFood> _stores = DemoFood.examples
      .take(_markerPositions.length)
      .toList();
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final id = ModalRoute.settingsOf(context)?.arguments;
    final index = _stores.indexWhere((food) => food.id == id);
    if (index >= 0) _selected = index;
  }

  bool _visible(DemoFood food) => switch (_filter) {
    'Buka sekarang' => food.openNow,
    'Diskon' => food.flash,
    _ => true,
  };

  void _toggle(String value) => setState(() {
    _filter = value == _filter ? null : value;
    if (!_visible(_stores[_selected])) _selected = _stores.indexWhere(_visible);
  });

  void _nearest() => setState(() {
    _filter = null;
    final closest = _stores.reduce((a, b) => a.metres < b.metres ? a : b);
    _selected = _stores.indexOf(closest);
  });

  @override
  Widget build(BuildContext context) {
    const header = _MapHeader();
    final map = _MerchantMap(
      stores: _stores,
      visible: _visible,
      filter: _filter,
      onFilter: _toggle,
      onNearest: _nearest,
      selected: _selected,
      onSelected: (index) => setState(() => _selected = index),
    );
    final sheet = _MapStoreSheet(food: _stores[_selected]);
    final tab = _isMapTab(context);
    return Scaffold(
      backgroundColor: PanganKitaColors.surfaceWarm,
      bottomNavigationBar: tab ? _navigation : null,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) {
            // Keep the fixture pins clear of the controls on shorter screens.
            final scale = MediaQuery.textScalerOf(context);
            if (tab && bounds.maxHeight < scale.scale(_tabMinHeight)) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  header,
                  SizedBox(
                    height: scale.scale(_mapMinHeight) + _listActionSpace,
                    child: map,
                  ),
                  sheet,
                ],
              );
            }
            return Column(
              children: [
                header,
                Expanded(child: map),
                sheet,
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Displays the fixed example area above the map.
class _MapLocationHeadline extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      I18nText(
        'Toko di Sekitarmu',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      Row(
        children: [
          const Icon(
            Icons.location_on_outlined,
            size: 16,
            color: PanganKitaColors.brandPrimaryStrong,
          ),
          Expanded(
            child: I18nText(
              DemoSession.maybeOf(context)?.area ?? 'Mandala by Pass, Medan',
              maxLines: _isMapTab(context) ? null : 1,
              overflow: _isMapTab(context)
                  ? TextOverflow.clip
                  : TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    ],
  );
}

/// Opens the nearby list or selects the closest store without reading GPS.
class _MapActions extends StatelessWidget {
  const new(this.onNearest);
  final VoidCallback onNearest;

  void _showStores(BuildContext context) {
    if (_isMapTab(context)) {
      Navigator.pushNamed(
        context,
        AppRoutes.nearbyStores,
        arguments: NearbyOrigin.mapTab,
      ).ignore();
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Positioned(
    right: _mapInset,
    bottom: _mapBottomInset,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: _mapActionGap,
      children: [
        TextButton.icon(
          style: TextButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: PanganKitaColors.brandPrimaryStrong,
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          onPressed: () => _showStores(context),
          icon: const Icon(Icons.list, size: 18),
          label: const I18nText('Lihat daftar'),
        ),
        IconButton.filledTonal(
          tooltip: translateDisplayText(context, 'Terdekat'),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: PanganKitaColors.brandPrimaryStrong,
          ),
          onPressed: onNearest,
          icon: const Icon(Icons.my_location),
        ),
      ],
    ),
  );
}

/// Displays the handle above the selected store.
class _MapStoreSheetHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: _sheetHandleWidth,
      height: _sheetHandleHeight,
      decoration: const BoxDecoration(
        color: PanganKitaColors.borderNeutral,
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
    ),
  );
}

/// Displays the chosen fixture's merchant image.
class _MapStorePhoto extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.all(Radius.circular(14)),
    child: SizedBox.square(
      dimension: _sheetImageSize,
      child: Image.asset(
        food.id == 'buns'
            ? 'assets/prototype/store-croissants.webp'
            : food.image,
        fit: BoxFit.cover,
      ),
    ),
  );
}

/// Shows a sample rating rather than a verified review total.
class _MapStoreRating extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(Icons.star, size: 17, color: PanganKitaColors.brandAccent),
      Expanded(child: I18nText(food.rating.split(' ').first)),
    ],
  );
}

/// Provides map-list navigation and illustrative filter actions.
class _MapHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
    child: Row(
      children: [
        if (!_isMapTab(context))
          IconButton(
            tooltip: translateDisplayText(context, 'Kembali ke daftar toko'),
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
        const SizedBox(width: 8),
        const Expanded(child: _MapLocationHeadline()),
      ],
    ),
  );
}

/// Positions fixture pins on a hand-drawn schematic map.
class _MerchantMap extends StatelessWidget {
  const new({
    required this.stores,
    required this.visible,
    required this.filter,
    required this.onFilter,
    required this.onNearest,
    required this.selected,
    required this.onSelected,
  });

  final List<DemoFood> stores;
  final bool Function(DemoFood) visible;
  final String? filter;
  final ValueChanged<String> onFilter;
  final VoidCallback onNearest;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      ClipRect(child: CustomPaint(painter: _StreetPainter())),
      const Align(alignment: Alignment(-.42, .08), child: _CurrentLocation()),
      if (!_isMapTab(context) ||
          MediaQuery.textScalerOf(context).scale(1) <= 1) ...[
        const Positioned(
          left: 28,
          top: 170,
          child: _RoadLabel('Jl. Setia Budi', angle: -.35),
        ),
        const Positioned(
          right: PanganKitaSpacing.lg,
          bottom: 123,
          child: _RoadLabel('Mandala\nby Pass'),
        ),
      ],
      for (var index = 0; index < stores.length; index++)
        if (visible(stores[index]))
          Align(
            alignment: _markerPositions[index],
            child: _MerchantPin(
              food: stores[index],
              selected: selected == index,
              onTap: () => onSelected(index),
            ),
          ),
      _MapFilterChips(filter, onFilter),
      _MapActions(onNearest),
      const Positioned(
        left: _mapLabelInset,
        bottom: _mapBottomInset,
        child: ColoredBox(
          color: Colors.white,
          child: Padding(padding: EdgeInsets.all(4), child: I18nText('Medan')),
        ),
      ),
    ],
  );
}

/// Displays local category choices for the illustrative map.
class _MapFilterChips extends StatelessWidget {
  const new(this.filter, this.onFilter);
  final String? filter;
  final ValueChanged<String> onFilter;

  @override
  Widget build(BuildContext context) => Positioned(
    top: _mapInset + 2,
    left: _mapInset,
    right: _mapInset + 1,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final label in ['Buka sekarang', 'Diskon']) ...[
            FilterChip(
              shape: const StadiumBorder(),
              showCheckmark: false,
              selectedColor: PanganKitaColors.savingsSurface,
              backgroundColor: Colors.white,
              side: filter == label
                  ? const BorderSide(color: PanganKitaColors.brandPrimary)
                  : BorderSide.none,
              selected: filter == label,
              onSelected: (_) => onFilter(label),
              label: I18nText(label),
              avatar: Icon(
                label == 'Diskon' ? Icons.local_offer_outlined : Icons.schedule,
                size: _chipIconSize,
                color: PanganKitaColors.brandPrimaryStrong,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    ),
  );
}

/// Renders a selectable merchant marker from fixture data.
class _MerchantPin extends StatelessWidget {
  const new({required this.food, required this.selected, required this.onTap});

  final DemoFood food;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: const BorderRadius.all(Radius.circular(32)),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          constraints: BoxConstraints.tight(
            Size.square(selected ? _pinSelectedSize : _pinSize),
          ),
          decoration: BoxDecoration(
            color: PanganKitaColors.brandPrimaryStrong,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: _pinBorderWidth),
            boxShadow: const [
              BoxShadow(color: Color(0x33000000), blurRadius: 8),
            ],
          ),
          child: selected
              ? ClipOval(child: Image.asset(food.image, fit: BoxFit.cover))
              : const Icon(Icons.restaurant, color: Colors.white, size: 20),
        ),
        const SizedBox(height: 3),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 110),
          child: I18nText(
            food.merchant,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _mapInk,
              fontSize: _pinLabelSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Draws the reference location marker, not live GPS position.
class _CurrentLocation extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints.tight(const Size.square(_locationDiameter)),
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: Color(0x3346A9A9),
      shape: BoxShape.circle,
    ),
    child: Container(
      constraints: BoxConstraints.tight(
        const Size.square(_locationDotDiameter),
      ),
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: _locationDotBorder),
      ),
    ),
  );
}

/// Displays a static name or caption on the map illustration.
class _RoadLabel extends StatelessWidget {
  const new(this.label, {this.angle = 0});

  final String label;
  final double angle;

  @override
  Widget build(BuildContext context) => Transform.rotate(
    angle: angle,
    child: I18nText(
      label,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: _mapInk),
    ),
  );
}

/// Shows the locally selected merchant in a bottom sheet.
class _MapStoreSheet extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  BoxConstraints? _sheetConstraints(BuildContext context) {
    if (_isMapTab(context)) return null;
    return BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * _sheetHeightFraction,
    );
  }

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    constraints: _sheetConstraints(context),
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
      child: PairedActions(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _MapStoreSheetHeader(),
            const SizedBox(height: 10),
            _MapStoreSummary(food: food),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(
                context,
                AppRoutes.directions(food.id),
              ).ignore(),
              icon: const Icon(Icons.directions_outlined),
              label: const I18nText('Petunjuk Arah'),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: PanganKitaColors.brandPrimaryStrong,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pushNamed(
                context,
                AppRoutes.store(food.id),
              ).ignore(),
              icon: const Icon(Icons.chevron_right),
              label: const I18nText('Lihat Toko', textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Displays selected fixture identity, product, and rating.
class _MapStoreSummary extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      _MapStorePhoto(food: food),
      const SizedBox(width: 14),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.merchant,
              maxLines: _isMapTab(context) ? null : 2,
              overflow: _isMapTab(context)
                  ? TextOverflow.clip
                  : TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 5),
            _MapStoreRating(food: food),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 17),
                const SizedBox(width: 3),
                Expanded(child: Text('${food.metres} m')),
              ],
            ),
            const SizedBox(height: 5),
            I18nText(
              food.id == 'buns' ? '2 produk' : '1 produk',
              style: const TextStyle(
                color: PanganKitaColors.brandPrimaryStrong,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

/// Paints example streets and green areas with fixed geometry.
class _StreetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(const Color(0xFFF8F5EF), BlendMode.src);
    _drawBlocks(canvas, size);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * _parkLeft,
        size.height * _parkTop,
        size.width * _parkWidth,
        size.height * _parkHeight,
      ),
      Paint()..color = const Color(0xFFCFE7BB),
    );
    final road = Path()
      ..moveTo(0, size.height * .27)
      ..lineTo(size.width, size.height * .2)
      ..moveTo(0, size.height * .72)
      ..lineTo(size.width, size.height * .63);
    canvas.drawPath(
      road,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = _crossRoadWidth,
    );
    final highway = Path()
      ..moveTo(size.width * _mainRoadStart, 0)
      ..lineTo(size.width * _mainRoadEnd, size.height);
    canvas
      ..drawPath(
        highway,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = _mainRoadWidth + _roadBorderWidth,
      )
      ..drawPath(
        highway,
        Paint()
          ..color = const Color(0xFFFFDF91)
          ..style = PaintingStyle.stroke
          ..strokeWidth = _mainRoadWidth,
      );
  }

  /// Draws fixed parcel outlines used by the illustrative map background.
  void _drawBlocks(Canvas canvas, Size size) {
    final block = Paint()..color = const Color(0xFFECE8E1);
    final parcel = Paint()..color = const Color(0xFFF4F0E9);
    for (var x = -_streetStep; x < size.width; x += _streetStep) {
      for (var y = -_streetStep; y < size.height; y += _streetStep) {
        canvas
          ..drawRect(
            Rect.fromLTWH(
              x + _blockInset,
              y + _blockInset,
              _streetStep - _blockInset,
              _streetStep - _blockInset * 2,
            ),
            block,
          )
          ..drawRect(
            Rect.fromLTWH(
              x + _parcelInset,
              y + _parcelInset,
              _parcelWidth,
              _parcelHeight,
            ),
            parcel,
          );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StreetPainter oldDelegate) => false;
}
