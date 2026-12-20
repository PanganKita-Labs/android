part of 'merchant_offer_review_page.dart';

const _cardInset = 14.0;
const _smallView = 360.0;
const _bigText = 1.2;
const _imageSize = 88.0;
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
            const _ReviewHeading(),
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
                          copy.sellerStepFour,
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

class _ReviewHeading extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: _compact),
    child: Row(
      children: [
        const BackButton(),
        Expanded(
          child: Text(
            context.reviewStrings.merchantReviewTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ],
    ),
  );
}

class _FinalCards extends StatelessWidget {
  const new(this.offer);
  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            copy.sellerBuyerPreview,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: _muted),
          ),
          const SizedBox(height: _compact),
          _CustomerCard(offer),
          const SizedBox(height: _gutter),
          _EditCard(
            title: copy.sellerReviewDetails,
            action: MerchantReviewAction.details,
            child: _FinalStock(offer),
          ),
          const SizedBox(height: _cardSpacing),
          _EditCard(
            title: copy.sellerReviewTime,
            action: MerchantReviewAction.timing,
            child: _FinalTiming(offer.timing),
          ),
          const SizedBox(height: _cardSpacing),
          _EditCard(
            title: copy.merchantIngredientsTitle,
            action: null,
            child: _FinalIngredients(offer.ingredients),
          ),
        ],
      ),
    );
  }
}

class _FinalStock extends StatelessWidget {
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
        _PriceSummary(offer: offer, showSavings: false),
        Text(
          copy.merchantSetupStoreName,
          style: const TextStyle(color: _muted),
        ),
        if (start != null && end != null)
          Text(
            '${copy.merchantFinalPickup} · '
            '${_clock(format, start)}–${_clock(format, end)} WIB',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _muted),
          ),
        _FinalPill(text: copy.merchantFinalRemaining(offer.packages)),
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
    decoration: const ShapeDecoration(
      color: PanganKitaColors.urgencySurface,
      shape: StadiumBorder(),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _compact,
        vertical: _lineGap,
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: PanganKitaColors.attentionText,
          fontWeight: FontWeight.bold,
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
  const new(this.timing);
  final MerchantOfferTimingDraft? timing;
  @override
  Widget build(BuildContext context) {
    final copy = context.reviewStrings;
    final format = MaterialLocalizations.of(context);
    final data = timing;
    final pickup = _pickup(format, data);
    final storage = _storage(copy, data?.storage);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        _ReviewLine(
          copy.merchantReviewStorage,
          storage ?? copy.merchantReviewMissing,
        ),
        _ReviewLine(
          copy.merchantFinalPickup,
          pickup ?? copy.merchantReviewMissing,
        ),
        _TimingBounds(data),
        if (data != null) ...[
          if (data.storeNote.trim().isNotEmpty)
            Text('${copy.merchantTimingStoreNote}: ${data.storeNote.trim()}'),
          if (data.customerNote.trim().isNotEmpty)
            Text(
              '${copy.merchantTimingAfterPickup}: ${data.customerNote.trim()}',
            ),
        ],
      ],
    );
  }
}

class _TimingBounds extends StatelessWidget {
  const new(this.data);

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
        _ReviewLine(
          copy.merchantReviewPreparation,
          prepared ?? copy.merchantReviewMissing,
        ),
        _ReviewLine(copy.sellerLimit, limit ?? copy.merchantReviewMissing),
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
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () =>
                    Navigator.pop(context, MerchantReviewAction.save),
                child: Text(
                  copy.merchantOfferSaveDraft,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
