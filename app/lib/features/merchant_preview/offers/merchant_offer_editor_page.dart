import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_form_values.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_progress.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

const Color _green = PanganKitaColors.brandPrimary;
const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const double _space = PanganKitaSpacing.md;
const _sectionGap = 4.0;
const double _smallGap = PanganKitaSpacing.sm;
const double _tinyGap = PanganKitaSpacing.xs;
const double _footerGap = PanganKitaSpacing.xs;
const _samplePackages = 3;
const _minimumPackages = 1;
const _invalidFieldAlignment = .25;
const _largeTextScale = 1.25;
const _photoWidth = 72.0;
const _controlSize = 48.0;
const _quantityWidth = 88.0;
const _inlinePricesWidth = 340.0;
const _percentScale = 100;
const _radius = BorderRadius.all(Radius.circular(PanganKitaRadii.control));
const _fieldOutline = Color(0xFF82888B);
const _editorInput = InputDecoration(
  contentPadding: EdgeInsets.symmetric(horizontal: _space, vertical: 8),
  enabledBorder: OutlineInputBorder(
    borderRadius: _radius,
    borderSide: BorderSide(color: _fieldOutline),
  ),
);

extension _EditorLocale on BuildContext {
  AppLocalizations get editorStrings =>
      i18n ?? lookupAppLocalizations(const Locale('id'));
}

/// The details step of the local merchant offer preview.
class MerchantOfferEditorPage extends StatefulWidget {
  /// Creates the editor with an optional app-session draft.
  const new({this.draft, this.startFresh = false, super.key});

  /// The saved snapshot for the lifetime of its application session.
  ///
  /// The caller owns this notifier. No changes reach inventory or storage.
  final ValueNotifier<MerchantOfferDraft?>? draft;

  /// Starts empty without touching the stored draft until explicit Save.
  final bool startFresh;

  @override
  State<MerchantOfferEditorPage> createState() =>
      _MerchantOfferEditorPageState();
}

class _MerchantOfferEditorPageState extends State<MerchantOfferEditorPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _original = TextEditingController();
  final _surplus = TextEditingController();
  final _contents = TextEditingController();
  var _hasSaved = false;
  bool get _startingFresh => widget.startFresh && !_hasSaved;
  var _initialized = false;
  int? _category = 0;
  int _packages = _samplePackages;
  bool? _alternatePhoto = false;
  DateTime? _savedAt;
  MerchantOfferRevision? _pending;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    if (widget.startFresh) {
      _category = null;
      _packages = _minimumPackages;
      _alternatePhoto = null;
      return;
    }
    final draft = widget.draft?.value?.details;
    if (draft == null) {
      final strings = context.editorStrings;
      _name.text = strings.merchantOfferCroissant;
      _original.text = '30.000';
      _surplus.text = '15.000';
      _contents.text = strings.merchantOfferSampleContents;
      return;
    }
    _name.text = draft.name;
    _original.text = draft.originalPrice;
    _surplus.text = draft.surplusPrice;
    _contents.text = draft.contents;
    _category = draft.category;
    _packages = draft.packages;
    _alternatePhoto = draft.alternatePhoto;
    _savedAt = widget.draft?.value?.savedAt;
  }

  @override
  void dispose() {
    _name.dispose();
    _original.dispose();
    _surplus.dispose();
    _contents.dispose();
    super.dispose();
  }

  String? _validateSurplus(String? value) {
    final surplus = positiveOfferPrice(value);
    if (surplus == null) return context.editorStrings.merchantOfferPriceError;
    final original = positiveOfferPrice(_original.text);
    if (original != null && surplus >= original) {
      return context.editorStrings.merchantOfferDiscountError;
    }
    return null;
  }

  MerchantOfferDetails get _details => (
    name: _name.text,
    category: _category,
    originalPrice: _original.text,
    surplusPrice: _surplus.text,
    packages: _packages,
    contents: _contents.text,
    alternatePhoto: _alternatePhoto,
  );

  void _saveDraft() {
    FocusScope.of(context).unfocus();
    final draft = widget.draft;
    if (draft == null) {
      DemoNotice.show(
        context,
        context.editorStrings.merchantOfferSaveUnavailable,
      );
      return;
    }
    final savedAt = DateTime.now();
    draft.value = (
      details: _details,
      timing: _pending?.timing ?? (_startingFresh ? null : draft.value?.timing),
      ingredients:
          revisedIngredients(_pending, _details) ??
          (_startingFresh ? null : matchingIngredients(draft.value, _details)),
      savedAt: savedAt,
    );
    setState(() {
      _pending = null;
      _savedAt = savedAt;
      _hasSaved = true;
    });
  }

  Future<bool> _validateDetails() async {
    FocusScope.of(context).unfocus();
    final form = _form.currentState;
    if (form == null) return false;
    final invalid = form.validateGranularly();
    if (invalid.isEmpty) {
      if (_alternatePhoto != null) return true;
      DemoNotice.show(
        context,
        context.editorStrings.merchantEmptyEditorMissingArtwork,
      );
      return false;
    }
    await WidgetsBinding.instance.endOfFrame;
    final field = invalid.first;
    if (mounted && field.mounted) {
      await Scrollable.ensureVisible(
        field.context,
        alignment: _invalidFieldAlignment,
      );
    }
    return false;
  }

  Future<void> _continue() async {
    if (!await _validateDetails() || !mounted) return;
    await _openTiming();
  }

  Future<void> _review() async {
    if (!await _validateDetails() || !mounted) return;
    final saved = _startingFresh ? null : widget.draft?.value;
    final details = _details;
    final snapshot = offerReviewSnapshot(
      context.editorStrings,
      details,
      timing:
          _pending?.timing ??
          (saved?.details == details ? saved?.timing : null),
      ingredients:
          revisedIngredients(_pending, details) ??
          matchingIngredients(saved, details),
    );
    if (snapshot == null) {
      DemoNotice.show(
        context,
        context.editorStrings.merchantEmptyEditorMissingArtwork,
      );
      return;
    }
    Navigator.pushNamed<void>(
      context,
      AppRoutes.merchantOfferReviewPreview,
      arguments: snapshot,
    ).ignore();
  }

  Future<Object?> _pushTiming(MerchantOfferTimingEntry entry) =>
      Navigator.pushNamed<Object?>(
        context,
        AppRoutes.merchantOfferTimingPreview,
        arguments: entry,
      );

  Future<void> _openTiming() async {
    final owner = widget.draft;
    if (owner == null) {
      DemoNotice.show(
        context,
        context.editorStrings.merchantOfferNextUnavailable,
      );
      return;
    }
    final previous = owner.value;
    final revision = await _pushTiming((
      owner: owner,
      details: _details,
      resume: _pending,
      startFresh: _startingFresh,
    ));
    if (!mounted) return;
    final saved = !identical(owner.value, previous);
    if (revision is MerchantOfferRevision) {
      setState(() {
        _pending = revision;
        if (saved) _hasSaved = true;
        _savedAt = null;
      });
      return;
    }
    if (!saved) return;
    _pending = null;
    setState(() {
      _savedAt = owner.value?.savedAt;
      _hasSaved = true;
    });
  }

  Future<void> _changePhoto() async {
    final selection = await showDialog<bool>(
      context: context,
      builder: (context) => const _SamplePhotoDialog(),
    );
    if (!mounted || selection == null || selection == _alternatePhoto) return;
    setState(() {
      _alternatePhoto = selection;
      _savedAt = null;
    });
  }

  void _selectCategory(int? category) {
    if (category == null || category == _category) return;
    setState(() {
      _category = category;
      _savedAt = null;
    });
  }

  void _changePackages(int change) => setState(() {
    _packages += change;
    _savedAt = null;
  });

  void _formChanged() {
    if (_savedAt != null) setState(() => _savedAt = null);
  }

  void _pickPhoto() => _changePhoto().ignore();

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    final details = _EditorForm(
      formKey: _form,
      onChanged: _formChanged,
      sections: [
        const _EditorProgress(),
        if (_startingFresh) const _FreshOfferNote(),
        _EditorPhoto(alternate: _alternatePhoto, onChange: _pickPhoto),
        _RequiredOfferInput(
          label: strings.merchantOfferFoodName,
          controller: _name,
        ),
        _OfferCategory(value: _category, onChanged: _selectCategory),
        _EditorPrices(
          original: _original,
          surplus: _surplus,
          validateSurplus: _validateSurplus,
        ),
        _PackageCount(count: _packages, onChange: _changePackages),
        _RequiredOfferInput(
          label: strings.merchantOfferContents,
          controller: _contents,
          action: TextInputAction.done,
        ),
      ],
    );
    final body = SafeArea(
      child: Column(
        children: [
          _EditorHeader(onSave: _saveDraft),
          Expanded(child: details),
        ],
      ),
    );
    return _EditorScaffold(
      body: body,
      footer: _EditorFooter(
        onNext: () => _continue().ignore(),
        onReview: () => _review().ignore(),
        savedAt: _savedAt,
        canSave: widget.draft != null,
      ),
    );
  }
}

/// Keep the form subtree stable while the keyboard animates the bottom inset.
class _EditorScaffold extends StatelessWidget {
  const new({required this.body, required this.footer});

  final Widget body;
  final Widget footer;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: body,
    bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom > 0
        ? null
        : footer,
  );
}

class _ReviewDraftButton extends StatelessWidget {
  const new({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onPressed,
    child: Text(
      context.editorStrings.merchantReviewOpen,
      textAlign: TextAlign.center,
    ),
  );
}

class _EditorForm extends StatelessWidget {
  const new({
    required this.formKey,
    required this.onChanged,
    required this.sections,
  });

  final GlobalKey<FormState> formKey;
  final VoidCallback onChanged;
  final List<Widget> sections;

  @override
  Widget build(BuildContext context) => Form(
    key: formKey,
    onChanged: onChanged,
    // Keep off-screen fields registered for validation.
    child: SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(
        horizontal: _space,
        vertical: _smallGap,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _sectionGap,
        children: sections,
      ),
    ),
  );
}

class _RequiredOfferInput extends StatelessWidget {
  const new({
    required this.label,
    required this.controller,
    this.action = TextInputAction.next,
  });

  final String label;
  final TextEditingController controller;
  final TextInputAction action;

  @override
  Widget build(BuildContext context) => _LabeledField(
    label: label,
    child: TextFormField(
      controller: controller,
      decoration: _editorInput,
      textInputAction: action,
      validator: (value) => value == null || value.trim().isEmpty
          ? context.editorStrings.merchantOfferRequired
          : null,
    ),
  );
}

class _EditorHeader extends StatelessWidget {
  const new({required this.onSave});

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BackButton(color: PanganKitaColors.brandPrimaryStrong),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      strings.merchantOfferTitle,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: _ink),
                    ),
                  ),
                  Text(
                    merchantSubtitle(context),
                    style: const TextStyle(color: _muted),
                  ),
                ],
              ),
            ),
          ),
          Flexible(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: onSave,
                child: Text(
                  strings.merchantOfferSaveDraft,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorProgress extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.merchantOfferStep,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(color: _ink),
        ),
        const SizedBox(height: 6),
        const MerchantOfferProgress(MerchantOfferStep.details),
      ],
    );
  }
}

class _FreshOfferNote extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: _tinyGap),
    child: Text(
      context.editorStrings.merchantEmptyEditorFresh,
      style: const TextStyle(color: _muted),
    ),
  );
}

class _EditorPhoto extends StatelessWidget {
  const new({required this.alternate, required this.onChange});

  final bool? alternate;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return Row(
      spacing: _space,
      children: [
        _EditorIllustration(alternate: alternate),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.merchantOfferPhotoHelp,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              TextButton.icon(
                onPressed: onChange,
                style: TextButton.styleFrom(
                  minimumSize: const Size(0, _controlSize),
                  padding: EdgeInsets.zero,
                ),
                icon: const Icon(Icons.photo_camera_outlined),
                label: Text(strings.merchantOfferChangePhoto),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EditorIllustration extends StatelessWidget {
  const new({required this.alternate});

  final bool? alternate;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    final selection = switch (alternate) {
      true => (
        photo: PreviewPhoto.chocolate,
        label: strings.merchantOfferChocolateBread,
      ),
      false => (
        photo: PreviewPhoto.croissant,
        label: strings.merchantOfferCroissant,
      ),
      null => (photo: null, label: strings.merchantEmptyEditorMissingArtwork),
    };
    return SizedBox.square(
      dimension: _photoWidth,
      child: Semantics(
        image: true,
        label: selection.label,
        child: PreviewThumbnail(selection.photo, size: _photoWidth),
      ),
    );
  }
}

class _SamplePhotoDialog extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return SimpleDialog(
      title: Text(strings.merchantOfferChangePhoto),
      children: [
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, false),
          child: Text(strings.merchantOfferCroissant),
        ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, true),
          child: Text(strings.merchantOfferChocolateBread),
        ),
      ],
    );
  }
}

class _OfferCategory extends StatelessWidget {
  const new({required this.value, required this.onChanged});

  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    final labels = offerCategoryLabels(strings);
    return _LabeledField(
      label: strings.merchantOfferCategory,
      child: DropdownButtonFormField<int>(
        initialValue: value,
        decoration: _editorInput,
        isExpanded: true,
        onChanged: onChanged,
        validator: (value) =>
            value == null ? strings.merchantOfferRequired : null,
        items: [
          for (final (index, label) in labels.indexed)
            DropdownMenuItem(
              value: index,
              child: Text(label, overflow: TextOverflow.ellipsis),
            ),
        ],
      ),
    );
  }
}

class _EditorPrices extends StatelessWidget {
  const new({
    required this.original,
    required this.surplus,
    required this.validateSurplus,
  });

  final TextEditingController original;
  final TextEditingController surplus;
  final FormFieldValidator<String> validateSurplus;

  ({int percent, int amount})? get _savings {
    final full = positiveOfferPrice(original.text);
    final reduced = positiveOfferPrice(surplus.text);
    if (full == null || reduced == null || reduced >= full) return null;
    return (
      percent: (full - reduced) * _percentScale ~/ full,
      amount: full - reduced,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    final priceDecoration = _editorInput.copyWith(prefixText: 'Rp');
    final originalPrice = _LabeledField(
      label: strings.merchantOfferOriginalPrice,
      child: TextFormField(
        controller: original,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.next,
        decoration: priceDecoration,
        validator: (value) => positiveOfferPrice(value) == null
            ? strings.merchantOfferPriceError
            : null,
      ),
    );
    final surplusPrice = _LabeledField(
      label: strings.merchantOfferSurplusPrice,
      child: TextFormField(
        controller: surplus,
        style: const TextStyle(color: _green, fontWeight: FontWeight.w700),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.next,
        decoration: priceDecoration.copyWith(
          prefixStyle: const TextStyle(color: _green),
        ),
        validator: validateSurplus,
      ),
    );
    return ListenableBuilder(
      listenable: Listenable.merge([original, surplus]),
      child: _PriceLayout(original: originalPrice, surplus: surplusPrice),
      builder: (context, fields) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _tinyGap,
        children: [
          ?fields,
          if (_savings case (:final percent, :final amount) when percent > 0)
            _EditorSavings(percent: percent, amount: amount),
        ],
      ),
    );
  }
}

class _PriceLayout extends StatelessWidget {
  const new({required this.original, required this.surplus});

  final Widget original;
  final Widget surplus;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final textScale = MediaQuery.textScalerOf(context).scale(1);
      if (constraints.maxWidth < _inlinePricesWidth ||
          textScale > _largeTextScale) {
        return Column(spacing: _space, children: [original, surplus]);
      }
      return Row(
        spacing: _space,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: original),
          Expanded(child: surplus),
        ],
      );
    },
  );
}

class _PackageCount extends StatelessWidget {
  const new({required this.count, required this.onChange});

  final int count;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return _LabeledField(
      label: strings.merchantOfferPackages,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _tinyGap,
        children: [
          _PackageStepper(count: count, onChange: onChange),
          Text(
            strings.merchantOfferPackagesHelp,
            style: const TextStyle(color: _muted),
          ),
        ],
      ),
    );
  }
}

class _PackageStepper extends StatelessWidget {
  const new({required this.count, required this.onChange});

  final int count;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _fieldOutline),
        borderRadius: _radius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: count > 1 ? () => onChange(-1) : null,
            tooltip: strings.merchantOfferRemovePack,
            icon: const Icon(Icons.remove),
          ),
          DecoratedBox(
            decoration: const BoxDecoration(
              border: Border.symmetric(
                vertical: BorderSide(color: _fieldOutline),
              ),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minWidth: _quantityWidth,
                minHeight: _controlSize,
              ),
              child: Center(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    '$count',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () => onChange(1),
            tooltip: strings.merchantOfferAddPack,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const new({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _tinyGap,
    children: [
      ExcludeSemantics(
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
        ),
      ),
      Semantics(label: label, child: child),
    ],
  );
}

class _EditorFooter extends StatelessWidget {
  const new({
    required this.onNext,
    required this.onReview,
    required this.savedAt,
    required this.canSave,
  });

  final VoidCallback onNext;
  final VoidCallback onReview;
  final DateTime? savedAt;
  final bool canSave;

  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    final saved = savedAt;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.symmetric(
        horizontal: _space,
        vertical: _smallGap,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: _footerGap,
        children: [
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          if (saved == null && !canSave)
            Text(strings.merchantOfferSaveUnavailable)
          else if (saved != null)
            _SavedNotice(saved),
          if (canSave) _ReviewDraftButton(onPressed: onReview),
          FilledButton(
            style: FilledButton.styleFrom(
              textStyle: Theme.of(context).textTheme.titleMedium,
              shape: const StadiumBorder(),
            ),
            onPressed: onNext,
            child: Text(strings.merchantOfferNext, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

class _SavedNotice extends StatelessWidget {
  const new(this.saved);

  final DateTime saved;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      spacing: _smallGap,
      children: [
        const Icon(Icons.check, color: _green),
        Expanded(
          child: Text(
            context.editorStrings.merchantOfferSaved(
              TimeOfDay.fromDateTime(saved).format(context),
            ),
            style: const TextStyle(color: _green),
          ),
        ),
      ],
    ),
  );
}

class _EditorSavings extends StatelessWidget {
  const new({required this.percent, required this.amount});
  final int percent;
  final int amount;
  @override
  Widget build(BuildContext context) {
    final strings = context.editorStrings;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: _tinyGap,
      children: [
        Chip(
          visualDensity: VisualDensity.compact,
          backgroundColor: PanganKitaColors.savingsSurface,
          side: BorderSide.none,
          avatar: const Icon(Icons.sell_outlined, color: _green),
          label: Text(
            strings.merchantOfferSavings(percent),
            style: const TextStyle(color: _green),
          ),
        ),
        Text(
          strings.merchantOfferSavingsAmount(formatRupiah(amount)),
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: _muted),
        ),
      ],
    );
  }
}
