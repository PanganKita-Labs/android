part of 'surplus_page.dart';

class _SurplusClosedOffers extends StatelessWidget {
  const new({required this.onCopy, required this.onOrders});

  final ValueChanged<MerchantCopyExample> onCopy;
  final VoidCallback onOrders;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _ClosedOffer(
        example: MerchantCopyExample.bread,
        onCopy: onCopy,
        details: _StoreQueueLink(onOrders: onOrders),
      ),
      const Divider(height: 36, color: PanganKitaColors.borderNeutral),
      _ClosedOffer(
        example: MerchantCopyExample.croissant,
        onCopy: onCopy,
        details: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: PanganKitaSpacing.xs,
          children: [
            Text(_labels(context).closedEnd),
            Text(_labels(context).closedLimit),
          ],
        ),
      ),
      const SizedBox(height: PanganKitaSpacing.md),
      const _ClosedOfferNote(),
    ],
  );
}

class _ClosedOffer extends StatelessWidget {
  const new({
    required this.example,
    required this.onCopy,
    required this.details,
  });

  final MerchantCopyExample example;
  final ValueChanged<MerchantCopyExample> onCopy;
  final Widget details;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final bread = example == MerchantCopyExample.bread;
    final action = bread ? labels.closedRepeatBread : labels.merchantCopyEntry;
    final artwork = PreviewThumbnail(
      bread ? PreviewPhoto.chocolate : PreviewPhoto.croissant,
      size: _photoWidth,
    );
    final large = MediaQuery.textScalerOf(context).scale(1) > _tabWrapScale;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.sm,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!large) ...[artwork, const SizedBox(width: 12)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: PanganKitaSpacing.sm,
                children: [
                  if (large) artwork,
                  _ClosedOfferHeader(
                    example: example,
                    action: action,
                    onCopy: onCopy,
                  ),
                  details,
                ],
              ),
            ),
          ],
        ),
        OutlinedButton(
          onPressed: () => onCopy(example),
          child: Text(action, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _ClosedOfferHeader extends StatelessWidget {
  const new({
    required this.example,
    required this.action,
    required this.onCopy,
  });

  final MerchantCopyExample example;
  final String action;
  final ValueChanged<MerchantCopyExample> onCopy;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final bread = example == MerchantCopyExample.bread;
    final name = bread
        ? labels.merchantSurplusChocolateBread
        : labels.merchantCopySampleName;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: PanganKitaSpacing.sm,
            children: [
              Text(name, style: Theme.of(context).textTheme.titleMedium),
              _ClosedStatus(soldOut: bread),
            ],
          ),
        ),
        PopupMenuButton<MerchantCopyExample>(
          tooltip: translateDisplayText(context, 'Opsi penawaran'),
          onSelected: onCopy,
          itemBuilder: (_) => [
            PopupMenuItem(value: example, child: Text(action)),
          ],
        ),
      ],
    );
  }
}

class _ClosedStatus extends StatelessWidget {
  const new({required this.soldOut});
  final bool soldOut;
  static const _dotSize = 8.0;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final ink = soldOut ? _ink : PanganKitaColors.attentionText;
    return Wrap(
      spacing: PanganKitaSpacing.sm,
      runSpacing: PanganKitaSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: soldOut
                ? PanganKitaColors.borderNeutral
                : PanganKitaColors.urgencySurface,
            borderRadius: _cardRadius,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: _dotSize, color: ink),
              const SizedBox(width: PanganKitaSpacing.xs),
              Flexible(
                child: Text(
                  soldOut ? labels.closedSold : labels.merchantCopyClosedSample,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.w700, color: ink),
                ),
              ),
            ],
          ),
        ),
        if (soldOut)
          Text(labels.closedZero, style: const TextStyle(color: _muted)),
      ],
    );
  }
}

/// The queue includes all store orders, not only this product's orders.
class _StoreQueueLink extends StatelessWidget {
  const new({required this.onOrders});

  final VoidCallback onOrders;

  @override
  Widget build(BuildContext context) {
    final count = MerchantOrderExample.values.length;
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labels.closedQueue(count)),
        TextButton.icon(
          onPressed: onOrders,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size(48, 48),
          ),
          icon: const Icon(Icons.arrow_forward, size: 18),
          iconAlignment: IconAlignment.end,
          label: Text(labels.closedOrderLink(count)),
        ),
      ],
    );
  }
}

class _ClosedOfferNote extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: PanganKitaColors.surfaceContainerLow,
      border: Border.all(color: PanganKitaColors.borderNeutral),
      borderRadius: _cardRadius,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.lightbulb_outline, color: _muted, size: 21),
        const SizedBox(width: PanganKitaSpacing.sm),
        Expanded(child: Text(_labels(context).closedTip)),
      ],
    ),
  );
}
