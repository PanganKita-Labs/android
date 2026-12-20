part of 'merchant_offer_timing_page.dart';

class _MerchantOfferTimingFields extends StatelessWidget {
  const new({
    required this.current,
    required this.onPick,
    required this.onApplyPickupEnd,
    required this.errorKey,
    required this.onStorage,
    required this.onNote,
    required this.storeNote,
    required this.customerNote,
  });

  final MerchantOfferTimingDraft current;
  final Future<void> Function(_TimingField) onPick;
  final VoidCallback onApplyPickupEnd;
  final GlobalKey? errorKey;
  final ValueChanged<MerchantOfferStorageExample?> onStorage;
  final ValueChanged<String> onNote;
  final TextEditingController storeNote;
  final TextEditingController customerNote;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return ListView(
      padding: const EdgeInsets.all(_gutter),
      children: [
        _StageMeter(copy.merchantTimingStep),
        const SizedBox(height: _gap),
        _Note(copy.merchantTimingNotice),
        const SizedBox(height: _gutter),
        _CalendarFields(
          current: current,
          onPick: onPick,
          onApplyPickupEnd: onApplyPickupEnd,
          errorKey: errorKey,
        ),
        const SizedBox(height: _gutter),
        _StorageFields(
          choice: current.storage,
          onStorage: onStorage,
          storeNote: storeNote,
          customerNote: customerNote,
          onNote: onNote,
        ),
      ],
    );
  }
}

class _CalendarFields extends StatelessWidget {
  const new({
    required this.current,
    required this.onPick,
    required this.onApplyPickupEnd,
    required this.errorKey,
  });

  final MerchantOfferTimingDraft current;
  final Future<void> Function(_TimingField) onPick;
  final VoidCallback onApplyPickupEnd;
  final GlobalKey? errorKey;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DatedMoment(
          label: copy.sellerMade,
          date: current.preparedDay,
          time: current.preparedTime,
          dateField: _TimingField.preparedDay,
          timeField: _TimingField.preparedTime,
          onPick: onPick,
        ),
        const SizedBox(height: _gutter),
        _DatedMoment(
          label: copy.sellerLimit,
          date: current.limitDay,
          time: current.limitTime,
          dateField: _TimingField.limitDay,
          timeField: _TimingField.limitTime,
          onPick: onPick,
        ),
        if (errorKey != null &&
            current.issue == MerchantOfferTimingIssue.limitOrder)
          _WindowError(copy.merchantTimingLimitError, key: errorKey),
        const SizedBox(height: _gutter),
        _PickupFields(
          key:
              current.pickupEndNotBeforeLimit &&
                  current.issue == MerchantOfferTimingIssue.pickupBounds
              ? errorKey
              : null,
          current: current,
          onPick: onPick,
          onApplyPickupEnd: onApplyPickupEnd,
        ),
        if (errorKey != null &&
            current.issue == MerchantOfferTimingIssue.pickupOrder)
          _WindowError(copy.merchantTimingPickupError, key: errorKey),
        if (errorKey != null &&
            current.issue == MerchantOfferTimingIssue.pickupBounds &&
            !current.pickupEndNotBeforeLimit)
          _WindowError(copy.merchantTimingBoundsError, key: errorKey),
      ],
    );
  }
}

class _DatedMoment extends StatelessWidget {
  const new({
    required this.label,
    required this.date,
    required this.time,
    required this.dateField,
    required this.timeField,
    required this.onPick,
  });

  final String label;
  final DateTime? date;
  final TimeOfDay? time;
  final _TimingField dateField;
  final _TimingField timeField;
  final Future<void> Function(_TimingField) onPick;

  @override
  Widget build(BuildContext context) {
    final day = date;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TimingHeading(label),
        const SizedBox(height: _gap),
        _TimingPair(
          first: _Picker(
            field: dateField,
            icon: Icons.calendar_today_outlined,
            value: day == null
                ? null
                : MaterialLocalizations.of(context).formatShortDate(day),
            onPick: onPick,
          ),
          second: _TimeField(field: timeField, time: time, onPick: onPick),
        ),
      ],
    );
  }
}

class _PickupFields extends StatelessWidget {
  const new({
    required this.current,
    required this.onPick,
    required this.onApplyPickupEnd,
    super.key,
  });

  final MerchantOfferTimingDraft current;
  final Future<void> Function(_TimingField) onPick;
  final VoidCallback onApplyPickupEnd;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TimingHeading(copy.sellerSameDay),
        const SizedBox(height: _gap),
        _TimingPair(
          first: _TimeField(
            field: _TimingField.pickupStart,
            time: current.pickupStart,
            onPick: onPick,
          ),
          second: _TimeField(
            field: _TimingField.pickupEnd,
            time: current.pickupEnd,
            onPick: onPick,
            isInvalid: current.pickupEndNotBeforeLimit,
          ),
        ),
        if (current.pickupEndNotBeforeLimit) ...[
          const SizedBox(height: _gap),
          _PickupEndFeedback(
            suggestion: current.pickupEndSuggestion,
            onApply: onApplyPickupEnd,
          ),
        ],
      ],
    );
  }
}

class _PickupEndFeedback extends StatelessWidget {
  const new({required this.suggestion, required this.onApply});

  final TimeOfDay? suggestion;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final earlier = suggestion;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          liveRegion: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: PanganKitaColors.danger,
              ),
              const SizedBox(width: _gap),
              Expanded(
                child: Text(
                  copy.merchantTimingEndAfterLimit,
                  style: const TextStyle(color: PanganKitaColors.danger),
                ),
              ),
            ],
          ),
        ),
        if (earlier != null)
          FilledButton.tonalIcon(
            onPressed: onApply,
            style: FilledButton.styleFrom(
              foregroundColor: _green,
              backgroundColor: PanganKitaColors.positiveSurface,
              minimumSize: const Size(0, _controlHeight),
              alignment: AlignmentDirectional.centerStart,
            ),
            icon: const Icon(Icons.lightbulb_outline),
            label: Text(
              copy.merchantTimingUseSuggestedEnd(_timeText(context, earlier)),
              textAlign: TextAlign.start,
            ),
          ),
      ],
    );
  }
}

class _StorageFields extends StatelessWidget {
  const new({
    required this.choice,
    required this.onStorage,
    required this.storeNote,
    required this.customerNote,
    required this.onNote,
  });

  final MerchantOfferStorageExample? choice;
  final ValueChanged<MerchantOfferStorageExample?> onStorage;
  final TextEditingController storeNote;
  final TextEditingController customerNote;
  final ValueChanged<String> onNote;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TimingHeading(copy.merchantTimingStorage),
        const SizedBox(height: _gutter),
        DropdownButtonFormField<MerchantOfferStorageExample>(
          initialValue: choice,
          isExpanded: true,
          hint: Text(copy.merchantTimingStorageSelect),
          onChanged: onStorage,
          items: [
            for (final value in MerchantOfferStorageExample.values)
              DropdownMenuItem(
                value: value,
                child: Text(_storageLabel(value, copy)),
              ),
          ],
        ),
        const SizedBox(height: _gutter),
        _TimingNotes(
          storeNote: storeNote,
          customerNote: customerNote,
          onNote: onNote,
        ),
      ],
    );
  }

  String _storageLabel(
    MerchantOfferStorageExample value,
    AppLocalizations copy,
  ) => switch (value) {
    MerchantOfferStorageExample.chilled => copy.merchantTimingChilled,
    MerchantOfferStorageExample.frozen => copy.merchantTimingFrozen,
    MerchantOfferStorageExample.room => copy.merchantTimingRoom,
    MerchantOfferStorageExample.unknown => copy.merchantTimingUnknown,
  };
}

class _TimingNotes extends StatelessWidget {
  const new({
    required this.storeNote,
    required this.customerNote,
    required this.onNote,
  });

  final TextEditingController storeNote;
  final TextEditingController customerNote;
  final ValueChanged<String> onNote;

  static const _helperLines = 3;
  static const _noteMinLines = 2;
  static const _noteMaxLines = 4;

  void _addExample(String example) {
    final lines = customerNote.text.split('\n');
    if (lines.contains(example)) return;
    final text = [
      if (customerNote.text.trim().isNotEmpty) customerNote.text.trimRight(),
      example,
    ].join('\n');
    customerNote.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    onNote(text);
  }

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final noteLabel = MediaQuery.textScalerOf(context).scale(1) > _largerText
        ? FloatingLabelBehavior.always
        : FloatingLabelBehavior.auto;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TimingHeading(copy.sellerNote),
        const SizedBox(height: _gap),
        Semantics(
          label: copy.sellerNote,
          child: TextFormField(
            controller: storeNote,
            minLines: 1,
            maxLines: _noteMaxLines,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: copy.sellerOptional,
              floatingLabelBehavior: noteLabel,
            ),
            onChanged: onNote,
          ),
        ),
        const SizedBox(height: PanganKitaSpacing.lg),
        _TimingHeading(copy.sellerInstructions),
        _Note(copy.merchantTimingExampleInstructions),
        const SizedBox(height: _gap),
        _TimingExamples(onAdd: _addExample),
        const SizedBox(height: PanganKitaSpacing.lg),
        TextFormField(
          controller: customerNote,
          decoration: InputDecoration(
            labelText: copy.sellerOptional,
            floatingLabelBehavior: noteLabel,
            helperText: copy.merchantTimingCustomerNote,
            helperMaxLines: _helperLines,
          ),
          minLines: _noteMinLines,
          maxLines: _noteMaxLines,
          textInputAction: TextInputAction.done,
          onChanged: onNote,
        ),
      ],
    );
  }
}

class _TimingExamples extends StatelessWidget {
  const new({required this.onAdd});

  final ValueChanged<String> onAdd;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    return Wrap(
      spacing: _gap,
      runSpacing: PanganKitaSpacing.xs,
      children: [
        for (final example in [
          copy.merchantTimingExampleRefrigerate,
          copy.merchantTimingExampleConsume,
        ])
          OutlinedButton.icon(
            icon: const Icon(Icons.add, color: _green),
            label: Text(example),
            onPressed: () => onAdd(example),
          ),
      ],
    );
  }
}

class _TimeField extends StatelessWidget {
  const new({
    required this.field,
    required this.time,
    required this.onPick,
    this.isInvalid = false,
  });

  final _TimingField field;
  final TimeOfDay? time;
  final Future<void> Function(_TimingField) onPick;
  final bool isInvalid;

  @override
  Widget build(BuildContext context) {
    final selection = time;

    final picker = _Picker(
      field: field,
      icon: Icons.schedule_outlined,
      value: selection == null ? null : _timeText(context, selection),
      onPick: onPick,
      isInvalid: isInvalid,
    );
    if (selection == null) return picker;
    return switch (field) {
      _TimingField.pickupStart || _TimingField.pickupEnd => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PanganKitaSpacing.xs,
        children: [Text(field.label(_copy(context))), picker],
      ),
      _ => picker,
    };
  }
}

class _Picker extends StatelessWidget {
  const new({
    required this.field,
    required this.icon,
    required this.value,
    required this.onPick,
    this.isInvalid = false,
  });

  final _TimingField field;
  final IconData icon;
  final String? value;
  final Future<void> Function(_TimingField) onPick;
  final bool isInvalid;

  @override
  Widget build(BuildContext context) {
    final labels = _copy(context);
    final label = field.label(labels);
    final prompt = switch (field) {
      _TimingField.preparedDay || _TimingField.limitDay => labels.sellerDate,
      _TimingField.preparedTime || _TimingField.limitTime => labels.sellerHour,
      _ => label,
    };

    return Tooltip(
      message: label,
      child: OutlinedButton.icon(
        onPressed: () => onPick(field).ignore(),
        style: OutlinedButton.styleFrom(
          foregroundColor: isInvalid ? PanganKitaColors.danger : _ink,
          side: isInvalid
              ? const BorderSide(color: PanganKitaColors.danger)
              : const BorderSide(color: PanganKitaColors.borderNeutral),
          backgroundColor: Colors.white,
          minimumSize: const Size.fromHeight(_controlHeight),
          alignment: AlignmentDirectional.centerStart,
        ),
        icon: Icon(icon),
        label: Text(
          value ?? prompt,
          semanticsLabel: value == null ? label : null,
        ),
      ),
    );
  }
}

String _timeText(BuildContext context, TimeOfDay time) =>
    MaterialLocalizations.of(context)
        .formatTimeOfDay(time, alwaysUse24HourFormat: true);

class _TimingPair extends StatelessWidget {
  const new({required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) =>
        _canPair(context, constraints, width: _wideFields)
        ? Row(
            children: [
              Expanded(child: first),
              const SizedBox(width: _gap),
              Expanded(child: second),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              first,
              const SizedBox(height: _gap),
              second,
            ],
          ),
  );
}

class _StageMeter extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _TimingHeading(label),
      const SizedBox(height: _gap),
      const MerchantOfferProgress(MerchantOfferStep.timing),
    ],
  );
}

class _TimingHeading extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      label,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: _ink),
    ),
  );
}

class _Note extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) =>
      Text(label, style: const TextStyle(color: _muted));
}

class _WindowError extends StatelessWidget {
  const new(this.message, {super.key});
  final String message;
  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Padding(
      padding: const EdgeInsets.only(top: _gap),
      child: Text(
        message,
        style: const TextStyle(color: PanganKitaColors.danger),
      ),
    ),
  );
}
