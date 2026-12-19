part of 'merchant_offer_management_page.dart';

/// A newly published example is separate from the managed offer's counters.
/// Adjustments exist only while this preview route remains open.
class _MerchantPublishedOffer extends StatefulWidget {
  const new({required this.example});

  final MerchantOfferExample example;

  @override
  State<_MerchantPublishedOffer> createState() =>
      _MerchantPublishedOfferState();
}

class _MerchantPublishedOfferState extends State<_MerchantPublishedOffer> {
  late int _available = widget.example.available;
  bool _noticeVisible = true;

  void _reset() => setState(() {
    _available = widget.example.available;
    _noticeVisible = true;
  });

  void _showPreview({required bool sharing}) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _CustomerPreview(
        sharing: sharing,
        available: _available,
        example: widget.example,
      ),
    ).ignore();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          _PublishedHeader(onReset: _reset),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(PanganKitaSpacing.md),
              children: [
                if (_noticeVisible)
                  _OfferNotice(
                    status: _OfferStatus.published,
                    onDismiss: () => setState(() => _noticeVisible = false),
                  ),
                const SizedBox(height: PanganKitaSpacing.sm),
                _OfferSummary(example: widget.example, paused: false),
                const SizedBox(height: PanganKitaSpacing.sm),
                _PublishedStock(
                  available: _available,
                  onChanged: (value) => setState(() => _available = value),
                ),
                const SizedBox(height: PanganKitaSpacing.md),
                const _MerchantOfferManagementDetails(),
                const SizedBox(height: PanganKitaSpacing.lg),
                _PublishedActions(
                  onShare: () => _showPreview(sharing: true),
                  onPreview: () => _showPreview(sharing: false),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _PublishedHeader extends StatelessWidget {
  const new({required this.onReset});
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final type = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: PanganKitaSpacing.sm),
      child: Row(
        children: [
          const BackButton(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    labels.merchantManageTitle,
                    style: type.titleLarge,
                  ),
                ),
                Text(labels.merchantManageMerchant, style: type.bodyMedium),
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (_) => onReset(),
            itemBuilder: (_) => [
              PopupMenuItem(value: 'reset', child: Text(labels.publishedReset)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PublishedStock extends StatelessWidget {
  const new({required this.available, required this.onChanged});
  final int available;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return Card(
      margin: EdgeInsets.zero,
      shape: _panelShape,
      color: Colors.white,
      child: Padding(
        padding: _panelPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _OfferCounters(available: available, reserved: 0, collected: 0),
            const Divider(color: PanganKitaColors.borderNeutral),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(labels.publishedStock),
                _StockStepper(available: available, onChanged: onChanged),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StockStepper extends StatelessWidget {
  const new({required this.available, required this.onChanged});
  static const _controlGap = 12.0;
  final int available;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final style = IconButton.styleFrom(
      side: const BorderSide(color: PanganKitaColors.borderNeutral),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      foregroundColor: PanganKitaColors.brandPrimaryStrong,
      iconSize: 21,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: _controlGap,
      children: [
        IconButton.outlined(
          style: style,
          tooltip: labels.publishedLess,
          onPressed: available > 1 ? () => onChanged(available - 1) : null,
          icon: const Icon(Icons.remove),
        ),
        Semantics(
          liveRegion: true,
          label: labels.publishedAvailable(available),
          excludeSemantics: true,
          child: Text(
            '$available',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        IconButton.outlined(
          style: style,
          tooltip: labels.publishedMore,
          onPressed: () => onChanged(available + 1),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class _PublishedActions extends StatelessWidget {
  const new({required this.onShare, required this.onPreview});
  final VoidCallback onShare;
  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.sm,
      children: [
        FilledButton.icon(
          onPressed: onShare,
          icon: const Icon(Icons.share_outlined),
          label: Text(labels.publishedShare, textAlign: TextAlign.center),
        ),
        OutlinedButton(
          onPressed: () =>
              DemoNotice.show(context, labels.merchantManageEditHint),
          child: Text(labels.merchantManageEdit, textAlign: TextAlign.center),
        ),
        TextButton.icon(
          onPressed: onPreview,
          icon: const Icon(Icons.arrow_forward, size: 18),
          iconAlignment: IconAlignment.end,
          label: Text(labels.publishedBuyer, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _CustomerPreview extends StatelessWidget {
  const new({
    required this.sharing,
    required this.available,
    required this.example,
  });

  final bool sharing;
  final int available;
  final MerchantOfferExample example;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PanganKitaSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: PanganKitaSpacing.sm,
          children: [
            Text(
              sharing ? labels.publishedShareNote : labels.publishedBuyer,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(labels.merchantManageMerchant),
            _OfferSummary(example: example, paused: false),
            Text(labels.publishedAvailable(available)),
            Text(labels.merchantManagePickup),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(MaterialLocalizations.of(context).closeButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
