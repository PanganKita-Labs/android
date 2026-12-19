part of 'merchant_pickup_verification_page.dart';

const _usedCardRadius = BorderRadius.all(
  Radius.circular(PanganKitaRadii.control),
);
const _clearButtonHeight = 36.0;
const _warningStroke = Color(0xFFF2B9B9);
const _warningInk = Color(0xFF8E2429);
const _neutralStroke = BorderSide(color: PanganKitaColors.borderNeutral);
const _codeOutline = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(PanganKitaSpacing.sm)),
  borderSide: BorderSide(color: PanganKitaColors.danger, width: 2),
);

class _MerchantPickupUsed extends StatelessWidget {
  const new({
    required this.controller,
    required this.onChangeCode,
    required this.onScan,
    required this.onDetails,
  });

  final TextEditingController controller;
  final VoidCallback onChangeCode;
  final VoidCallback onScan;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: _pageGutter),
      _UsedCodeCard(
        controller: controller,
        onChangeCode: onChangeCode,
        onScan: onScan,
      ),
      const SizedBox(height: _pageGutter),
      _UsedWarning(onDetails: onDetails),
      const SizedBox(height: _itemSpacing),
      I18nText(
        _demoNotice,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: PanganKitaColors.textSecondaryCool),
      ),
    ],
  );
}

class _UsedCodeCard extends StatelessWidget {
  const new({
    required this.controller,
    required this.onChangeCode,
    required this.onScan,
  });

  final TextEditingController controller;
  final VoidCallback onChangeCode;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final copy = context.pickupStrings;
    final text = Theme.of(context).textTheme;
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(
        side: _neutralStroke,
        borderRadius: _usedCardRadius,
      ),
      child: Padding(
        padding: const EdgeInsets.all(_pageGutter)
            .copyWith(bottom: _itemSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _itemSpacing,
          children: [
            Text(copy.uiPickupCode, style: text.labelLarge),
            Semantics(
              label: copy.uiPickupCode,
              child: TextField(
                controller: controller,
                readOnly: true,
                enableInteractiveSelection: false,
                style: text.headlineSmall,
                decoration: const InputDecoration(
                  enabledBorder: _codeOutline,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(PanganKitaSpacing.sm),
                    ),
                    borderSide: BorderSide(color: _warningInk, width: 2),
                  ),
                ),
              ),
            ),
            _UsedCodeActions(onChangeCode: onChangeCode, onScan: onScan),
          ],
        ),
      ),
    );
  }
}

class _UsedCodeActions extends StatelessWidget {
  const new({required this.onChangeCode, required this.onScan});

  final VoidCallback onChangeCode;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final copy = context.pickupStrings;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: _itemSpacing,
      children: [
        OutlinedButton(
          onPressed: onChangeCode,
          style: OutlinedButton.styleFrom(
            foregroundColor: PanganKitaColors.textSecondaryCool,
            shape: const StadiumBorder(),
            minimumSize: const Size(0, _clearButtonHeight),
            side: const BorderSide(color: PanganKitaColors.textSecondaryCool),
            tapTargetSize: MaterialTapTargetSize.padded,
          ),
          child: Text(copy.merchantUsedClear),
        ),
        TextButton.icon(
          onPressed: onScan,
          icon: const Icon(Icons.qr_code_scanner),
          label: Text(copy.merchantUsedScan),
        ),
      ],
    );
  }
}

class _UsedWarning extends StatelessWidget {
  const new({required this.onDetails});

  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final copy = context.pickupStrings;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(_pageGutter),
      decoration: BoxDecoration(
        color: const Color(0xFFFDEAE8),
        border: Border.all(color: _warningStroke),
        borderRadius: _usedCardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _matchedGap,
        children: [
          Row(
            spacing: _itemSpacing,
            children: [
              const Icon(Icons.error, color: PanganKitaColors.danger),
              Expanded(
                child: Semantics(
                  header: true,
                  liveRegion: true,
                  child: Text(
                    copy.merchantUsedTitle,
                    style: text.titleMedium?.copyWith(color: _warningInk),
                  ),
                ),
              ),
            ],
          ),
          Text(copy.merchantUsedBody, style: text.bodyMedium),
          const Divider(color: _warningStroke),
          _UsedOrderTile(onDetails: onDetails),
        ],
      ),
    );
  }
}

class _UsedOrderTile extends StatelessWidget {
  const new({required this.onDetails});

  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final copy = context.pickupStrings;
    final text = Theme.of(context).textTheme;
    return Material(
      color: Colors.white,
      shape: const RoundedRectangleBorder(
        side: _neutralStroke,
        borderRadius: _usedCardRadius,
      ),
      child: Tooltip(
        message: copy.uiMerchantVerificationViewOrderDetails,
        child: InkWell(
          borderRadius: _usedCardRadius,
          onTap: onDetails,
          child: Padding(
            padding: const EdgeInsets.all(_matchedGap),
            child: Row(
              spacing: _matchedGap,
              children: [
                const ExcludeSemantics(
                  child: PreviewThumbnail(
                    PreviewPhoto.croissant,
                    size: _imageSize,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: PanganKitaSpacing.xs,
                    children: [
                      Text(
                        copy.uiMerchantVerificationItem,
                        style: text.titleSmall,
                      ),
                      Text(copy.merchantUsedStatus, style: text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
