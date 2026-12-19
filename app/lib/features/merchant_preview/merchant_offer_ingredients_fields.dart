part of 'merchant_offer_ingredients_page.dart';

const _sectionSpace = 12.0;
const _fieldPadding = EdgeInsets.symmetric(
  horizontal: _sectionSpace,
  vertical: _gap,
);
const _ingredientBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(PanganKitaSpacing.sm)),
  borderSide: BorderSide(color: Color(0xFF949D9F)),
);

class _MerchantOfferIngredientsFields extends StatelessWidget {
  const new({
    required this.textInputs,
    required this.allergens,
    required this.crossContact,
    required this.confirm,
  });

  final _IngredientTextInputs textInputs;
  final _AllergenChoices allergens;
  final _CrossContactField crossContact;
  final CheckboxListTile confirm;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: _gutter,
        vertical: _sectionSpace,
      ),
      children: [
        _IngredientStage(copy.merchantIngredientsStep),
        const SizedBox(height: _gutter),
        textInputs,
        const SizedBox(height: _gutter),
        allergens,
        const SizedBox(height: _gutter),
        crossContact,
        confirm,
      ],
    );
  }
}

class _IngredientStage extends StatelessWidget {
  const new(this.label);

  static const _segments = 3;
  static const _barHeight = 4.0;

  final String label;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _IngredientSubtext(label),
      const SizedBox(height: _gap),
      ExcludeSemantics(
        child: Row(
          spacing: PanganKitaSpacing.xs,
          children: [
            for (var index = 0; index < _segments; index++)
              const Expanded(
                child: SizedBox(
                  height: _barHeight,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: _green,
                      shape: StadiumBorder(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ],
  );
}

class _IngredientTextInputs extends StatelessWidget {
  const new({
    required this.ingredients,
    required this.specialNotes,
    required this.onChanged,
  });

  static const _startingLines = 2;
  static const _visibleLines = 4;

  final TextEditingController ingredients;
  final TextEditingController specialNotes;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _IngredientHeading(copy.merchantIngredientsMain),
        _IngredientSubtext(copy.merchantIngredientsMainHint),
        const SizedBox(height: PanganKitaSpacing.xs),
        Semantics(
          label: copy.merchantIngredientsMain,
          child: TextFormField(
            controller: ingredients,
            minLines: _startingLines,
            maxLines: _visibleLines,
            onChanged: onChanged,
            decoration: const InputDecoration(
              contentPadding: _fieldPadding,
              enabledBorder: _ingredientBorder,
            ),
          ),
        ),
        const SizedBox(height: _gutter),
        _IngredientHeading(copy.merchantIngredientsSpecial),
        Text(
          copy.merchantIngredientsSpecialHint,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        Semantics(
          label: copy.merchantIngredientsSpecialHint,
          child: TextFormField(
            controller: specialNotes,
            minLines: _startingLines,
            maxLines: _visibleLines,
            onChanged: onChanged,
            decoration: const InputDecoration(
              contentPadding: _fieldPadding,
              enabledBorder: _ingredientBorder,
            ),
          ),
        ),
      ],
    );
  }
}

class _AllergenChoices extends StatelessWidget {
  const new({
    required this.selected,
    required this.onToggle,
    required this.onNone,
  });

  final Set<MerchantOfferAllergen>? selected;
  final void Function(MerchantOfferAllergen, {required bool checked}) onToggle;
  final ValueChanged<bool> onNone;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _IngredientHeading(copy.merchantIngredientsAllergens),
        _IngredientSubtext(copy.merchantIngredientsAllergenHint),
        const SizedBox(height: PanganKitaSpacing.xs),
        Wrap(
          spacing: _gap,
          children: [
            for (final item in MerchantOfferAllergen.values)
              _AllergenChip(
                item: item,
                selected: selected?.contains(item) ?? false,
                onSelected: (checked) => onToggle(item, checked: checked),
              ),
          ],
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: selected?.isEmpty ?? false,
          onChanged: (checked) => onNone(checked ?? false),
          minTileHeight: kMinInteractiveDimension,
          horizontalTitleGap: _gap,
          title: Text(
            copy.merchantIngredientsNone,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class _AllergenChip extends StatelessWidget {
  const new({
    required this.item,
    required this.selected,
    required this.onSelected,
  });

  final MerchantOfferAllergen item;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);
    final label = merchantAllergenLabel(copy, item);
    return FilterChip(
      selected: selected,
      onSelected: onSelected,
      side: BorderSide(color: selected ? _green : const Color(0xFF949D9F)),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(PanganKitaSpacing.sm)),
      ),
      checkmarkColor: _green,
      selectedColor: PanganKitaColors.positiveSurface,
      backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: _gap),
      labelPadding: EdgeInsets.zero,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: PanganKitaSpacing.xs,
        children: [
          MerchantAllergenIcon(item),
          Flexible(
            child: Text(
              label,
              style: TextStyle(color: selected ? _green : _muted),
            ),
          ),
        ],
      ),
    );
  }
}

class _CrossContactField extends StatelessWidget {
  const new({required this.value, required this.onChanged});

  final MerchantOfferCrossContact? value;
  final ValueChanged<MerchantOfferCrossContact?> onChanged;

  @override
  Widget build(BuildContext context) {
    final copy = _copy(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _IngredientHeading(copy.merchantIngredientsCross),
        _IngredientSubtext(copy.merchantIngredientsCrossHint),
        const SizedBox(height: PanganKitaSpacing.xs),
        DropdownButtonFormField<MerchantOfferCrossContact>(
          initialValue: value,
          isExpanded: true,
          isDense: false,
          hint: Text(copy.merchantIngredientsCrossSelect),
          decoration: const InputDecoration(
            contentPadding: EdgeInsetsDirectional.only(
              start: _sectionSpace,
              end: _gap,
            ),
            enabledBorder: _ingredientBorder,
          ),
          onChanged: onChanged,
          items: [
            DropdownMenuItem(
              value: MerchantOfferCrossContact.unknown,
              child: Text(copy.merchantIngredientsCrossUnknown),
            ),
            DropdownMenuItem(
              value: MerchantOfferCrossContact.possible,
              child: Text(copy.merchantIngredientsCrossPossible),
            ),
            if (value != null)
              DropdownMenuItem(child: Text(copy.merchantIngredientsClear)),
          ],
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        _IngredientSubtext(copy.merchantIngredientsAllergenCaution),
      ],
    );
  }
}
