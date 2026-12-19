part of 'merchant_offer_copy_draft_page.dart';

const _copyHelpStyle = TextStyle(fontSize: 12, color: _muted);

class _MerchantOfferCopyDraftFields extends StatelessWidget {
  const new({
    required this.example,
    required this.introduction,
    required this.batch,
    required this.actions,
  });

  final MerchantCopyExample example;
  final _CopyIntroduction introduction;
  final _CopyBatchFields batch;
  final _CopyActions actions;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(_gutter),
    children: [
      introduction,
      const SizedBox(height: PanganKitaSpacing.xs),
      _CopyDisplayAttributes(example),
      const SizedBox(height: _gap),
      batch,
      const SizedBox(height: PanganKitaSpacing.xs),
      actions,
    ],
  );
}

class _CopyIntroduction extends StatelessWidget {
  const new({required this.onDismiss, required this.copiedFromExample});

  final VoidCallback? onDismiss;
  final bool copiedFromExample;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final dismiss = onDismiss;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(copy.uiDemoStoreMedan, style: const TextStyle(color: _muted)),
        const SizedBox(height: PanganKitaSpacing.xs),
        Text(copy.merchantCopyNotice, style: _copyHelpStyle),
        if (dismiss != null && copiedFromExample) ...[
          const SizedBox(height: PanganKitaSpacing.xs),
          DecoratedBox(
            decoration: const BoxDecoration(
              color: PanganKitaColors.positiveSurface,
              borderRadius: BorderRadius.all(
                Radius.circular(PanganKitaSpacing.sm),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: _gap),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: _green),
                  const SizedBox(width: _gap),
                  Expanded(
                    child: Text(
                      copy.merchantCopyBanner,
                      style: const TextStyle(
                        color: _green,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: dismiss,
                    tooltip: MaterialLocalizations.of(context)
                        .closeButtonTooltip,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _CopyDisplayAttributes extends StatelessWidget {
  const new(this.example);
  final MerchantCopyExample example;

  static const _photoSize = 66.0;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            PreviewThumbnail(
              example == MerchantCopyExample.bread
                  ? PreviewPhoto.chocolate
                  : PreviewPhoto.croissant,
              size: _photoSize,
            ),
            const SizedBox(width: _gap),
            Expanded(
              child: _CopyReadOnly(
                heading: copy.merchantCopyProductName,
                value: example == MerchantCopyExample.bread
                    ? copy.merchantSurplusChocolateBread
                    : copy.merchantCopySampleName,
              ),
            ),
          ],
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyPair(
          first: _CopyReadOnly(
            heading: copy.merchantCopyNormalPrice,
            value: formatRupiah(example.normalRupiah),
          ),
          second: _CopyReadOnly(
            heading: copy.merchantCopyDiscountPrice,
            value: formatRupiah(example.surplusRupiah),
            detail: copy.merchantCopyDiscount,
          ),
        ),
      ],
    );
  }
}

class _CopyReadOnly extends StatelessWidget {
  const new({required this.heading, required this.value, this.detail});

  final String heading;
  final String value;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final badge = detail;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(heading),
        const SizedBox(height: PanganKitaSpacing.xs),
        InputDecorator(
          decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.all(_gap),
            filled: true,
            fillColor: PanganKitaColors.surfaceWarm,
          ),
          child: Wrap(
            spacing: PanganKitaSpacing.xs,
            runSpacing: _gap,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(value),
              if (badge != null)
                DecoratedBox(
                  decoration: const ShapeDecoration(
                    color: PanganKitaColors.positiveSurface,
                    shape: StadiumBorder(),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: PanganKitaSpacing.xs,
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(fontSize: 12, color: _green),
                    ),
                  ),
                ),
            ],
          ),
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
        _CopyHeading(copy.merchantCopyBatch),
        const SizedBox(height: PanganKitaSpacing.xs),
        TextFormField(
          controller: quantity,
          keyboardType: TextInputType.number,
          onChanged: onQuantity,
          decoration: InputDecoration(
            labelText: copy.merchantCopyQuantity,
            prefixIcon: const Icon(Icons.inventory_2_outlined),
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
        Text(copy.merchantCopyFresh, style: _copyHelpStyle),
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
          day == MerchantCopyDay.prepared
              ? copy.merchantCopyPrepared
              : copy.merchantCopyLimit,
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _CopyPair(
          first: _CopySelectControl(
            tooltip: day.label(copy),
            text: selected == null
                ? copy.merchantCopyChooseDate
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
        ? copy.merchantCopyChooseTime
        : MaterialLocalizations.of(context)
              .formatTimeOfDay(time, alwaysUse24HourFormat: true);

    return _CopySelectControl(
      tooltip: field.label(copy),
      text: pickup == null ? text : '$pickup · $text',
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
