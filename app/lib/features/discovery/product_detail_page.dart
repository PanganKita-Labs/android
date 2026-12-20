import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';

AppLocalizations _copy(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));
const _contentGap = 10.0;
const _bodyGap = 8.0;
const _captionSize = 12.0;
const _detailCorner = 24.0;
const _pageBottom = 32.0;
const _pageGutter = 23.0;
const _sectionGap = 20.0;
const _photoRatio = 1.88;
const _titleSize = 20.0;
const _priceSize = 22.0;

/// Full-screen details for a selected offline listing example.
class ProductDetailPage extends StatefulWidget {
  /// Displays the offline [food] fixture and a shared [cart].
  ///
  /// The cart belongs to the app session; this page neither owns nor
  /// disposes it. Adding configured items changes only local preview data.
  const new({required this.food, required this.cart, super.key});

  /// Illustrative listing, not authoritative inventory or a live offer.
  final DemoFood food;

  /// App-owned demo cart shared with the home cart entry.
  final DemoCart cart;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

/// Owns the product preview's quantity, add-ons, and favorite state.
///
/// Cart mutations remain local to the app-session [DemoCart].
class _ProductDetailPageState extends State<ProductDetailPage> {
  bool _favorite = false;
  int _quantity = 1;
  Set<DemoAddon> _addons = {};

  /// Replaces page-local add-on choices with [addons].
  ///
  /// The selection is sent to [DemoCart.add] only on an add-to-cart action.
  void _selectAddons(Set<DemoAddon> addons) => setState(() => _addons = addons);

  /// Adds the chosen quantity and add-ons to the app-session cart.
  ///
  /// If [DemoCart.add] rejects the combined line limit, a local notice
  /// appears. Otherwise, the cart route opens; no inventory is reserved.
  void _addToCart() {
    final added = widget.cart.add(
      widget.food,
      quantity: _quantity,
      addons: _addons,
    );
    if (!added) {
      DemoNotice.show(
        context,
        'Batas pratinjau 10 item per pilihan. Ubah jumlah di keranjang.',
      );
      return;
    }
    Navigator.pushNamed<void>(context, AppRoutes.cart);
  }

  void _toggleFavorite() => setState(() => _favorite = !_favorite);
  void _decrease() => setState(() => _quantity--);
  void _increase() => setState(() => _quantity++);

  /// Copies labeled example product details to the device clipboard.
  ///
  /// Shows confirmation only while this page remains mounted.
  Future<void> _copyProduct() async {
    await Clipboard.setData(
      ClipboardData(
        text:
            '${widget.food.title} — ${widget.food.merchant}\n'
            '${widget.food.price} '
            '(contoh demo PanganKita, bukan penawaran aktif)',
      ),
    );
    if (!mounted) return;
    DemoNotice.show(context, 'Informasi produk demo disalin.');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    bottomNavigationBar: _CartAction(
      onAdd: _addToCart,
      total: DemoCartLine(
        food: widget.food,
        quantity: _quantity,
        addons: _addons.toList(),
      ).total,
    ),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: _pageGutter)
            .copyWith(top: _captionSize, bottom: _pageBottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DetailToolbar(
              favorite: _favorite,
              onFavorite: _toggleFavorite,
              onCopy: () {
                unawaited(_copyProduct());
              },
            ),
            const SizedBox(height: _sectionGap),
            _MerchantSummary(food: widget.food),
            const SizedBox(height: _sectionGap),
            _ProductSummary(food: widget.food),
            _FoodInformationLink(food: widget.food),
            const SizedBox(height: _bodyGap),
            _QuantityPicker(
              quantity: _quantity,
              onDecrease: _quantity > 1 ? _decrease : null,
              onIncrease: _quantity < DemoCart.quantityLimit ? _increase : null,
            ),
            const Divider(height: 32, color: PanganKitaColors.borderNeutral),
            _ProductAddons(selected: _addons, onChanged: _selectAddons),
            const SizedBox(height: _sectionGap),
            Text(
              _copy(context).discoveryLocal,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    ),
  );
}

/// Provides navigation, sharing, and local favorite controls.
class _DetailToolbar extends StatelessWidget {
  const new({
    required this.favorite,
    required this.onFavorite,
    required this.onCopy,
  });
  final bool favorite;
  final VoidCallback onFavorite;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      BackButton(style: _toolbarStyle),
      Expanded(
        child: Text(
          _copy(context).discoveryDetail,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      IconButton(
        style: _toolbarStyle,
        tooltip: favorite ? 'Hapus favorit sementara' : 'Favoritkan sementara',
        onPressed: onFavorite,
        icon: Icon(
          favorite ? Icons.favorite : Icons.favorite_border,
          color: favorite ? PanganKitaColors.danger : Colors.black,
        ),
      ),
      const SizedBox(width: 12),
      IconButton(
        style: _toolbarStyle,
        tooltip: translateDisplayText(context, 'Salin informasi produk'),
        onPressed: onCopy,
        icon: const Icon(Icons.share_outlined),
      ),
    ],
  );
}

final ButtonStyle _toolbarStyle = IconButton.styleFrom(
  backgroundColor: Colors.white,
  foregroundColor: Colors.black,
  minimumSize: const Size.square(48),
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(10)),
  ),
);

class _MerchantSummary extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _bodyGap,
    children: [
      Text(food.merchant, style: Theme.of(context).textTheme.titleMedium),
      I18nText(
        food.pickupAddress,
        style: const TextStyle(color: PanganKitaColors.textSecondaryCool),
      ),
    ],
  );
}

/// Shows the local example's base price, pickup deadline and savings.
class _ProductSummary extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: _contentGap,
    children: [
      _ProductPhoto(food: food),
      Semantics(
        header: true,
        child: DefaultTextStyle.merge(
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontSize: _titleSize, fontWeight: FontWeight.w700),
          child: food.id == 'buns'
              ? const Text('Mawar Coconut Buns')
              : Text(food.title),
        ),
      ),
      Text(
        food.id == 'buns'
            ? _copy(context).discoveryBuns
            : _copy(context).uiSampleProduct,
      ),
      _ProductPrices(food: food),
      Row(
        spacing: _bodyGap,
        children: [
          const Icon(
            Icons.schedule_outlined,
            color: PanganKitaColors.brandPrimary,
            size: _titleSize,
          ),
          Expanded(
            child: Text(
              _copy(context).discoveryPickup(food.pickupTime),
              style: const TextStyle(color: PanganKitaColors.brandPrimary),
            ),
          ),
        ],
      ),
    ],
  );
}

/// Renders the reference image with its layout and semantics.
class _ProductPhoto extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.all(Radius.circular(_detailCorner)),
    child: AspectRatio(
      aspectRatio: _photoRatio,
      child: Image.asset(
        food.image,
        fit: BoxFit.cover,
        semanticLabel: food.title,
      ),
    ),
  );
}

/// Displays local add-on choices and reports selected options.
class _ProductAddons extends StatelessWidget {
  const new({required this.selected, required this.onChanged});
  final Set<DemoAddon> selected;
  final ValueChanged<Set<DemoAddon>> onChanged;

  /// Reports a new add-on set after toggling [option] to [value].
  ///
  /// The caller owns the selection; this widget creates a replacement set.
  void _select(DemoAddon option, bool value) => onChanged(
    value
        ? {...selected, option}
        : selected.where((item) => item != option).toSet(),
  );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        _copy(context).discoveryExtras,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 10),
      for (final option in DemoAddon.values)
        CheckboxListTile(
          value: selected.contains(option),
          onChanged: (value) => _select(option, value ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          activeColor: PanganKitaColors.brandAccent,
          dense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          title: I18nText(option.label, style: const TextStyle(fontSize: 12)),
          secondary: I18nText(
            '+${formatRupiah(option.priceRupiah)}',
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ),
    ],
  );
}

/// Reports user-requested quantity changes to the page state.
class _QuantityPicker extends StatelessWidget {
  const new({
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
  });
  final int quantity;
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(_copy(context).discoveryQuantity),
      Row(
        mainAxisSize: MainAxisSize.min,
        spacing: _bodyGap,
        children: [
          IconButton.filledTonal(
            tooltip: translateDisplayText(context, 'Kurangi jumlah contoh'),
            style: _quantityStyle,
            onPressed: onDecrease,
            icon: const Icon(Icons.remove),
          ),
          Semantics(
            liveRegion: true,
            label: 'Jumlah contoh $quantity',
            excludeSemantics: true,
            child: I18nText(
              '$quantity',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          IconButton.filledTonal(
            tooltip: translateDisplayText(context, 'Tambah jumlah contoh'),
            style: _quantityStyle,
            onPressed: onIncrease,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    ],
  );
}

class _CartAction extends StatelessWidget {
  const new({required this.onAdd, required this.total});
  final VoidCallback onAdd;
  final int total;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _bodyGap,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(_copy(context).discoveryTotal),
                Text(
                  formatRupiah(total),
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: PanganKitaColors.brandPrimary),
                ),
              ],
            ),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.shopping_cart_outlined),
              label: Text(
                _copy(context).discoveryCart,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

final ButtonStyle _quantityStyle = IconButton.styleFrom(
  minimumSize: const Size.square(48),
  backgroundColor: PanganKitaColors.borderNeutral,
  foregroundColor: Colors.black54,
  disabledForegroundColor: Colors.grey,
);

class _FoodInformationLink extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(Icons.info, color: PanganKitaColors.brandPrimary),
    title: Text(_copy(context).uiFoodInformationTitle),
    subtitle: Text(_copy(context).discoveryUnknown),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => Navigator.pushNamed<void>(
      context,
      AppRoutes.foodInformation(food.id),
    ).ignore(),
  );
}

class _ProductPrices extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _contentGap,
    children: [
      Wrap(
        spacing: _bodyGap,
        runSpacing: PanganKitaSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          I18nText(
            food.price,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: _priceSize,
              color: PanganKitaColors.brandPrimary,
            ),
          ),
          I18nText(
            food.original,
            style: const TextStyle(
              color: Colors.grey,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ),
      Text(
        food.id == 'buns'
            ? _copy(context).discoveryBoxSavings(formatRupiah(food.savedRupiah))
            : _copy(context).discoverySavings(formatRupiah(food.savedRupiah)),
        style: const TextStyle(color: PanganKitaColors.brandPrimary),
      ),
    ],
  );
}
