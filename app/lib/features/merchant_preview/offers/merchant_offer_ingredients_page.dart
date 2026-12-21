import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_allergen_icon.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_catalog.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_form_values.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_management_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_progress.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_data.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';

part 'merchant_offer_ingredients_fields.dart';

const double _gap = PanganKitaSpacing.sm;
const double _gutter = PanganKitaSpacing.md;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const _wideHeader = 350.0;
const _largerText = 1.25;

/// The merchant's third offline offer step; this is not a food declaration.
class MerchantOfferIngredientsPage extends StatefulWidget {
  /// Opens Step 3 using the same app-owned preview draft when available.
  const new({required this.session, this.entry, super.key});

  /// Store context owning edits and prior publication identity.
  final MerchantPreviewSession session;

  /// Validated local state, never persisted or sent.
  final MerchantOfferIngredientsEntry? entry;

  @override
  State<MerchantOfferIngredientsPage> createState() =>
      _MerchantOfferIngredientsPageState();
}

class _MerchantOfferIngredientsPageState
    extends State<MerchantOfferIngredientsPage> {
  late final MerchantOfferIngredientsDraft? _previous = _initialAnswers(
    widget.entry,
  );

  MerchantOfferIngredientsDraft? _initialAnswers(
    MerchantOfferIngredientsEntry? entry,
  ) {
    if (entry == null) return null;
    return entry.resume ??
        (entry.startFresh
            ? null
            : matchingIngredients(entry.owner.value, entry.details));
  }

  late final _ingredients = TextEditingController(text: _previous?.ingredients);
  late final _specialNotes = TextEditingController(
    text: _previous?.specialNotes,
  );
  late Set<MerchantOfferAllergen>? _allergens = _previous?.allergens;
  late MerchantOfferCrossContact? _crossContact = _previous?.crossContact;
  late bool _reviewed = _previous?.reviewed ?? false;
  late bool _saved = widget.entry?.resume == null && _previous != null;
  String? _feedback;

  @override
  void dispose() {
    _ingredients.dispose();
    _specialNotes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          _IngredientHeader(onSave: _save),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          Expanded(
            child: _MerchantOfferIngredientsFields(
              textInputs: _IngredientTextInputs(
                ingredients: _ingredients,
                specialNotes: _specialNotes,
                onChanged: _onTextChange,
              ),
              allergens: _AllergenChoices(
                selected: _allergens,
                onToggle: _toggleAllergen,
                onNone: _toggleNone,
              ),
              crossContact: _CrossContactField(
                value: _crossContact,
                onChanged: _selectCrossContact,
              ),
              confirm: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _reviewed,
                onChanged: _confirm,
                minTileHeight: kMinInteractiveDimension,
                horizontalTitleGap: _gap,
                title: Text(
                  _copy(context).merchantIngredientsConfirmed,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
    bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom == 0
        ? _IngredientFooter(
            saved: _saved,
            feedback: _feedback,
            onReview: _review,
          )
        : null,
  );

  MerchantOfferIngredientsDraft get _current => MerchantOfferIngredientsDraft(
    ingredients: _ingredients.text,
    specialNotes: _specialNotes.text,
    allergens: _allergens,
    crossContact: _crossContact,
    reviewed: _reviewed,
  );

  void _save() {
    FocusScope.of(context).unfocus();
    final entry = widget.entry;
    if (entry == null) {
      DemoNotice.show(context, _copy(context).merchantOfferSaveUnavailable);
      return;
    }
    entry.owner.value = (
      details: entry.details,
      timing: entry.timing,
      ingredients: _current,
      savedAt: DateTime.now(),
    );
    setState(() {
      _saved = true;
      _feedback = null;
    });
  }

  void _review() {
    FocusScope.of(context).unfocus();
    final copy = _copy(context);
    final error = _reviewFeedback(copy);
    if (error != null) {
      setState(() => _feedback = error);
      return;
    }
    final entry = widget.entry;
    final snapshot = entry == null
        ? null
        : offerReviewSnapshot(
            copy,
            entry.details,
            timing: entry.timing,
            ingredients: _current,
          );
    if (snapshot == null) {
      setState(() => _feedback = copy.merchantIngredientsNextUnavailable);
      return;
    }
    _openReview(snapshot).ignore();
  }

  Future<void> _openReview(MerchantOfferReviewData snapshot) async {
    final action = await Navigator.pushNamed<Object?>(
      context,
      AppRoutes.merchantOfferReviewPreview,
      arguments: MerchantFinalReview(snapshot),
    );
    if (!mounted || action is! MerchantReviewAction) return;
    if (action == MerchantReviewAction.publish) {
      _publish(snapshot);
      return;
    }
    if (action == MerchantReviewAction.save) {
      _save();
      return;
    }
    Navigator.pop<MerchantOfferEdit>(context, (
      action: action,
      answers: _current,
    ));
  }

  void _publish(MerchantOfferReviewData snapshot) {
    final entry = widget.entry;
    final session = widget.session;
    if (entry == null) return;
    if (session.offline) {
      setState(
        () => _feedback = translateDisplayText(
          context,
          'Kembali online untuk menerbitkan penawaran.',
        ),
      );
      return;
    }
    if (entry.timing.customerNote.trim().isEmpty ||
        snapshot.ingredients?.crossContact == null) {
      setState(
        () => _feedback = translateDisplayText(
          context,
          'Lengkapi petunjuk untuk pelanggan dan kontak silang.',
        ),
      );
      return;
    }
    final offer = publishMerchantOffer(context, (
      entry: entry,
      snapshot: snapshot,
    ), session);
    if (offer == null) {
      setState(
        () => _feedback = translateDisplayText(
          context,
          'Periksa kembali detail penawaran.',
        ),
      );
      return;
    }
    _viewOffer(offer.food.id, published: !offer.paused);
  }

  void _viewOffer(String id, {required bool published}) {
    Navigator.pushAndRemoveUntil<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => MerchantOfferManagementPage(
          example: null,
          listingId: id,
          session: widget.session,
          published: published,
        ),
      ),
      (route) =>
          route.isFirst ||
          route.settings.name == AppRoutes.merchantSurplusPreview,
    ).ignore();
  }

  String? _reviewFeedback(AppLocalizations copy) {
    if (_ingredients.text.trim().isEmpty) {
      return copy.merchantIngredientsRequired;
    }
    if (_allergens == null) return copy.merchantIngredientsAllergenRequired;
    if (!_reviewed) return copy.merchantIngredientsReviewRequired;
    return null;
  }

  void _toggleAllergen(MerchantOfferAllergen item, {required bool checked}) {
    final prior = _allergens ?? const <MerchantOfferAllergen>{};
    final choices = checked ? {...prior, item} : prior.difference({item});
    _edit(
      () => _allergens = choices.isEmpty ? null : Set.unmodifiable(choices),
    );
  }

  void _toggleNone(bool checked) =>
      _edit(() => _allergens = checked ? const {} : null);

  void _selectCrossContact(MerchantOfferCrossContact? value) =>
      _edit(() => _crossContact = value);

  void _onTextChange(String _) {
    if (_saved || _reviewed || _feedback != null) setState(_resetFlags);
  }

  void _confirm(bool? checked) => setState(() {
    _reviewed = checked ?? false;
    _saved = false;
    _feedback = null;
  });

  void _edit(VoidCallback update) => setState(() {
    update();
    _resetFlags();
  });

  void _resetFlags() {
    _saved = false;
    _reviewed = false;
    _feedback = null;
  }
}

class _IngredientHeader extends StatelessWidget {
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
          final wide =
              constraints.maxWidth >= _wideHeader &&
              MediaQuery.textScalerOf(context).scale(1) <= _largerText;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const BackButton(color: _ink),
                  Expanded(
                    child: Text(
                      copy.merchantIngredientsTitle,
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

class _IngredientFooter extends StatelessWidget {
  const new({
    required this.saved,
    required this.feedback,
    required this.onReview,
  });

  final bool saved;
  final String? feedback;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final status = feedback ?? (saved ? copy.merchantIngredientsSaved : null);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: _gutter,
          vertical: _gap,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (status != null)
              Semantics(
                liveRegion: true,
                child: Text(
                  status,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: feedback == null
                        ? _green
                        : Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            const SizedBox(height: PanganKitaSpacing.xs),
            FilledButton(
              onPressed: onReview,
              child: Text(
                copy.merchantIngredientsNext,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

AppLocalizations _copy(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

class _IngredientHeading extends StatelessWidget {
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

class _IngredientSubtext extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) =>
      Text(label, style: const TextStyle(color: _muted));
}
