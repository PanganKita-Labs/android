part of 'merchant_offer_copy_draft_page.dart';

const _copyHelpStyle = TextStyle(fontSize: 12, color: _muted);

class _MerchantOfferCopyDraftFields extends StatelessWidget {
  const new({
    required this.example,
    required this.batch,
    required this.actions,
  });

  final MerchantCopyExample example;
  final _CopyBatchFields batch;
  final _CopyActions actions;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(_gutter),
    children: [
      Text(_copy(context).sellerCopyLock, style: _copyHelpStyle),
      const SizedBox(height: _gutter),
      _CopyDisplayAttributes(example),
      const SizedBox(height: _gap),
      batch,
      const SizedBox(height: PanganKitaSpacing.xs),
      actions,
    ],
  );
}

class _CopyDisplayAttributes extends StatelessWidget {
  const new(this.example);
  final MerchantCopyExample example;
  static const _photoSize = 76.0;
  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final bread = example == MerchantCopyExample.bread;
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(_gutter),
        child: Row(
          children: [
            PreviewThumbnail(
              bread ? PreviewPhoto.chocolate : PreviewPhoto.croissant,
              size: _photoSize,
            ),
            const SizedBox(width: _gutter),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bread
                        ? copy.merchantSurplusChocolateBread
                        : copy.merchantCopySampleName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: _gap),
                  _CopyPrices(example),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CopyPrices extends StatelessWidget {
  const new(this.example);
  final MerchantCopyExample example;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final price = formatRupiah(example.surplusRupiah);
    final original = formatRupiah(example.normalRupiah);
    return Wrap(
      spacing: _gap,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          price,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(color: _green),
          semanticsLabel: '${copy.merchantFinalPrice} $price',
        ),
        Text(
          original,
          style: const TextStyle(
            decoration: TextDecoration.lineThrough,
            color: _muted,
          ),
          semanticsLabel: '${copy.sellerOriginal} $original',
        ),
        const Chip(
          label: I18nText('Hemat 50%'),
          backgroundColor: PanganKitaColors.positiveSurface,
          side: BorderSide.none,
        ),
      ],
    );
  }
}

class _CopyBatchFields extends StatelessWidget {
  const new({
    required this.quantity,
    required this.draft,
    required this.onDay,
    required this.onClock,
    required this.onQuantity,
  });

  final TextEditingController quantity;
  final MerchantOfferCopyDraft draft;
  final Future<void> Function(MerchantCopyDay) onDay;
  final Future<void> Function(MerchantCopyClock) onClock;
  final ValueChanged<String> onQuantity;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CopyHeading(copy.sellerNewQuantity),
        const SizedBox(height: PanganKitaSpacing.xs),
        TextFormField(
          controller: quantity,
          keyboardType: TextInputType.number,
          onChanged: onQuantity,
          decoration: InputDecoration(
            labelText: copy.merchantCopyQuantity,
            floatingLabelBehavior: MediaQuery.textScalerOf(context).scale(1) > 1
                ? FloatingLabelBehavior.always
                : FloatingLabelBehavior.auto,
            contentPadding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyDatedField(
          day: MerchantCopyDay.prepared,
          clock: MerchantCopyClock.prepared,
          draft: draft,
          onDay: onDay,
          onClock: onClock,
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyDatedField(
          day: MerchantCopyDay.limit,
          clock: MerchantCopyClock.limit,
          draft: draft,
          onDay: onDay,
          onClock: onClock,
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyPickupFields(draft: draft, onClock: onClock),
        const SizedBox(height: PanganKitaSpacing.xs),
        Text(copy.sellerCopyTime, style: _copyHelpStyle),
      ],
    );
  }
}

class _CopyDatedField extends StatelessWidget {
  const new({
    required this.day,
    required this.clock,
    required this.draft,
    required this.onDay,
    required this.onClock,
  });

  final MerchantCopyDay day;
  final MerchantCopyClock clock;
  final MerchantOfferCopyDraft draft;
  final Future<void> Function(MerchantCopyDay) onDay;
  final Future<void> Function(MerchantCopyClock) onClock;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final selected = draft.days[day];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CopyHeading(
          day == MerchantCopyDay.prepared ? copy.sellerMade : copy.sellerLimit,
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyPair(
          first: _CopySelectControl(
            tooltip: day.label(copy),
            text: selected == null
                ? copy.sellerDate
                : MaterialLocalizations.of(context).formatCompactDate(selected),
            icon: Icons.calendar_today_outlined,
            onPressed: () => onDay(day).ignore(),
          ),
          second: _CopyClockField(
            field: clock,
            selected: draft.clocks[clock],
            onPick: onClock,
          ),
        ),
      ],
    );
  }
}

class _CopyPickupFields extends StatelessWidget {
  const new({required this.draft, required this.onClock});

  final MerchantOfferCopyDraft draft;
  final Future<void> Function(MerchantCopyClock) onClock;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    const start = MerchantCopyClock.pickupStart;
    const end = MerchantCopyClock.pickupEnd;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CopyHeading(copy.merchantCopyPickup),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyPair(
          first: _CopyClockField(
            field: start,
            selected: draft.clocks[start],
            onPick: onClock,
          ),
          second: _CopyClockField(
            field: end,
            selected: draft.clocks[end],
            onPick: onClock,
          ),
        ),
      ],
    );
  }
}

class _CopyClockField extends StatelessWidget {
  const new({
    required this.field,
    required this.selected,
    required this.onPick,
  });

  final MerchantCopyClock field;
  final TimeOfDay? selected;
  final Future<void> Function(MerchantCopyClock) onPick;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final time = selected;
    final pickup = switch (field) {
      MerchantCopyClock.pickupStart => copy.merchantCopyStart,
      MerchantCopyClock.pickupEnd => copy.merchantCopyEnd,
      _ => null,
    };
    final text = time == null
        ? copy.sellerHour
        : MaterialLocalizations.of(context)
              .formatTimeOfDay(time, alwaysUse24HourFormat: true);

    return _CopySelectControl(
      tooltip: field.label(copy),
      text: switch (pickup) {
        null => text,
        final label when time == null => label,
        _ => '$pickup · $text',
      },
      icon: Icons.schedule,
      onPressed: () => onPick(field).ignore(),
    );
  }
}

class _CopyPair extends StatelessWidget {
  const new({required this.first, required this.second});

  static const _pairWidth = 350.0;
  static const _pairScale = 1.25;

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < _pairWidth ||
          MediaQuery.textScalerOf(context).scale(1) > _pairScale) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _gap,
          children: [first, second],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _gap,
        children: [
          Expanded(child: first),
          Expanded(child: second),
        ],
      );
    },
  );
}

class _CopySelectControl extends StatelessWidget {
  const new({
    required this.tooltip,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  static const _minimumHeight = 48.0;

  final String tooltip;
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: _ink,
        backgroundColor: Colors.white,
        side: const BorderSide(color: PanganKitaColors.borderNeutral),
        minimumSize: const Size(0, _minimumHeight),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(
          horizontal: _gap,
          vertical: PanganKitaSpacing.xs,
        ),
      ),
      icon: Icon(icon),
      label: Text(text),
    ),
  );
}
