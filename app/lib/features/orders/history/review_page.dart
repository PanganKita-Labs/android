import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

const Color _ink = PanganKitaColors.inkDeep;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _photoSize = 72.0;
const _photoRadius = 12.0;
const _cardRadius = 16.0;
const _maxReviewLength = 500;
const _reviewTextMaxLines = 3;
const _starCount = 5;
const _starSize = 38.0;
const _tagGap = 8.0;
const _tagRunGap = 6.0;
const _tagIconSize = 18.0;
const _tagColumns = 2;
const _tagRadius = 12.0;
const _tagMinHeight = 48.0;
const _merchantRadius = 24.0;

/// Collects a rating, feedback and optional local image for a pickup.
class ReviewPage extends StatefulWidget {
  /// Creates a review form for [food] and [quantity].
  ///
  /// The example quantity identifies the displayed pickup context; rating,
  /// tags, and name visibility stay in the app session.
  const new({
    required this.food,
    required this.quantity,
    this.order,
    super.key,
  });

  /// Example product to describe.
  final DemoFood food;

  /// Example quantity.
  final int quantity;

  /// Specific completed order being reviewed.
  final MockOrder? order;

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

/// Owns the example rating, selected tags, and name-visibility choice.
///
/// Only the purchaser may post a review on a completed local order.
class _ReviewPageState extends State<ReviewPage> {
  int _rating = 0;
  Set<String> _tags = {};
  bool _showName = true;
  bool _photo = false;
  String _comment = '';
  void _toggleTag(String label) => setState(() {
    _tags = _tags.contains(label)
        ? _tags.difference(<String>{label})
        : <String>{..._tags, label};
  });
  void _submit() {
    if (ModalRoute.isCurrentOf(context) != true || _rating == 0) return;
    final session = DemoSession.read(context);
    final order = widget.order ?? session?.orderFor(widget.food);
    if (session == null || order == null || session.reviewed(order.id)) return;
    final text = [
      ..._tags.map((key) => translateDisplayText(context, key)),
      _comment.trim(),
    ].where((item) => item.isNotEmpty).join(' · ');
    session.review(
      widget.food,
      _rating,
      text,
      anonymous: !_showName,
      photo: _photo ? widget.food.image : null,
      orderId: order.id,
    );
    if (!session.reviewed(order.id)) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: I18nText('Ulasan terkirim')));
    Navigator.maybePop(context).ignore();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    appBar: AppBar(
      leading: const BackButton(),
      title: const I18nText('Beri Ulasan'),
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          _ReviewProduct(
            food: widget.food,
            quantity: widget.quantity,
            order: widget.order,
          ),
          const SizedBox(height: 20),
          I18nText(
            'Bagaimana makananmu?',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: _ink),
          ),
          const SizedBox(height: 8),
          _RatingPicker(
            rating: _rating,
            onSelected: (rating) => setState(() => _rating = rating),
          ),
          const SizedBox(height: 12),
          _TagPicker(selected: _tags, onToggled: _toggleTag),
          const SizedBox(height: 18),
          _ReviewNarrativeInput(onChanged: (text) => _comment = text),
          const SizedBox(height: 6),
          _PhotoPicker(
            image: _photo ? widget.food.image : null,
            onPressed: () => setState(() => _photo = !_photo),
          ),
          _ReviewDisplayName(
            value: _showName,
            onChanged: (value) => setState(() => _showName = value ?? false),
          ),
          const SizedBox(height: 8),
          _ReviewSubmitButton(onPressed: _rating > 0 ? _submit : null),
        ],
      ),
    ),
  );
}

/// Toggles the packaged image without accessing the device gallery.
class _PhotoPicker extends StatelessWidget {
  const new({required this.image, required this.onPressed});
  final String? image;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      I18nText(
        'Tambah foto (opsional)',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      if (image case final path?)
        SizedBox.square(
          dimension: _photoSize,
          child: Image.asset(path, fit: BoxFit.cover),
        ),
      OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          image == null ? Icons.add_a_photo_outlined : Icons.delete_outline,
        ),
        label: I18nText(image == null ? 'Tambah foto' : 'Hapus foto'),
      ),
    ],
  );
}

/// Reports the chosen local star rating to its parent.
class _RatingPicker extends StatelessWidget {
  const new({required this.rating, required this.onSelected});

  final int rating;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: [
          for (var star = 1; star <= _starCount; star++)
            Expanded(
              child: IconButton(
                tooltip: translateDisplayText(
                  context,
                  'Beri rating $star bintang',
                ),
                onPressed: () => onSelected(star),
                icon: Icon(
                  star <= rating ? Icons.star : Icons.star_border,
                  color: PanganKitaColors.brandAccent,
                  size: _starSize,
                ),
              ),
            ),
        ],
      ),
      if (rating > 0)
        Chip(
          label: Text(
            '$rating ${translateDisplayText(context, 'dari')} '
            '$_starCount ${translateDisplayText(context, 'bintang')}',
          ),
          backgroundColor: const Color(0xFFFFF0DF),
        ),
    ],
  );
}

/// Displays selectable example review tags.
class _TagPicker extends StatelessWidget {
  const new({required this.selected, required this.onToggled});

  final Set<String> selected;
  final ValueChanged<String> onToggled;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Wrap(
      spacing: _tagGap,
      runSpacing: _tagRunGap,
      children: [
        for (final (:label, :icon) in [
          (label: 'Rasa enak', icon: Icons.restaurant_outlined),
          (label: 'Porsi pas', icon: Icons.inventory_2_outlined),
          (label: 'Kemasan rapi', icon: Icons.widgets_outlined),
          (label: 'Toko ramah', icon: Icons.sentiment_satisfied_outlined),
        ])
          SizedBox(
            width: (constraints.maxWidth - _tagGap) / _tagColumns,
            child: Semantics(
              selected: selected.contains(label),
              child: OutlinedButton.icon(
                key: ValueKey('review-tag-$label'),
                onPressed: () => onToggled(label),
                icon: Icon(icon, size: _tagIconSize),
                label: I18nText(label),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(_tagMinHeight),
                  alignment: Alignment.centerLeft,
                  foregroundColor: _green,
                  backgroundColor: selected.contains(label)
                      ? PanganKitaColors.positiveSurface
                      : Colors.white,
                  side: BorderSide(
                    color: selected.contains(label)
                        ? _green
                        : PanganKitaColors.borderNeutral,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(_tagRadius)),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Collects optional review text without saving it.
class _ReviewNarrativeInput extends StatelessWidget {
  const new({required this.onChanged});
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      I18nText(
        'Ceritakan pengalamanmu',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      TextField(
        onChanged: onChanged,
        maxLines: _reviewTextMaxLines,
        maxLength: _maxReviewLength,
        decoration: InputDecoration(
          hintText: translateDisplayText(
            context,
            'Bagaimana rasa makanan dan pengalaman pengambilanmu?',
          ),
        ),
      ),
    ],
  );
}

/// Toggles the local name-visibility preview.
class _ReviewDisplayName extends StatelessWidget {
  const new({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) => CheckboxListTile(
    value: value,
    onChanged: onChanged,
    title: const I18nText('Tampilkan nama saya'),

    controlAffinity: ListTileControlAffinity.leading,
    contentPadding: EdgeInsets.zero,
  );
}

/// Offers submission once the buyer selects a rating.
class _ReviewSubmitButton extends StatelessWidget {
  const new({required this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
    onPressed: onPressed,
    icon: const Icon(Icons.send_outlined),
    label: const I18nText('Kirim Ulasan'),
  );
}

/// Displays merchant context for the example review.
class _ReviewMerchant extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        radius: _merchantRadius,
        backgroundImage: AssetImage(food.image),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.merchant,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            I18nText(food.pickupAddress),
          ],
        ),
      ),
    ],
  );
}

/// Shows the product and quantity associated with the preview.
class _ReviewFood extends StatelessWidget {
  const new({required this.line});
  final MockLine line;
  DemoFood get food => line.food;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(_photoRadius)),
        child: SizedBox.square(
          dimension: _photoSize,
          child: Image.asset(food.image, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            I18nText('${line.quantity} × ${formatRupiah(line.unitPrice)}'),
          ],
        ),
      ),
    ],
  );
}

/// Groups fixture product identity and pickup context.
class _ReviewProduct extends StatelessWidget {
  const new({required this.food, required this.quantity, required this.order});
  final MockOrder? order;

  final DemoFood food;
  final int quantity;

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(_cardRadius)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          _ReviewMerchant(food: food),
          const SizedBox(height: 12),
          for (final line
              in order?.lines ??
                  [
                    MockLine(
                      food: food,
                      quantity: quantity,
                      unitPrice: food.priceRupiah,
                    ),
                  ])
            _ReviewFood(line: line),
        ],
      ),
    ),
  );
}
