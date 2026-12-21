import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/copy_text.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const _bunsStock = 5;
const _badgeGap = 4.0;
const _reviewPhotoHeight = 70.0;
const _badgeFontSize = 10.0;

const _inset = 16.0;
const _heroHeight = 185.0;
const _panelOverlap = 18.0;
const _avatarRadius = 26.0;
const _productPhoto = 88.0;
const _productPhotoHeight = 87.0;
const _navHeight = 60.0;
const _tabIndicatorHeight = 3.0;
const _priceGap = 5.0;
const _cardTopGap = 10.0;

/// Returns the category label displayed for the fixture store.
String _storeCategory(DemoFood food) =>
    food.id == 'buns' ? 'Roti & Pastry' : food.category;

/// Store preview based on the shopping design, using sample merchant data.
class StoreDetailPage extends StatefulWidget {
  /// Displays the fixture merchant identified by [food].
  ///
  /// [cart] belongs to the app session, so this widget does not dispose it.
  /// Adding a product changes local cart state, not merchant inventory.
  const new({required this.food, required this.cart, super.key});

  /// Product used to identify the sample merchant.
  final DemoFood food;

  /// Local cart; additions do not reserve inventory.
  final DemoCart cart;

  @override
  State<StoreDetailPage> createState() => _StoreDetailPageState();
}

/// Owns the selected example store tab and local cart actions.
///
/// No merchant records, availability, or checkout state are fetched remotely.
class _StoreDetailPageState extends State<StoreDetailPage> {
  bool _favorite = false;
  int _tab = 0;
  Iterable<DemoFood> get _products {
    final merchant = widget.food.merchant;
    final foods =
        DemoSession.maybeOf(context)?.storeProducts(widget.food.store) ??
        [
          ...DemoFood.examples,
          DemoFood.garlicBread,
        ].where((item) => item.merchant == merchant);
    return [
      for (final item in foods)
        if (item.id == widget.food.id) item,
      for (final item in foods)
        if (item.id != widget.food.id) item,
    ];
  }

  /// Attempts to add [food] to the session cart and reports the outcome.
  ///
  /// A successful addition notifies the cart's listeners. When its
  /// quantity limit is reached, feedback appears without modifying the cart.
  void _add(DemoFood food) {
    final max =
        DemoSession.read(context)?.available(food) ?? DemoCart.quantityLimit;
    final inCart = widget.cart.lines
        .where((line) => line.food.id == food.id)
        .fold<int>(0, (n, line) => n + line.quantity);
    final added = inCart < max && widget.cart.add(food);
    final notice = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: I18nText(
          added
              ? 'Produk ditambahkan ke keranjang.'
              : 'Batas jumlah dalam keranjang sudah tercapai.',
        ),
      ),
    );
    unawaited(notice.closed);
  }

  /// Requests copying the fixture merchant name to the clipboard.
  ///
  /// Copy completion is not awaited before a local notice appears.
  void _copyMerchant() =>
      copyText(context, widget.food.merchant, 'Nama toko disalin.').ignore();

  bool get _saved =>
      DemoSession.maybeOf(context)?.account
          .isFavoriteStore(widget.food.store) ??
      _favorite;
  void _toggle() {
    final owner = DemoSession.read(context);
    if (owner == null) {
      setState(() => _favorite = !_favorite);
      return;
    }
    owner.account.toggleFavoriteStore(widget.food.store);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    appBar: AppBar(
      backgroundColor: Colors.white,
      title: const I18nText('Detail Toko'),
      actions: [
        IconButton(
          tooltip: translateDisplayText(
            context,
            _saved ? 'Hapus favorit' : 'Favoritkan',
          ),
          onPressed: _toggle,
          icon: Icon(
            _saved ? Icons.favorite : Icons.favorite_border,
            color: _saved ? PanganKitaColors.danger : null,
          ),
        ),
        IconButton(
          tooltip: translateDisplayText(context, 'Salin nama toko'),
          onPressed: _copyMerchant,
          icon: const Icon(Icons.copy_outlined),
        ),
      ],
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _StoreTop(food: widget.food),
          _StoreTabs(
            selected: _tab,
            onSelected: (tab) => setState(() => _tab = tab),
          ),
          if (_tab == 0) ...[
            for (final food in _products)
              _StoreEntry(food: food, onAdd: () => _add(food)),
            if (_products.isEmpty) const Center(child: I18nText('Stok habis')),
          ] else if (_tab == 1)
            _StoreReviews(food: widget.food)
          else
            _StoreAbout(food: widget.food),
        ],
      ),
    ),
    bottomNavigationBar: _CartFooter(cart: widget.cart),
  );
}

/// Displays store imagery and page-level navigation actions.
class _StoreTop extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Image.asset(
        food.id == 'buns'
            ? 'assets/prototype/store-croissants.webp'
            : food.image,
        height: _heroHeight,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
      Padding(
        padding: const EdgeInsets.only(top: _heroHeight - _panelOverlap),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _inset,
              vertical: 13,
            ),
            child: Column(
              children: [
                _MerchantSummary(food: food),
                const SizedBox(height: 12),
                _PickupSummary(food: food),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}

/// Shows fixture merchant identity and review information.
class _MerchantSummary extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        radius: _avatarRadius,
        backgroundColor: PanganKitaColors.savingsSurface,
        backgroundImage: food.id == 'buns'
            ? const AssetImage('assets/prototype/mawar-mark.webp')
            : null,
        child: food.id == 'buns'
            ? null
            : I18nText(food.merchant.substring(0, 1)),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.merchant,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            I18nText(
              _storeCategory(food),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            _StoreRating(food: food),
            Text(
              '${food.metres} m',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      _StoreStatus(open: food.openNow),
    ],
  );
}

/// Displays the static rating of the selected example store.
class _StoreRating extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(Icons.star, size: 14, color: PanganKitaColors.brandAccent),
      const SizedBox(width: 3),
      Flexible(
        child: I18nText(
          food.rating,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    ],
  );
}

/// Shows the store’s current availability.
class _StoreStatus extends StatelessWidget {
  const new({required this.open});
  final bool open;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: PanganKitaColors.savingsSurface,
      borderRadius: BorderRadius.all(Radius.circular(20)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      child: I18nText(open ? 'Buka' : 'Tutup'),
    ),
  );
}

/// Displays sample pickup information without live geolocation.
class _PickupSummary extends StatelessWidget {
  const new({required this.food});

  static const _rowGap = 5.0;
  final DemoFood food;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: const BoxDecoration(
      border: Border.fromBorderSide(
        BorderSide(color: PanganKitaColors.borderNeutral),
      ),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            spacing: _rowGap,
            children: [
              _PickupRow(
                icon: const Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: PanganKitaColors.brandPrimary,
                ),
                label: food.pickupAddress,
              ),
              _PickupRow(
                icon: const Icon(
                  Icons.access_time,
                  size: 18,
                  color: PanganKitaColors.brandAccent,
                ),
                label: food.id == 'buns'
                    ? 'Ambil 19.30–20.30'
                    : 'Batas pickup: ${food.pickupTime}',
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pushNamed(
            context,
            AppRoutes.directions(food.id),
          ).ignore(),
          child: const I18nText('Lihat peta ›'),
        ),
      ],
    ),
  );
}

class _PickupRow extends StatelessWidget {
  const new({required this.icon, required this.label});

  final Icon icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      icon,
      const SizedBox(width: 7),
      Expanded(child: I18nText(label)),
    ],
  );
}

/// Selects one of the local merchant detail sections.
class _StoreTabs extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: Row(
      children: [
        for (final (index, label) in ['Produk', 'Ulasan', 'Tentang'].indexed)
          Expanded(
            child: Column(
              children: [
                TextButton(
                  onPressed: () => onSelected(index),
                  child: I18nText(
                    label,
                    style: TextStyle(
                      color: selected == index
                          ? PanganKitaColors.brandPrimaryStrong
                          : PanganKitaColors.textPrimary,
                      fontWeight: selected == index
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
                Container(
                  height: _tabIndicatorHeight,
                  color: selected == index
                      ? PanganKitaColors.brandPrimaryStrong
                      : Colors.transparent,
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

/// Displays [food] from the local example store.
///
/// The caller supplies [onAdd], which is invoked by the product action.
/// This display widget does not own or mutate a cart directly.
class _StoreProduct extends StatelessWidget {
  const new({required this.food, required this.onAdd});

  final DemoFood food;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.symmetric(horizontal: _inset)
        .copyWith(top: _cardTopGap),
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            child: Image.asset(
              food.image,
              width: _productPhoto,
              height: _productPhotoHeight,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: _ProductText(food: food)),
          IconButton.filled(
            tooltip: translateDisplayText(
              context,
              'Tambah produk ke keranjang',
            ),
            onPressed: onAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    ),
  );
}

/// Renders food name, price, and stock preview metadata.
class _ProductText extends StatelessWidget {
  const new({required this.food});
  int _available(BuildContext context) =>
      DemoSession.maybeOf(context)?.available(food) ?? _bunsStock;

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      I18nText(
        food.id == 'buns'
            ? food.title.replaceFirst(' (Isi 5 pcs)', '')
            : food.title,
        style: Theme.of(context).textTheme.titleSmall,
      ),
      if (food.id == 'buns')
        Wrap(
          spacing: PanganKitaSpacing.sm,
          runSpacing: _badgeGap,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const I18nText(
              'Isi 5 pcs',
              style: TextStyle(color: Colors.black54),
            ),
            _ProductBadge('Sisa ${_available(context)} paket', warm: true),
          ],
        )
      else if (food.id == 'garlic-bread')
        const I18nText(
          'Roti panggang dengan garlic butter dan keju',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.black54),
        ),
      _StorePrice(food: food),
      const SizedBox(height: _badgeGap),
      Wrap(
        spacing: _badgeGap,
        runSpacing: 2,
        children: [
          _ProductBadge(food.saving),
          if (food.flash) const _ProductBadge('Flash Sale', warm: true),
        ],
      ),
    ],
  );
}

/// Shows review previews without submitting or fetching reviews.
class _StoreReviews extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.all(_inset),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          I18nText(
            'Ulasan toko',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.star, color: PanganKitaColors.brandAccent),
              const SizedBox(width: 8),
              I18nText(food.rating),
            ],
          ),
          const SizedBox(height: 16),
          for (final review
              in DemoSession.maybeOf(context)?.reviewsFor(food.store) ??
                  const <StoreReview>[]) ...[
            Text('${review.author} · ${review.stars} ★'),
            Text(review.text),
            if (review.photo case final photo?)
              Image.asset(photo, height: _reviewPhotoHeight),
            const Divider(),
          ],
          const I18nText('Vincent · 5 bintang'),
          const SizedBox(height: 8),
          const I18nText('Rotinya enak dan pengambilannya cepat.'),
        ],
      ),
    ),
  );
}

/// Displays reference information about the example store.
class _StoreAbout extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.all(_inset),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          I18nText(
            'Tentang toko',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          I18nText(
            food.merchant,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          I18nText('Kategori: ${_storeCategory(food)}'),
          const SizedBox(height: 8),
          I18nText('Lokasi pickup: ${food.pickupAddress}'),
          const SizedBox(height: 8),
          I18nText('Batas pickup: ${food.pickupTime}'),
          const SizedBox(height: 16),
          const I18nText('Tunjukkan kode pesanan di kasir.'),
        ],
      ),
    ),
  );
}

/// Provides the local cart action and preview summary.
class _CartFooter extends StatelessWidget {
  const new({required this.cart});

  final DemoCart cart;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) => SafeArea(
      top: false,
      child: ColoredBox(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: _inset, vertical: 7),
          child: SizedBox(
            height: _navHeight,
            child: FilledButton(
              style: FilledButton.styleFrom(shape: const StadiumBorder()),
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.cart).ignore(),
              child: Row(
                children: [
                  Expanded(
                    child: I18nText(
                      '${cart.itemCount} item · ${formatRupiah(cart.subtotal)}',
                      maxLines: 2,
                    ),
                  ),
                  const Icon(Icons.shopping_bag_outlined),
                  const SizedBox(width: 7),
                  const Flexible(child: I18nText('Lihat Keranjang')),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _ProductBadge extends StatelessWidget {
  const new(this.text, {this.warm = false});
  final String text;
  final bool warm;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      color: warm
          ? PanganKitaColors.urgencySurface
          : PanganKitaColors.savingsSurface,
      borderRadius: const BorderRadius.all(Radius.circular(12)),
    ),
    child: I18nText(
      text,
      style: TextStyle(
        fontSize: _badgeFontSize,
        fontWeight: FontWeight.bold,
        color: warm ? const Color(0xFF994200) : PanganKitaColors.brandPrimary,
      ),
    ),
  );
}

class _StoreEntry extends StatelessWidget {
  const new({required this.food, required this.onAdd});
  final DemoFood food;
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () =>
        Navigator.pushNamed<void>(context, AppRoutes.product(food.id)).ignore(),
    child: _StoreProduct(food: food, onAdd: onAdd),
  );
}

class _StorePrice extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: _priceGap,
    children: [
      I18nText(
        food.price,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: PanganKitaColors.brandPrimaryStrong),
      ),
      I18nText(
        food.original,
        style: const TextStyle(
          color: Colors.black45,
          decoration: TextDecoration.lineThrough,
        ),
      ),
    ],
  );
}
