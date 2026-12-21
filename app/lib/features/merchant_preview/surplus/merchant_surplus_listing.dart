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
    required this.onOpen,
    this.savings = _defaultDiscount,
    this.pickup = '18.00–20.00 WIB',

    super.key,
  });

  /// Opens management for a catalog listing.
  final VoidCallback onOpen;

  /// Percent saved relative to the original price.
  final int savings;

  /// Store-supplied pickup window.
  final String pickup;

  /// Listing title.
  final String name;

  /// Artwork chosen for the row.
  final PreviewPhoto symbol;

  static const _defaultDiscount = 50;

  /// Current example price.
  final String price;

  /// Original example price.
  final String oldPrice;

  /// Localized example stock summary.
  final String count;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Column(
        children: [
          Row(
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
                  savings: savings,
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.schedule, size: 18, color: _green),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  "${translateDisplayText(context, 'Ambil')} $pickup",
                  style: const TextStyle(color: _green, fontSize: 13),
                ),
              ),
              _SurplusItemMenu(onOpen),
            ],
          ),
        ],
      ),
    ),
  );
}

class _SurplusItemMenu extends StatelessWidget {
  const new(this.onOpen);
  final VoidCallback onOpen;
  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    tooltip: translateDisplayText(context, 'Opsi penawaran'),
    onSelected: (_) => onOpen(),
    child: ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: kMinInteractiveDimension,
        minWidth: kMinInteractiveDimension + PanganKitaSpacing.sm,
      ),
      child: Center(
        child: Text(
          _labels(context).sellerManage,
          style: const TextStyle(color: _green, fontWeight: FontWeight.w700),
        ),
      ),
    ),
    itemBuilder: (context) => [
      PopupMenuItem(
        value: 'manage',
        child: Text(_labels(context).merchantManageTitle),
      ),
    ],
  );
}

class _SurplusItemDetails extends StatelessWidget {
  const new({
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.count,
    required this.savings,
  });

  final String name;
  final String price;
  final String oldPrice;
  final String count;
  final int savings;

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
      _SurplusPrices(price: price, oldPrice: oldPrice, savings: savings),
      const SizedBox(height: PanganKitaSpacing.xs),
      Text(count, style: const TextStyle(color: _ink, fontSize: 13)),
    ],
  );
}

class _SurplusPrices extends StatelessWidget {
  const new({
    required this.price,
    required this.oldPrice,
    required this.savings,
  });

  final String price;
  final String oldPrice;
  final int savings;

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
          fontSize: 20,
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
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: const BoxDecoration(
          color: PanganKitaColors.positiveSurface,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Text(
          _labels(context).merchantOfferSavings(savings),
          style: const TextStyle(
            fontSize: 10,
            color: _green,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );
}
