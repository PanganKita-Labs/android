part of 'merchant_orders_page.dart';

class _MerchantPickupQueueEmpty extends StatelessWidget {
  const new({required this.onCompleted, required this.onOffers});

  final VoidCallback onCompleted;
  final VoidCallback onOffers;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final typography = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: PanganKitaSpacing.lg),
        const _CheckedBag(),
        const SizedBox(height: PanganKitaSpacing.md),
        Semantics(
          header: true,
          child: Text(
            copy.merchantOrdersHandledTitle,
            textAlign: TextAlign.center,
            style: typography.headlineMedium?.copyWith(
              color: _ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: PanganKitaSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: PanganKitaSpacing.md),
          child: Text(
            copy.merchantOrdersReadyEmpty,
            textAlign: TextAlign.center,
            style: typography.bodyLarge?.copyWith(color: _ink),
          ),
        ),
        const SizedBox(height: PanganKitaSpacing.lg),
        const _PickupSummary(),
        const SizedBox(height: PanganKitaSpacing.lg),
        OutlinedButton(
          onPressed: onCompleted,
          style: OutlinedButton.styleFrom(textStyle: typography.titleMedium),
          child: Text(
            copy.merchantOrdersViewCompleted,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        TextButton(
          onPressed: onOffers,
          style: TextButton.styleFrom(textStyle: typography.titleMedium),
          child: Text(copy.merchantManageTitle, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _CheckedBag extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const ExcludeSemantics(
    child: Stack(
      alignment: Alignment.center,
      children: [
        Icon(Icons.shopping_bag_outlined, size: 84, color: _green),
        Padding(
          padding: EdgeInsets.only(top: PanganKitaSpacing.md),
          child: Icon(Icons.check_rounded, size: 28, color: _green),
        ),
      ],
    ),
  );
}

class _PickupSummary extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: PanganKitaColors.positiveSurface,
      borderRadius: BorderRadius.all(Radius.circular(PanganKitaRadii.control)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(PanganKitaSpacing.md),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: _green),
          const SizedBox(width: PanganKitaSpacing.sm),
          Expanded(
            child: Text(
              _labels(context).merchantOrdersPickupTotal(_completedCount),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: PanganKitaColors.brandPrimaryStrong,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
