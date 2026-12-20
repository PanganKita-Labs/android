part of 'merchant_offer_review_page.dart';

const _cardInset = 14.0;
const _smallView = 360.0;
const _bigText = 1.2;
const _imageSize = 88.0;
const _cardSpacing = 12.0;
const _publishFlex = 3;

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
            MerchantModeHeader(title: copy.merchantReviewTitle),
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: _gutter),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: _gutter),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: _compact,
                      children: [
                        const MerchantOfferProgress(MerchantOfferStep.review),
                        Text(
                          copy.merchantFinalStep,
                          style: const TextStyle(color: _muted),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    height: 24,
                    thickness: 1,
                    color: PanganKitaColors.borderNeutral,
                  ),
                  _FinalCards(offer),
                ],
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
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final offer = widget.offer;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _DetailToggle(
            expanded: _expanded,
            onPressed: () => setState(() => _expanded = !_expanded),
          ),
          _CustomerCard(offer),
          const SizedBox(height: _gutter),
          _EditCard(
            title: copy.merchantFinalDetails,
            action: MerchantReviewAction.details,
            child: _expanded ? _DetailedStock(offer) : _FinalStock(offer),
          ),
          const SizedBox(height: _cardSpacing),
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
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: _radius,
        boxShadow: [
          BoxShadow(
            color: Color(0x17000000),
            offset: Offset(0, 3),
            blurRadius: 9,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(_cardInset),
        child: _stackReview(context)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: _compact,
                children: [image, summary],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: _cardInset,
                children: [
                  image,
                  Expanded(child: summary),
                ],
              ),
      ),
    );
  }
}

class _CustomerSummary extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final timing = offer.timing;
    final start = timing?.pickupStart;
    final end = timing?.pickupEnd;
    final format = MaterialLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        Text(offer.name, style: Theme.of(context).textTheme.titleMedium),
        Text(
          copy.merchantSetupStoreName,
          style: const TextStyle(color: _muted),
        ),
        _PriceSummary(offer: offer, showSavings: false),
        if (start != null && end != null)
          Text(
            '${copy.merchantFinalPickup} · '
            '${_clock(format, start)}–${_clock(format, end)} WIB',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _muted),
          ),
        _FinalPill(
          text: copy.merchantFinalRemaining(offer.packages),
          stock: true,
        ),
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
    final savings = _discount(offer);
    final photo = Semantics(
      image: true,
      label: offer.alternatePhoto
          ? copy.merchantOfferChocolateBread
          : copy.merchantOfferCroissant,
      child: PreviewThumbnail(
        offer.alternatePhoto ? PreviewPhoto.chocolate : PreviewPhoto.croissant,
        size: _imageSize,
      ),
    );
    if (savings == 0) return photo;
    final badge = DecoratedBox(
      decoration: const BoxDecoration(
        color: PanganKitaColors.attentionText,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(PanganKitaRadii.control),
          bottomRight: Radius.circular(PanganKitaSpacing.sm),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: _compact,
          vertical: _lineGap,
        ),
        child: Text(
          copy.merchantOfferSavings(savings),
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ),
    );
    if (_stackReview(context)) {
      return Wrap(
        spacing: _compact,
        runSpacing: _lineGap,
        children: [photo, badge],
      );
    }
    return Stack(children: [photo, badge]);
  }
}

class _FinalPill extends StatelessWidget {
  const new({required this.text, this.stock = false});
  final String text;
  final bool stock;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: stock
          ? PanganKitaColors.urgencySurface
          : PanganKitaColors.positiveSurface,
      borderRadius: _radius,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _compact,
        vertical: _lineGap,
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: stock
              ? PanganKitaColors.attentionText
              : PanganKitaColors.brandPrimaryStrong,
        ),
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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: _radius,
        border: Border.all(color: PanganKitaColors.borderNeutral),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _cardInset)
            .copyWith(bottom: _cardSpacing),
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
          _ReviewLine(
            copy.merchantFinalPickup,
            pickup ?? copy.merchantReviewMissing,
          ),
          _TimingBounds(data, expanded: true),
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

class _FinalActions extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return ColoredBox(
      color: Colors.white,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.symmetric(
          horizontal: _gutter,
          vertical: _compact,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: _compact,
          children: [
            Text(
              copy.merchantFinalUnavailable,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: _muted),
            ),
            const _ReviewButtons(),
          ],
        ),
      ),
    );
  }
}

class _ReviewButtons extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final style = Theme.of(context).textTheme.titleMedium;
    final save = OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        side: const BorderSide(color: _green),
        textStyle: style,
        padding: const EdgeInsets.symmetric(horizontal: _compact),
      ),
      onPressed: () => Navigator.pop(context, MerchantReviewAction.save),
      child: Text(copy.merchantFinalSave, textAlign: TextAlign.center),
    );
    final publish = FilledButton(
      style: FilledButton.styleFrom(
        shape: const StadiumBorder(),
        textStyle: style,
        padding: const EdgeInsets.symmetric(horizontal: _compact),
        disabledBackgroundColor: const Color(0xFF466654),
        disabledForegroundColor: Colors.white,
      ),
      onPressed: null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: _lineGap,
        children: [
          const Icon(Icons.lock_outline, size: _gutter),
          Flexible(
            child: Text(copy.merchantFinalPublish, textAlign: TextAlign.center),
          ),
        ],
      ),
    );

    if (_stackReview(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _compact,
        children: [save, publish],
      );
    }
    return Row(
      spacing: _compact,
      children: [
        Expanded(flex: 2, child: save),
        Expanded(flex: _publishFlex, child: publish),
      ],
    );
  }
}

class _DetailedStock extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _lineGap,
      children: [
        _ReviewLine(copy.merchantOfferCategory, offer.category),
        _ReviewLine(copy.merchantOfferContents, offer.contents),
        _ReviewLine(
          copy.merchantFinalStock,
          copy.merchantFinalPackages(offer.packages),
        ),
        _ReviewLine(copy.sellerOriginal, formatRupiah(offer.originalPrice)),
        _ReviewLine(copy.merchantFinalPrice, formatRupiah(offer.surplusPrice)),
      ],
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
        Expanded(child: content),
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
        _ReviewLine(
          copy.merchantIngredientsMain,
          ingredients.isEmpty ? copy.merchantReviewMissing : ingredients,
        ),
        _ReviewLine(
          copy.merchantIngredientsAllergens,
          _allergens(copy, answers),
        ),
        _ReviewLine(
          copy.merchantIngredientsCross,
          contact ?? copy.merchantReviewMissing,
        ),
        _ReviewLine(
          copy.sellerHandling,
          notes.isEmpty ? copy.merchantReviewMissing : notes,
        ),
        if (answers?.reviewed ?? false)
          Text(
            copy.sellerReviewed,
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}
