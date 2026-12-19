part of 'surplus_page.dart';

/// An example offer row whose actions are independent of its artwork.
class MerchantSurplusListing extends StatelessWidget {
  /// A management action is available for a supported example only.
  const new({
    required this.name,
    required this.symbol,
    required this.price,
    required this.oldPrice,
    required this.count,
    this.example,
    this.onManage,
    super.key,
  });

  /// Listing title.
  final String name;

  /// Artwork chosen for the row.
  final PreviewPhoto symbol;

  /// Offer identity, independent of the thumbnail.
  final MerchantOfferExample? example;

  /// Opens management for the selected example.
  final ValueChanged<MerchantOfferExample>? onManage;

  /// Current example price.
  final String price;

  /// Original example price.
  final String oldPrice;

  /// Localized example stock summary.
  final String count;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      PreviewThumbnail(symbol, size: _photoWidth),
      const SizedBox(width: 12),
      Expanded(
        child: _SurplusItemDetails(
          name: name,
          price: price,
          oldPrice: oldPrice,
          count: count,
        ),
      ),
      _SurplusItemMenu(example: example, onManage: onManage),
    ],
  );
}

class _SurplusItemMenu extends StatelessWidget {
  const new({required this.example, required this.onManage});
  final MerchantOfferExample? example;
  final ValueChanged<MerchantOfferExample>? onManage;
  void _openAction(BuildContext context) {
    final selected = example;
    final manage = onManage;
    if (selected != null && manage != null) {
      manage(selected);
      return;
    }
    DemoNotice.show(
      context,
      'Mengelola penawaran belum tersedia dalam pratinjau ini.',
    );
  }

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    tooltip: translateDisplayText(context, 'Opsi penawaran contoh'),
    onSelected: (_) => _openAction(context),
    itemBuilder: (context) => [
      if (example != null && onManage != null)
        PopupMenuItem(
          value: 'manage',
          child: Text(_labels(context).merchantManageTitle),
        )
      else
        const PopupMenuItem(value: 'edit', child: I18nText('Edit penawaran')),
    ],
  );
}

class _SurplusItemDetails extends StatelessWidget {
  const new({
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.count,
  });

  final String name;
  final String price;
  final String oldPrice;
  final String count;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        name,
        style: const TextStyle(
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontWeight: FontWeight.w700,
          color: _ink,
          fontSize: 16,
        ),
      ),
      const SizedBox(height: 3),
      _SurplusPrices(price: price, oldPrice: oldPrice),
      const SizedBox(height: PanganKitaSpacing.xs),
      Text(count, style: const TextStyle(color: _ink, fontSize: 13)),
      const SizedBox(height: PanganKitaSpacing.xs),
      const Row(
        children: [
          Icon(Icons.schedule, size: 15, color: _muted),
          SizedBox(width: PanganKitaSpacing.xs),
          Flexible(
            child: I18nText(
              'Ambil 18.00–20.00 WIB',
              style: TextStyle(
                color: _muted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

class _SurplusPrices extends StatelessWidget {
  const new({required this.price, required this.oldPrice});

  final String price;
  final String oldPrice;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: _priceGap,
    runSpacing: PanganKitaSpacing.xs,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(
        price,
        style: const TextStyle(
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontWeight: FontWeight.w700,
          color: _green,
        ),
      ),
      Text(
        oldPrice,
        style: const TextStyle(
          decoration: TextDecoration.lineThrough,
          color: _muted,
          fontSize: 11,
        ),
      ),
      const _SurplusSavingsBadge(),
    ],
  );
}

class _SurplusSavingsBadge extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: PanganKitaColors.positiveSurface,
      borderRadius: _cardRadius,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: PanganKitaSpacing.xs,
      vertical: 2,
    ),
    child: const I18nText(
      'Hemat 50%',
      style: TextStyle(
        color: _green,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}
