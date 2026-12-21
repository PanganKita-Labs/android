part of 'merchant_offer_management_page.dart';

/// Tracks stock edits against the original total. Later reservations and
/// pickups must still count against that total if the merchant resets stock.
class _MerchantPublishedOffer extends StatefulWidget {
  const new({required this.example, required this.session});
  final MerchantPreviewSession? session;

  final MockListing example;

  @override
  State<_MerchantPublishedOffer> createState() =>
      _MerchantPublishedOfferState();
}

class _MerchantPublishedOfferState extends State<_MerchantPublishedOffer> {
  late final int _initial =
      widget.example.available +
      widget.example.reserved +
      widget.example.collected;
  late int _localAvailable = widget.example.available;
  bool _noticeVisible = true;

  void _update(MockListing item, int value) {
    final session = DemoSession.read(context);
    if (session == null) {
      setState(() => _localAvailable = value);
    } else if (identical(session.listingFor(item.food.id), item)) {
      final _ = session.setStock(item.food.id, value);
    }
  }

  void _showPreview({required bool sharing}) {
    final id = widget.example.food.id;
    final route = sharing ? AppRoutes.share(id) : AppRoutes.product(id);
    Navigator.pushNamed<void>(
      context,
      route,
      arguments: widget.example.food,
    ).ignore();
  }

  @override
  Widget build(BuildContext context) {
    final item =
        DemoSession.maybeOf(context)?.listingFor(widget.example.food.id) ??
        widget.example.withStock(available: _localAvailable);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _PublishedHeader(
              onReset: () {
                final balance = _initial - item.reserved - item.collected;
                _update(item, balance < 0 ? 0 : balance);
                setState(() => _noticeVisible = true);
              },
            ),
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
                  _OfferSummary(example: item, paused: item.paused),
                  const SizedBox(height: PanganKitaSpacing.sm),
                  _PublishedStock(
                    available: item.available,
                    listing: item,
                    onChanged: (value) => _update(item, value),
                  ),
                  const SizedBox(height: PanganKitaSpacing.md),
                  _MerchantOfferManagementDetails(item),
                  const SizedBox(height: PanganKitaSpacing.lg),
                  _PublishedActions(
                    onEdit: () => _editOffer(context, widget.session, item),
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
                Text(merchantSubtitle(context), style: type.bodyMedium),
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
  const new({
    required this.listing,
    required this.available,
    required this.onChanged,
  });
  final MockListing listing;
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
            _OfferCounters(
              available: available,
              reserved: listing.reserved,
              collected: listing.collected,
            ),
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
  const new({
    required this.onEdit,
    required this.onShare,
    required this.onPreview,
  });
  final VoidCallback onEdit;
  final VoidCallback onShare;
  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return PairedActions(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PanganKitaSpacing.sm,
        children: [
          FilledButton.icon(
            onPressed: onShare,
            icon: const Icon(Icons.share_outlined),
            label: Text(labels.publishedShare, textAlign: TextAlign.center),
          ),
          OutlinedButton(
            onPressed: onEdit,
            child: Text(labels.merchantManageEdit, textAlign: TextAlign.center),
          ),
          TextButton.icon(
            onPressed: onPreview,
            icon: const Icon(Icons.arrow_forward, size: 18),
            iconAlignment: IconAlignment.end,
            label: Text(labels.publishedBuyer, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
