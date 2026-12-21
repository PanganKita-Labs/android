part of 'merchant_offer_review_page.dart';

const _cardInset = 14.0;
const _smallView = 360.0;
const _bigText = 1.2;
const _imageSize = 72.0;
const _cardSpacing = 12.0;

bool _stackReview(BuildContext context) =>
    MediaQuery.sizeOf(context).width < _smallView ||
    MediaQuery.textScalerOf(context).scale(1) > _bigText;

class _MerchantOfferFinalReview extends StatelessWidget {
  const new({required this.offer});
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _FinalReviewHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: _gutter),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: _cardSpacing,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: _gutter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: _compact,
                        children: [
                          Text(
                            copy.merchantFinalStep,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const MerchantOfferProgress(MerchantOfferStep.review),
                        ],
                      ),
                    ),
                    _FinalCards(offer),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _FinalActions(),
    );
  }
}

class _FinalCards extends StatefulWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  State<_FinalCards> createState() => _FinalCardsState();
}

class _FinalCardsState extends State<_FinalCards> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final offer = widget.offer;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CustomerCard(offer),
          const SizedBox(height: _gutter),
          if (_expanded) _DetailedStock(offer) else _FinalStock(offer),
          const SizedBox(height: _compact),
          _EditCard(
            title: copy.merchantFinalTiming,
            action: MerchantReviewAction.timing,
            child: _FinalTiming(offer.timing, expanded: _expanded),
          ),
          const SizedBox(height: _cardSpacing),
          _EditCard(
            title: copy.merchantIngredientsTitle,
            action: null,
            child: _expanded
                ? _DetailedIngredients(offer.ingredients)
                : _FinalIngredients(offer.ingredients),
          ),
          _DetailToggle(
            expanded: _expanded,
            onPressed: () => setState(() => _expanded = !_expanded),
          ),
        ],
      ),
    );
  }
}

class _DetailToggle extends StatelessWidget {
  const new({required this.expanded, required this.onPressed});
  final bool expanded;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: _compact,
      children: [
        Text(
          copy.sellerBuyerPreview,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: _muted),
        ),
        Semantics(
          expanded: expanded,
          child: TextButton.icon(
            onPressed: onPressed,
            icon: Icon(expanded ? Icons.expand_less : Icons.expand_more),
            label: Text(expanded ? copy.sellerCollapse : copy.sellerExpand),
          ),
        ),
      ],
    );
  }
}

class _FinalStock extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final surplus = formatRupiah(offer.surplusPrice);
    final normal = formatRupiah(offer.originalPrice);
    final stock = copy.merchantFinalPackages(offer.packages);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        Text(
          '${copy.merchantFinalPrice} $surplus · '
          '${copy.merchantFinalNormal} $normal',
        ),
        Text('${copy.merchantFinalStock}: $stock'),
        Text(copy.merchantFinalRemaining(offer.packages)),
        Text(
          '${offer.category} · ${offer.contents}',
          style: const TextStyle(color: _muted),
        ),
      ],
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;
  @override
  Widget build(BuildContext context) {
    final image = _CustomerPhoto(offer);
    final summary = _CustomerSummary(offer);
    return _stackReview(context)
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: _compact,
            children: [image, summary],
          )
        : Row(
            spacing: _cardInset,
            children: [
              image,
              Expanded(child: summary),
            ],
          );
  }
}

class _CustomerSummary extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        Text(offer.name, style: Theme.of(context).textTheme.titleMedium),
        Text(merchantSubtitle(context), style: const TextStyle(color: _muted)),
        _PriceSummary(offer: offer),
      ],
    );
  }
}

class _CustomerPhoto extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return Semantics(
      image: true,
      label: offer.alternatePhoto
          ? copy.merchantOfferChocolateBread
          : copy.merchantOfferCroissant,
      child: PreviewThumbnail(
        offer.alternatePhoto ? PreviewPhoto.chocolate : PreviewPhoto.croissant,
        size: _imageSize,
      ),
    );
  }
}

class _FinalPill extends StatelessWidget {
  const new({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: PanganKitaColors.positiveSurface,
      borderRadius: _radius,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _compact,
        vertical: _lineGap,
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: PanganKitaColors.brandPrimaryStrong),
      ),
    ),
  );
}

class _EditCard extends StatelessWidget {
  const new({required this.title, required this.action, required this.child});
  final String title;
  final Widget child;
  final MerchantReviewAction? action;

  @override
  Widget build(BuildContext context) {
    final edit = context.reviewStrings.merchantFinalEdit;
    return Padding(
      padding: const EdgeInsets.only(bottom: _lineGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, action),
                style: TextButton.styleFrom(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.zero,
                  minimumSize: const Size.square(kMinInteractiveDimension),
                ),
                child: Text(edit, semanticsLabel: '$edit $title'),
              ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}

class _FinalTiming extends StatelessWidget {
  const new(this.timing, {required this.expanded});
  final bool expanded;
  final MerchantOfferTimingDraft? timing;
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final format = MaterialLocalizations.of(context);
    final data = timing;
    final pickup = _pickup(format, data);
    final storage = _storage(copy, data?.storage);
    final storeNote = data?.storeNote.trim() ?? '';
    final customerNote = data?.customerNote.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        if (expanded) ...[
          _ReviewLine(
            copy.merchantReviewStorage,
            storage ?? copy.merchantReviewMissing,
          ),
        ] else
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            minTileHeight: kMinInteractiveDimension,
            shape: const Border(
              top: BorderSide(color: PanganKitaColors.borderNeutral),
            ),
            collapsedShape: const Border(),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            title: Text(
              pickup ?? copy.merchantReviewMissing,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            subtitle: Text(storage ?? copy.merchantReviewMissing),
            children: [_TimingBounds(data)],
          ),
        if (storeNote.isNotEmpty)
          Text('${copy.merchantTimingStoreNote}: $storeNote'),
        if (customerNote.isNotEmpty)
          Text('${copy.merchantTimingAfterPickup}: $customerNote'),
      ],
    );
  }
}

class _TimingBounds extends StatelessWidget {
  const new(this.data, {this.expanded = false});
  final bool expanded;

  final MerchantOfferTimingDraft? data;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final format = MaterialLocalizations.of(context);
    final prepared = _moment(format, data?.preparedDay, data?.preparedTime);
    final limit = _moment(format, data?.limitDay, data?.limitTime);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        if (expanded) ...[
          _ReviewLine(
            copy.merchantReviewPreparation,
            prepared ?? copy.merchantReviewMissing,
          ),
          _ReviewLine(copy.sellerLimit, limit ?? copy.merchantReviewMissing),
        ] else ...[
          if (prepared != null)
            Text('${copy.merchantReviewPreparation}: $prepared'),
          if (limit != null) Text('${copy.merchantReviewConsumeBy}: $limit'),
        ],
      ],
    );
  }
}

class _FinalIngredients extends StatelessWidget {
  const new(this.answers);
  final MerchantOfferIngredientsDraft? answers;
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final contact = _contact(copy, answers);
    final ingredients = answers?.ingredients.trim() ?? '';
    final notes = answers?.specialNotes.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        _FinalPill(text: _allergens(copy, answers)),
        if (contact != null)
          Text(
            '${copy.merchantIngredientsCross}: $contact',
            style: const TextStyle(color: _muted),
          ),
        if (ingredients.isNotEmpty) Text(ingredients),
        if (notes.isNotEmpty) Text(notes),
      ],
    );
  }
}

class _FinalActions extends StatefulWidget {
  const new();

  @override
  State<_FinalActions> createState() => _FinalActionsState();
}

class _FinalActionsState extends State<_FinalActions> {
  bool _confirmed = false;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.symmetric(
        horizontal: _gutter,
        vertical: _compact,
      ),
      child: PairedActions(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _confirmed,
              onChanged: (checked) =>
                  setState(() => _confirmed = checked ?? false),
              horizontalTitleGap: _compact,
              title: I18nText(
                'Harga, stok dan informasi makanan sudah benar.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(shape: const StadiumBorder()),
              onPressed: _confirmed
                  ? () => Navigator.pop(context, MerchantReviewAction.publish)
                  : null,
              child: Text(
                copy.merchantFinalPublish,
                textAlign: TextAlign.center,
              ),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, MerchantReviewAction.save),
              child: Text(copy.merchantFinalSave, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailedStock extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final format = MaterialLocalizations.of(context);
    final qty = copy.merchantFinalRemaining(offer.packages);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: _radius,
        border: Border.all(color: PanganKitaColors.borderNeutral),
      ),
      child: Padding(
        padding: const EdgeInsets.all(_cardInset),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _lineGap,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: _compact,
              children: [Text(offer.category), Text(qty), Text(offer.contents)],
            ),
            Wrap(
              spacing: _compact,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Text(copy.sellerOriginal),
                Text(
                  formatRupiah(offer.originalPrice),
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                Text(copy.merchantFinalPrice),
                Text(
                  formatRupiah(offer.surplusPrice),
                  style: const TextStyle(color: _green),
                ),
              ],
            ),
            _TimingBounds(offer.timing, expanded: true),
            _ReviewLine(
              copy.merchantFinalPickup,
              _pickup(format, offer.timing) ?? copy.merchantReviewMissing,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewLine extends StatelessWidget {
  const new(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    final caption = Text(label, style: const TextStyle(color: _muted));
    final content = Text(
      value,
      textAlign: _stackReview(context) ? TextAlign.start : TextAlign.end,
      style: const TextStyle(fontWeight: FontWeight.w600),
    );
    if (_stackReview(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [caption, content],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _compact,
      children: [
        Expanded(child: caption),
        Expanded(flex: 2, child: content),
      ],
    );
  }
}

class _DetailedIngredients extends StatelessWidget {
  const new(this.answers);
  final MerchantOfferIngredientsDraft? answers;
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final contact = _contact(copy, answers);
    final ingredients = answers?.ingredients.trim() ?? '';
    final notes = answers?.specialNotes.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        Text(ingredients.isEmpty ? copy.merchantReviewMissing : ingredients),
        _ReviewLine(
          copy.merchantIngredientsAllergens,
          _allergens(copy, answers),
        ),
        _ReviewLine(
          copy.merchantIngredientsCross,
          contact ?? copy.merchantIngredientsCrossUnknown,
        ),
        if (notes.isNotEmpty)
          DecoratedBox(
            decoration: const BoxDecoration(
              color: Color(0xFFE1F4FD),
              borderRadius: _radius,
            ),
            child: Padding(
              padding: const EdgeInsets.all(_compact),
              child: _ReviewLine(copy.sellerHandling, notes),
            ),
          )
        else
          _ReviewLine(copy.sellerHandling, copy.sellerOptional),
        if (answers?.reviewed ?? false)
          Text(
            copy.sellerReviewed,
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}

class _FinalReviewHeader extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return Row(
      children: [
        const BackButton(),
        Expanded(
          child: Text(
            copy.merchantReviewTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, MerchantReviewAction.details),
          child: Text(copy.merchantFinalEdit),
        ),
      ],
    );
  }
}
