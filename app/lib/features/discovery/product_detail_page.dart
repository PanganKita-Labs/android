import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/offer_price.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/demo_session.dart';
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

const _photoRatio = 1.88;
const _titleSize = 20.0;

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

  int get _remaining => widget.cart.remaining(widget.food);
  bool get _canIncrease =>
      _quantity < DemoCart.quantityLimit && _quantity < _remaining;

  final List<Set<DemoAddon>> _packageAddons = [{}];
  int get _quantity => _packageAddons.length;
  int get _total => _packageAddons.fold<int>(
    0,
    (sum, addons) =>
        sum +
        widget.food.priceRupiah +
        addons.fold<int>(0, (price, addon) => price + addon.priceRupiah),
  );

  /// Replaces page-local add-on choices for one package.
  ///
  /// The selection is sent to [DemoCart.addConfigured] on add-to-cart.
  void _selectAddons(int index, Set<DemoAddon> addons) =>
      setState(() => _packageAddons[index] = addons);

  /// Adds the chosen quantity and add-ons to the app-session cart.
  ///
  /// If [DemoCart.addConfigured] rejects a stock or line limit, a local notice
  /// appears. Otherwise, the cart route opens; no inventory is reserved.
  void _addToCart() {
    if (_remaining < _quantity) {
      DemoNotice.show(context, 'Jumlah melebihi stok yang tersedia.');
      return;
    }
    final added = widget.cart.addConfigured(widget.food, _packageAddons);
    if (!added) {
      DemoNotice.show(
        context,
        'Batas 10 item per pilihan. Ubah jumlah di keranjang.',
      );
      return;
    }
    Navigator.pushNamed<void>(context, AppRoutes.cart);
  }

  void _toggleFavorite() {
    final owner = DemoSession.read(context);
    if (owner == null) {
      setState(() => _favorite = !_favorite);
      return;
    }
    owner.account.toggleFavorite(widget.food);
  }

  void _decrease() => setState(_packageAddons.removeLast);
  void _increase() => setState(() => _packageAddons.add({}));

  @override
  Widget build(BuildContext context) => Scaffold(
    bottomNavigationBar: _CartAction(onAdd: _addToCart, total: _total),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: _pageGutter)
            .copyWith(top: _captionSize, bottom: _pageBottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DetailToolbar(
              favorite:
                  DemoSession.maybeOf(context)?.account
                      .isFavorite(widget.food) ??
                  _favorite,
              onFavorite: _toggleFavorite,
              onCopy: () => Navigator.pushNamed<void>(
                context,
                AppRoutes.share(widget.food.id),
              ).ignore(),
            ),
            const SizedBox(height: _bodyGap),
            _ProductSummary(food: widget.food),
            _FoodInformationLink(food: widget.food),
            const SizedBox(height: _bodyGap),
            ListenableBuilder(
              listenable: widget.cart.changes,
              builder: (context, child) => _QuantityPicker(
                quantity: _quantity,
                onDecrease: _quantity > 1 ? _decrease : null,
                onIncrease: _canIncrease ? _increase : null,
              ),
            ),
            if (widget.food != DemoFood.buns &&
                (DemoFood.examples.contains(widget.food) ||
                    widget.food == DemoFood.garlicBread))
              _ProductAddons(
                selectedByPackage: _packageAddons,
                onChanged: _selectAddons,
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
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          translateDisplayText(context, 'Detail produk'),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      IconButton(
        style: _toolbarStyle,
        tooltip: translateDisplayText(
          context,
          favorite ? 'Hapus favorit' : 'Favoritkan',
        ),
        onPressed: onFavorite,
        icon: Icon(
          favorite ? Icons.favorite : Icons.favorite_border,
          color: favorite ? PanganKitaColors.danger : Colors.black,
        ),
      ),
      const SizedBox(width: 12),
      IconButton(
        style: _toolbarStyle,
        tooltip: translateDisplayText(context, 'Bagikan produk'),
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
      Row(
        children: [
          Expanded(child: _MerchantSummary(food: food)),
          _StockBadge(food: food),
        ],
      ),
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
      OfferPrice(food: food),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const CircleAvatar(
          backgroundColor: PanganKitaColors.savingsSurface,
          child: Icon(
            Icons.schedule_outlined,
            color: PanganKitaColors.brandPrimary,
          ),
        ),
        title: const I18nText('Ambil hari ini'),
        subtitle: Text(
          DemoSession.maybeOf(context)?.listingFor(food.id)?.pickup ??
              '19.00–${food.pickupTime} WIB',
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed<void>(
          context,
          AppRoutes.store(food.id),
        ).ignore(),
      ),
    ],
  );
}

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

/// Displays add-on choices separately for each package.
class _ProductAddons extends StatelessWidget {
  const new({required this.selectedByPackage, required this.onChanged});
  final List<Set<DemoAddon>> selectedByPackage;
  final void Function(int, Set<DemoAddon>) onChanged;

  void _select(int index, DemoAddon option, bool value) {
    final selected = selectedByPackage[index];
    onChanged(
      index,
      value
          ? {...selected, option}
          : selected.where((item) => item != option).toSet(),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        _copy(context).discoveryExtras,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 10),
      for (var index = 0; index < selectedByPackage.length; index++) ...[
        if (selectedByPackage.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              _copy(context).discoveryPackageNumber(index + 1),
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        for (final option in DemoAddon.values)
          CheckboxListTile(
            value: selectedByPackage[index].contains(option),
            onChanged: (value) => _select(index, option, value ?? false),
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
      const I18nText('Jumlah paket'),
      DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Theme.of(context).dividerColor),
          borderRadius: const BorderRadius.all(Radius.circular(14)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: translateDisplayText(context, 'Kurangi jumlah'),
              style: _quantityStyle,
              onPressed: onDecrease,
              icon: const Icon(Icons.remove),
            ),
            Semantics(
              liveRegion: true,
              label: 'Jumlah $quantity',
              excludeSemantics: true,
              child: I18nText(
                '$quantity',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            IconButton(
              tooltip: translateDisplayText(context, 'Tambah jumlah'),
              style: _quantityStyle,
              onPressed: onIncrease,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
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
  foregroundColor: Colors.black54,
  disabledForegroundColor: Colors.grey,
);

class _FoodInformationLink extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const CircleAvatar(
      backgroundColor: PanganKitaColors.savingsSurface,
      child: Icon(
        Icons.shopping_bag_outlined,
        color: PanganKitaColors.brandPrimary,
      ),
    ),
    title: Text(_copy(context).uiFoodInformationTitle),
    subtitle: const I18nText('Bahan, alergen & penyimpanan'),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => Navigator.pushNamed<void>(
      context,
      AppRoutes.foodInformation(food.id),
    ).ignore(),
  );
}

class _StockBadge extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) {
    final remaining = DemoSession.maybeOf(context)?.available(food);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: PanganKitaColors.savingsSurface,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: I18nText(
        remaining == null ? food.stock : 'Sisa $remaining paket',
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: PanganKitaColors.brandPrimary),
      ),
    );
  }
}
