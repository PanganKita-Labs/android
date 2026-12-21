part of 'merchant_offer_management_page.dart';

class _MerchantOfferManagementDetails extends StatelessWidget {
  const new(this.listing);
  final MockListing listing;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return Column(
      spacing: PanganKitaSpacing.sm,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            labels.merchantManageDetails,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        _DetailRow(
          icon: Icons.schedule,
          label: '${labels.merchantFinalPickup} · ${listing.pickup}',
        ),
        _DetailRow(
          icon: Icons.event_outlined,
          label: '${labels.sellerLimit} · ${listing.limit}',
        ),
        _DetailRow(icon: Icons.ac_unit, label: listing.storage),
        _DetailRow(icon: Icons.restaurant_outlined, label: listing.handling),
      ],
    );
  }
}

class _OfferCounts extends StatelessWidget {
  const new({required this.example});

  final MockListing example;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return Card(
      margin: const EdgeInsets.only(bottom: PanganKitaSpacing.md),
      shape: _panelShape,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(PanganKitaSpacing.sm),
        child: Column(
          children: [
            _OfferCounters(
              available: example.available,
              reserved: example.reserved,
              collected: example.collected,
            ),
            const Divider(color: PanganKitaColors.borderNeutral),
            TextButton.icon(
              onPressed: () => Navigator.pushNamed<void>(
                context,
                AppRoutes.merchantOrdersPreview,
                arguments: example.food.id,
              ).ignore(),
              icon: const Icon(Icons.arrow_forward),
              iconAlignment: IconAlignment.end,
              label: Text(
                labels.merchantManageOrders(example.reserved),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfferCounters extends StatelessWidget {
  const new({
    required this.available,
    required this.reserved,
    required this.collected,
  });

  final int available;
  final int reserved;
  final int collected;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _OfferCount(
          icon: const MerchantSurplusIcon(selected: false),
          label: labels.merchantManageAvailable,
          count: available,
        ),
        _OfferCount(
          icon: const Icon(Icons.shopping_bag_outlined),
          label: labels.merchantManageReserved,
          count: reserved,
        ),
        _OfferCount(
          icon: const Icon(Icons.verified_outlined),
          label: labels.merchantManageCollected,
          count: collected,
        ),
      ],
    );
  }
}

class _OfferCount extends StatelessWidget {
  const new({required this.icon, required this.label, required this.count});

  final Widget icon;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      spacing: PanganKitaSpacing.xs,
      children: [
        ExcludeSemantics(child: icon),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        Text(
          count.toString(),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: PanganKitaColors.brandPrimaryStrong,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _DetailRow extends StatelessWidget {
  const new({required this.icon, required this.label});

  final IconData icon;
  final String label;

  static const _iconSize = 18.0;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, size: _iconSize),
      const SizedBox(width: PanganKitaSpacing.sm),
      Expanded(
        child: Text(label, style: Theme.of(context).textTheme.bodySmall),
      ),
    ],
  );
}

class _PauseConfirmation extends StatelessWidget {
  const new(this.offer);
  final MockListing offer;

  static const _confirmAccent = Color(0xFFB53D0E);
  static const _minimumActionHeight = 48.0;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PanganKitaSpacing.md),
        child: PairedActions(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: PanganKitaSpacing.sm,
            children: [
              Semantics(
                header: true,
                child: Text(
                  labels.merchantManagePauseQuestion,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Text(labels.merchantManagePauseExplanation),
              _PauseContextPanel(offer),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(true),
                style: FilledButton.styleFrom(
                  backgroundColor: _confirmAccent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(_minimumActionHeight),
                ),
                icon: const Icon(Icons.pause_circle_outline),
                label: Text(
                  labels.merchantManagePause,
                  textAlign: TextAlign.center,
                ),
              ),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(_minimumActionHeight),
                ),
                child: Text(
                  labels.merchantManageCancel,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PauseContextPanel extends StatelessWidget {
  const new(this.offer);
  final MockListing offer;

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    return Container(
      padding: _panelPadding,
      decoration: BoxDecoration(
        color: PanganKitaColors.urgencySurface,
        border: Border.all(color: PanganKitaColors.borderNeutral),
        borderRadius: const BorderRadius.all(
          Radius.circular(PanganKitaRadii.control),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _DetailRow(
            icon: Icons.warning_amber_outlined,
            label: labels.merchantManagePauseOrders(offer.reserved),
          ),
          const Divider(color: PanganKitaColors.borderNeutral),
          _DetailRow(
            icon: Icons.schedule_outlined,
            label: labels.merchantManagePauseSchedule(
              Localizations.localeOf(context).languageCode == 'id'
                  ? offer.food.pickupTime
                  : offer.food.pickupTime.replaceAll('.', ':'),
            ),
          ),
        ],
      ),
    );
  }
}
