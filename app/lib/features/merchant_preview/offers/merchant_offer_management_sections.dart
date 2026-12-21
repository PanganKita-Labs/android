part of 'merchant_offer_management_page.dart';

const _panelPadding = EdgeInsets.all(12);
const _panelShape = RoundedRectangleBorder(
  side: BorderSide(color: PanganKitaColors.borderNeutral),
  borderRadius: BorderRadius.all(Radius.circular(PanganKitaRadii.control)),
);

class _MerchantOfferManagementSections extends StatelessWidget {
  const new({
    required this.example,
    required this.paused,
    required this.noticeVisible,
    required this.scroll,
    required this.onDismiss,
    required this.onToggle,
    required this.onEdit,
  });

  final MockListing example;
  final bool paused;
  final bool noticeVisible;
  final ScrollController scroll;
  final VoidCallback onDismiss;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scroll,
      padding: const EdgeInsets.symmetric(
        horizontal: PanganKitaSpacing.md,
        vertical: PanganKitaSpacing.sm,
      ),
      children: [
        Text(
          merchantSubtitle(context),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        if (noticeVisible)
          _OfferNotice(
            status: paused ? _OfferStatus.paused : _OfferStatus.active,
            onDismiss: onDismiss,
          ),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
            child: _OfferSummary(example: example, paused: paused),
          ),
        ),
        _OfferCounts(example: example),
        _MerchantOfferManagementDetails(example),
        const SizedBox(height: PanganKitaSpacing.md),
        _ManagementActions(paused: paused, onToggle: onToggle, onEdit: onEdit),
        const SizedBox(height: PanganKitaSpacing.md),
      ],
    );
  }
}

enum _OfferStatus { active, paused, published }

class _OfferNotice extends StatelessWidget {
  const new({required this.status, required this.onDismiss});

  final _OfferStatus status;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final paused = status == _OfferStatus.paused;
    final ink = paused
        ? PanganKitaColors.textPrimary
        : PanganKitaColors.brandPrimaryStrong;
    return Card(
      margin: const EdgeInsets.only(bottom: PanganKitaSpacing.sm),
      color: paused
          ? PanganKitaColors.urgencySurface
          : PanganKitaColors.positiveSurface,
      shape: _panelShape,
      child: Padding(
        padding: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
        child: Row(
          children: [
            Icon(
              paused ? Icons.pause_circle_outline : Icons.check_circle_outline,
              color: ink,
            ),
            const SizedBox(width: PanganKitaSpacing.sm),
            Expanded(
              child: _NoticeText(status: status, ink: ink),
            ),
            IconButton(
              tooltip: labels.merchantManageDismiss,
              icon: const Icon(Icons.close),
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}

class _NoticeText extends StatelessWidget {
  const new({required this.status, required this.ink});

  final _OfferStatus status;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final type = Theme.of(context).textTheme;
    final title = switch (status) {
      _OfferStatus.active => labels.merchantManageActiveTitle,
      _OfferStatus.paused => labels.merchantManagePausedTitle,
      _OfferStatus.published => labels.publishedTitle,
    };
    final detail = switch (status) {
      _OfferStatus.active => labels.merchantManageActiveDescription,
      _OfferStatus.paused => labels.merchantManagePausedDescription,
      _OfferStatus.published => labels.publishedNote,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: type.titleSmall?.copyWith(color: ink)),
        Text(detail, style: type.bodySmall?.copyWith(color: ink)),
      ],
    );
  }
}

class _OfferSummary extends StatelessWidget {
  const new({required this.example, required this.paused});
  static const _imageSize = 78.0;

  final MockListing example;
  final bool paused;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: PanganKitaSpacing.sm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PreviewThumbnail(merchantPhoto(example.food), size: _imageSize),
        const SizedBox(width: 15),
        Expanded(
          child: _OfferSummaryText(example: example, paused: paused),
        ),
      ],
    ),
  );
}

class _OfferSummaryText extends StatelessWidget {
  const new({required this.example, required this.paused});

  final MockListing example;
  final bool paused;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: PanganKitaSpacing.xs,
      children: [
        Text(example.food.title, style: type.titleMedium),
        Text(merchantSubtitle(context)),
        _OfferPrices(example: example),
        DecoratedBox(
          decoration: BoxDecoration(
            color: paused
                ? PanganKitaColors.urgencySurface
                : PanganKitaColors.positiveSurface,
            borderRadius: const BorderRadius.all(
              Radius.circular(PanganKitaRadii.control),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
              paused
                  ? labels.merchantManagePaused
                  : labels.merchantManageActive,
              style: type.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: paused
                    ? PanganKitaColors.attentionText
                    : PanganKitaColors.brandPrimaryStrong,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OfferPrices extends StatelessWidget {
  const new({required this.example});

  final MockListing example;

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return Wrap(
      spacing: PanganKitaSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          formatRupiah(example.food.priceRupiah),
          style: type.titleMedium?.copyWith(
            color: PanganKitaColors.brandPrimaryStrong,
          ),
        ),
        Text(
          formatRupiah(example.food.originalRupiah),
          style: type.bodySmall?.copyWith(
            color: PanganKitaColors.textSecondaryCool,
            decoration: TextDecoration.lineThrough,
          ),
        ),
        DecoratedBox(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(PanganKitaRadii.control),
            ),
            color: PanganKitaColors.positiveSurface,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: PanganKitaSpacing.xs,
            ),
            child: Text(
              context._offerLabels.merchantOfferSavings(
                example.food.savingPercent,
              ),
              style: type.labelMedium?.copyWith(
                color: PanganKitaColors.brandPrimaryStrong,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ManagementActions extends StatelessWidget {
  const new({
    required this.paused,
    required this.onToggle,
    required this.onEdit,
  });
  final bool paused;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return PairedActions(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton(
            onPressed: onToggle,
            child: Text(
              paused ? labels.merchantManageResume : labels.merchantManagePause,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: PanganKitaSpacing.sm),
          OutlinedButton(
            onPressed: onEdit,
            child: Text(labels.merchantManageEdit, textAlign: TextAlign.center),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(labels.merchantManageBack, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
