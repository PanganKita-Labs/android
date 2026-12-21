import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_progress.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_data.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';

part 'merchant_offer_timing_fields.dart';

const double _gap = PanganKitaSpacing.sm;
const double _gutter = PanganKitaSpacing.md;
const Color _ink = PanganKitaColors.inkDeep;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const Color _muted = PanganKitaColors.textSecondaryCool;
const _wideFields = 344.0;
const _wideHeader = 350.0;
const _largerText = 1.25;
const _controlHeight = 48.0;
const _dateYearWindow = 2;

/// The second step of the merchant's offline offer demonstration.
class MerchantOfferTimingPage extends StatefulWidget {
  /// Uses the merchant session's [entry], if opened from its Editor.
  const new({this.entry, super.key});

  /// Inputs to the same in-memory draft; no device or server writes.
  final MerchantOfferTimingEntry? entry;

  @override
  State<MerchantOfferTimingPage> createState() =>
      _MerchantOfferTimingPageState();
}

class _MerchantOfferTimingPageState extends State<MerchantOfferTimingPage> {
  final GlobalKey _errorKey = GlobalKey();
  bool _validateWindow = false;
  late final MerchantOfferDraft? _previous = widget.entry?.startFresh == true
      ? null
      : widget.entry?.owner.value;
  late final MerchantOfferTimingDraft? _priorTiming =
      widget.entry?.resume?.timing ?? _previous?.timing;
  late MerchantOfferIngredientsDraft? _pending = switch (widget.entry) {
    null => null,
    final entry => revisedIngredients(entry.resume, entry.details),
  };
  late DateTime? _preparedDay = _priorTiming?.preparedDay;
  late TimeOfDay? _preparedTime = _priorTiming?.preparedTime;
  late DateTime? _limitDay = _priorTiming?.limitDay;
  late TimeOfDay? _limitTime = _priorTiming?.limitTime;
  late TimeOfDay? _pickupStart = _priorTiming?.pickupStart;
  late TimeOfDay? _pickupEnd = _priorTiming?.pickupEnd;
  late MerchantOfferStorageExample? _storage = _priorTiming?.storage;
  late final _storeNote = TextEditingController(text: _priorTiming?.storeNote);
  late final _customerNote = TextEditingController(
    text: _priorTiming?.customerNote,
  );
  var _hasSaved = false;
  bool get _startingFresh => widget.entry?.startFresh == true && !_hasSaved;
  late bool _saved =
      widget.entry?.resume == null &&
      _priorTiming != null &&
      _previous?.details == widget.entry?.details;

  MerchantOfferTimingDraft get _current => MerchantOfferTimingDraft(
    preparedDay: _preparedDay,
    preparedTime: _preparedTime,
    limitDay: _limitDay,
    limitTime: _limitTime,
    pickupStart: _pickupStart,
    pickupEnd: _pickupEnd,
    storage: _storage,
    storeNote: _storeNote.text,
    customerNote: _customerNote.text,
  );

  @override
  void dispose() {
    _storeNote.dispose();
    _customerNote.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          _TimingHeader(onSave: _save),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          Expanded(
            child: _MerchantOfferTimingFields(
              current: _current,
              errorKey: _validateWindow ? _errorKey : null,
              onPick: _pick,
              onApplyPickupEnd: _applyPickupEnd,
              onStorage: (value) => _edit(() => _storage = value),
              onNote: _markUnsaved,
              storeNote: _storeNote,
              customerNote: _customerNote,
            ),
          ),
        ],
      ),
    ),
    bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom == 0
        ? _TimingFooter(saved: _saved, onContinue: _continue)
        : null,
  );

  void _applyPickupEnd() {
    final suggestion = _current.pickupEndSuggestion;
    if (suggestion != null) _edit(() => _pickupEnd = suggestion);
  }

  void _save() {
    FocusScope.of(context).unfocus();
    final entry = widget.entry;
    if (entry == null) {
      DemoNotice.show(context, _copy(context).merchantOfferSaveUnavailable);
      return;
    }
    entry.owner.value = (
      details: entry.details,
      timing: _current,
      ingredients:
          _pending ??
          (_startingFresh
              ? null
              : matchingIngredients(entry.owner.value, entry.details)),
      savedAt: DateTime.now(),
    );
    setState(() {
      _hasSaved = true;
      _pending = null;
      _saved = true;
    });
  }

  void _revealTimingError() {
    setState(() => _validateWindow = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = _errorKey.currentContext;
      if (target != null) Scrollable.ensureVisible(target).ignore();
    });
  }

  void _continue() {
    FocusScope.of(context).unfocus();
    final labels = _copy(context);
    final current = _current;
    if (current.issue != null) {
      if (current.issue == MerchantOfferTimingIssue.incomplete) {
        DemoNotice.show(context, labels.merchantTimingIncomplete);
      } else {
        _revealTimingError();
      }
      return;
    }
    final entry = widget.entry;
    if (entry == null) {
      DemoNotice.show(context, labels.merchantTimingNextUnavailable);
      return;
    }
    _openIngredients(entry, current).ignore();
  }

  Future<Object?> _pushIngredients(MerchantOfferIngredientsEntry entry) =>
      Navigator.pushNamed<Object?>(
        context,
        AppRoutes.merchantOfferIngredientsPreview,
        arguments: entry,
      );

  Future<void> _openIngredients(
    MerchantOfferTimingEntry entry,
    MerchantOfferTimingDraft current,
  ) async {
    final previous = entry.owner.value;
    final edit = await _pushIngredients((
      owner: entry.owner,
      details: entry.details,
      timing: current,
      resume: _pending,
      startFresh: _startingFresh,
    ));
    if (!mounted) return;
    final saved = !identical(entry.owner.value, previous);
    if (edit is MerchantOfferEdit) {
      if (edit.action == MerchantReviewAction.details) {
        Navigator.pop<MerchantOfferRevision>(context, (
          details: entry.details,
          timing: current,
          ingredients: edit.answers,
        ));
        return;
      }
      setState(() {
        _pending = edit.answers;
        if (saved) _hasSaved = true;
        _saved = false;
      });
      return;
    }
    if (!saved) return;
    _pending = null;
    setState(() {
      _hasSaved = true;
      _saved = identical(entry.owner.value?.timing, current);
    });
  }

  void _edit(VoidCallback update) => setState(() {
    update();
    _saved = false;
  });

  void _markUnsaved(String _) {
    if (_saved) setState(() => _saved = false);
  }

  Future<void> _pick(_TimingField field) => switch (field) {
    _TimingField.preparedDay || _TimingField.limitDay => _pickDate(field),
    _ => _pickTime(field),
  };

  Future<void> _pickDate(_TimingField field) async {
    final existing = field == _TimingField.preparedDay
        ? _preparedDay
        : _limitDay;
    final initial = existing ?? DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - _dateYearWindow),
      lastDate: DateTime(initial.year + _dateYearWindow),
      helpText: field.label(_copy(context)),
    );
    if (!mounted || selected == null) return;
    _edit(() {
      if (field == _TimingField.preparedDay) {
        _preparedDay = selected;
      } else {
        _limitDay = selected;
      }
    });
  }

  Future<void> _pickTime(_TimingField field) async {
    final existing = switch (field) {
      _TimingField.preparedTime => _preparedTime,
      _TimingField.limitTime => _limitTime,
      _TimingField.pickupStart => _pickupStart,
      _TimingField.pickupEnd => _pickupEnd,
      _ => null,
    };
    final selected = await showTimePicker(
      context: context,
      initialTime: existing ?? TimeOfDay.now(),
      helpText: field.label(_copy(context)),
    );
    if (!mounted || selected == null) return;
    _edit(() {
      switch (field) {
        case _TimingField.preparedTime:
          _preparedTime = selected;
        case _TimingField.limitTime:
          _limitTime = selected;
        case _TimingField.pickupStart:
          _pickupStart = selected;
        case _TimingField.pickupEnd:
          _pickupEnd = selected;
        case _TimingField.preparedDay || _TimingField.limitDay:
          break;
      }
    });
  }
}

enum _TimingField {
  preparedDay,
  preparedTime,
  limitDay,
  limitTime,
  pickupStart,
  pickupEnd;

  String label(AppLocalizations copy) => switch (this) {
    preparedDay => copy.merchantTimingPreparedDate,
    preparedTime => copy.merchantTimingPreparedTime,
    limitDay => copy.merchantTimingLimitDate,
    limitTime => copy.merchantTimingLimitTime,
    pickupStart => copy.merchantTimingPickupStart,
    pickupEnd => copy.merchantTimingPickupEnd,
  };
}

class _TimingHeader extends StatelessWidget {
  const new({required this.onSave});

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final save = TextButton(
      onPressed: onSave,
      child: Text(copy.merchantOfferSaveDraft),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _gap,
        vertical: PanganKitaSpacing.xs,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = _canPair(context, constraints, width: _wideHeader);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const BackButton(color: _ink),
                  Expanded(
                    child: Text(
                      copy.merchantTimingTitle,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(color: _ink),
                    ),
                  ),
                  if (wide) save,
                ],
              ),
              if (!wide) save,
            ],
          );
        },
      ),
    );
  }
}

class _TimingFooter extends StatelessWidget {
  const new({required this.saved, required this.onContinue});

  final bool saved;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _gutter)
            .copyWith(top: _gap, bottom: PanganKitaSpacing.xs),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (saved) ...[
              Semantics(
                liveRegion: true,
                child: Text(
                  copy.merchantTimingSaved,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _green),
                ),
              ),
              const SizedBox(height: _gap),
            ],
            FilledButton(
              onPressed: onContinue,
              child: Text(copy.merchantTimingNext, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}

AppLocalizations _copy(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

bool _canPair(
  BuildContext context,
  BoxConstraints constraints, {
  required double width,
}) =>
    constraints.maxWidth >= width &&
    MediaQuery.textScalerOf(context).scale(1) <= _largerText;
