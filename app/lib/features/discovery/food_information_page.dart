import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/offer_price.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/market_fixtures.dart';
import 'package:pangankita/shared/models/mock_listing.dart';

const _photoSide = 76.0;
const _factGap = 4.0;
const _warningGap = 5.0;
const _iconSize = 17.0;

/// Store-supplied food details. The allergen warning stays above handling data.
class FoodInformationPage extends StatelessWidget {
  /// Opens the information for the selected listing.
  const new({required this.food, super.key});

  /// Product being considered.
  final DemoFood food;

  void _ask(BuildContext context) => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantChat,
    arguments: (
      food: food,
      message: translateDisplayText(
        context,
        food.id == 'croissant'
            ? 'Apakah croissant ini dibuat di area yang '
                  'juga digunakan untuk mengolah kacang?'
            : 'Apakah produk ini dibuat di area yang '
                  'juga digunakan untuk mengolah kacang?',
      ),
    ),
  ).ignore();

  @override
  Widget build(BuildContext context) {
    final item =
        DemoSession.maybeOf(context)?.listingFor(food.id) ??
        MarketFixtures.inventory()[food.id] ??
        MarketFixtures.details(food);
    final title = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(title: const I18nText('Informasi makanan')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 22),
          children: [
            _Summary(food: food),
            const SizedBox(height: 14),
            _Allergens(item: item),
            const SizedBox(height: 16),
            I18nText('Informasi dari toko', style: title),
            const SizedBox(height: 12),
            _Fact(Icons.soup_kitchen_outlined, 'Dibuat', item.made),
            _Fact(Icons.calendar_today_outlined, 'Pengambilan', item.pickup),
            _Fact(Icons.schedule, 'Batas konsumsi', item.limit),
            if (food.id == 'croissant')
              const I18nText(
                'Jika tetap didinginkan sesuai petunjuk toko.',
                style: TextStyle(color: Colors.black54),
              ),
            const SizedBox(height: 16),
            I18nText('Bahan utama', style: title),
            const SizedBox(height: 8),
            I18nText(item.ingredients),
            const SizedBox(height: 16),
            I18nText('Penyimpanan & penanganan', style: title),
            const SizedBox(height: 10),
            _Storage(item: item),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () => _ask(context),
              icon: const Icon(Icons.chat_bubble_outline),
              label: const I18nText('Tanya Toko'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: SizedBox.square(
          dimension: _photoSide,
          child: Image.asset(food.image, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          spacing: _factGap,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text('${food.merchant} · Medan'),
            OfferPrice(food: food, showSavings: true),
          ],
        ),
      ),
    ],
  );
}

class _Allergens extends StatelessWidget {
  const new({required this.item});
  final MockListing item;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: const BoxDecoration(
      color: PanganKitaColors.urgencySurface,
      borderRadius: BorderRadius.all(Radius.circular(14)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _warningGap,
      children: [
        Text(
          "${translateDisplayText(context, 'Alergen')} · "
          '${translateDisplayText(context, item.allergens)}',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        I18nText(item.contact),
      ],
    ),
  );
}

class _Storage extends StatelessWidget {
  const new({required this.item});
  final MockListing item;
  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Fact(Icons.storefront, 'Di toko', item.storage),
          const Divider(),
          _Fact(Icons.ac_unit, 'Setelah diambil', item.handling, stack: true),
          if (item.note.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFE0F5FF),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.ac_unit, size: 16),
                  const SizedBox(width: 6),
                  Expanded(child: I18nText(item.note)),
                ],
              ),
            ),
        ],
      ),
    ),
  );
}

class _Fact extends StatelessWidget {
  const new(this.icon, this.label, this.value, {this.stack = false});
  final IconData icon;
  final String label;
  final String value;
  final bool stack;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: _iconSize, color: PanganKitaColors.brandPrimary),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: _factGap,
            children: [
              I18nText(
                label,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (stack) I18nText(value),
            ],
          ),
        ),
        if (!stack)
          Flexible(flex: 2, child: I18nText(value, textAlign: TextAlign.end)),
      ],
    ),
  );
}
