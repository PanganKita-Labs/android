part of 'surplus_page.dart';

const _offlineGap = 12.0;

/// Last-shown stock is an illustration. Only a session draft can change.
class _SurplusOfflinePreview extends StatelessWidget {
  const new({required this.onAdd, required this.hasDraft});

  final VoidCallback onAdd;
  final bool hasDraft;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return Column(
      children: [
        _OfflineOffer(
          name: copy.merchantSurplusCroissant,
          photo: PreviewPhoto.croissant,
          stock: MerchantOfferExample.croissant.available,
        ),
        const Divider(height: 28, color: PanganKitaColors.borderNeutral),
        _OfflineOffer(
          name: copy.merchantSurplusChocolateBread,
          photo: PreviewPhoto.chocolate,
          stock: _ActiveListings._bread.available,
        ),
        const Divider(height: 32, color: PanganKitaColors.borderNeutral),
        _OfflineDraft(onAdd: onAdd, hasDraft: hasDraft),
      ],
    );
  }
}

class _OfflineBanner extends StatelessWidget {
  const new({required this.onRetry});
  final VoidCallback? onRetry;
  static const _warning = Color(0xFF853D0F);

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final retry = OutlinedButton(
      onPressed: onRetry,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, kMinInteractiveDimension),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        side: const BorderSide(color: _warning),
        foregroundColor: _warning,
      ),
      child: Text(
        onRetry == null ? copy.merchantOfflineRetry : copy.merchantFailureRetry,
      ),
    );
    const details = _OfflineStatus();
    final large = MediaQuery.textScalerOf(context).scale(1) > _tabWrapScale;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0C7),
        border: Border.all(color: const Color(0xFFE8C25F)),
        borderRadius: _cardRadius,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: large
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: PanganKitaSpacing.sm,
              children: [details, retry],
            )
          : Row(
              spacing: PanganKitaSpacing.sm,
              children: [
                const Expanded(child: details),
                retry,
              ],
            ),
    );
  }
}

class _OfflineStatus extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return Row(
      spacing: PanganKitaSpacing.sm,
      children: [
        const Icon(Icons.warning_amber_rounded, color: _OfflineBanner._warning),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                copy.merchantOfflineStatus,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: _OfflineBanner._warning),
              ),
              Text(
                copy.merchantOfflineUpdated,
                style: const TextStyle(color: _OfflineBanner._warning),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OfflineOffer extends StatelessWidget {
  const new({required this.name, required this.photo, required this.stock});

  final String name;
  final PreviewPhoto photo;
  final int stock;

  @override
  Widget build(BuildContext context) {
    final details = _OfflineDetails(name: name, stock: stock);
    final thumbnail = PreviewThumbnail(photo, size: _photoWidth);
    final lock = _StockLock(stock: stock);
    final large = MediaQuery.textScalerOf(context).scale(1) > _tabWrapScale;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.sm,
      children: [
        if (large) ...[
          Align(alignment: Alignment.centerLeft, child: thumbnail),
          details,
        ] else
          Row(
            spacing: _offlineGap,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              thumbnail,
              Expanded(child: details),
            ],
          ),
        if (large)
          lock
        else
          Padding(
            padding: const EdgeInsets.only(left: _photoWidth + _offlineGap),
            child: lock,
          ),
      ],
    );
  }
}

class _OfflineDetails extends StatelessWidget {
  const new({required this.name, required this.stock});

  final String name;
  final int stock;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: PanganKitaSpacing.xs,
      children: [
        Text(name, style: Theme.of(context).textTheme.titleMedium),
        Text(copy.merchantOfflineStock(stock)),
        Row(
          spacing: PanganKitaSpacing.xs,
          children: [
            const Icon(
              Icons.schedule,
              size: 18,
              color: PanganKitaColors.attentionText,
            ),
            Expanded(child: Text(copy.merchantOfflineDeadline)),
          ],
        ),
      ],
    );
  }
}

class _StockLock extends StatelessWidget {
  const new({required this.stock});
  final int stock;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF0ECE6),
        borderRadius: _cardRadius,
      ),
      padding: const EdgeInsets.all(PanganKitaSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: PanganKitaSpacing.xs,
        children: [
          const Icon(Icons.lock_outline, size: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: PanganKitaSpacing.xs,
              children: [
                Text(
                  copy.merchantOfflineLock,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  copy.merchantOfflineCount(stock),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OfflineDraft extends StatelessWidget {
  const new({required this.onAdd, required this.hasDraft});
  final bool hasDraft;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: PanganKitaColors.positiveSurface,
        borderRadius: _cardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PanganKitaSpacing.sm,
        children: [
          Row(
            spacing: _offlineGap,
            children: [
              const Icon(Icons.description_outlined, color: _green, size: 30),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: PanganKitaSpacing.xs,
                  children: [
                    Text(
                      copy.merchantOfflineDraftTitle,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(color: _green),
                    ),
                    Text(
                      copy.merchantOfflineDraftHint,
                      style: const TextStyle(
                        color: PanganKitaColors.brandPrimaryStrong,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (hasDraft) Text(copy.merchantEmptyReplacementNote),
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: Text(copy.merchantOfflineDraft, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
