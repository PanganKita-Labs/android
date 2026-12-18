import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const double _gutter = PanganKitaSpacing.md;
const double _gap = PanganKitaSpacing.sm;
const double _sectionGap = PanganKitaSpacing.lg;
const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _illustrationSize = 96.0;
const _illustrationIconSize = 44.0;
const _unknown = 'Belum tersedia';

/// Shows food-information fields for the selected customer product example.
///
/// Only the existing sample identity and pickup time are shown. This preview
/// never infers ingredients, allergens, storage guidance, or a consumption
/// limit.
class FoodInformationPage extends StatelessWidget {
  /// Displays [food] without fetching or changing any listing or order.
  const new({required this.food, super.key});

  /// The local product fixture that opened this page.
  final DemoFood food;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          const _FoodInformationHeader(),
          const Divider(color: PanganKitaColors.borderNeutral, height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: _gutter)
                  .copyWith(top: _gutter, bottom: _sectionGap),
              children: [_FoodInformationContent(food: food)],
            ),
          ),
        ],
      ),
    ),
  );
}

class _FoodInformationHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: _gutter, horizontal: _gap),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BackButton(color: _ink),
        const SizedBox(width: _gap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _FoodHeading(label: 'Informasi makanan'),
              I18nText(
                'Detail bahan, penyimpanan & penanganan',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: _muted),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _FoodInformationContent extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _FoodIdentity(food: food),
      const SizedBox(height: _gutter),
      const _ConsumptionLimit(),
      const SizedBox(height: _gutter),
      const _FoodInfoRow(icon: Icons.bakery_dining_outlined, label: 'Dibuat'),
      const SizedBox(height: _gap),
      _FoodInfoRow(
        icon: Icons.shopping_bag_outlined,
        label: 'Jadwal pengambilan contoh',
        value: food.pickupTime,
      ),
      const SizedBox(height: _sectionGap),
      const _StorageInformation(),
      const SizedBox(height: _sectionGap),
      const _IngredientsInformation(),
      const SizedBox(height: _gutter),
      const I18nText(
        'Pratinjau offline · data toko tidak terhubung',
        style: TextStyle(color: _muted),
      ),
      const SizedBox(height: _gap),
      OutlinedButton.icon(
        onPressed: () => Navigator.pushNamed<void>(
          context,
          AppRoutes.merchantChat,
          arguments: (food: food, message: null),
        ).ignore(),
        icon: const Icon(Icons.chat_bubble_outline),
        label: const I18nText('Tanyakan ke toko (contoh)'),
      ),
    ],
  );
}

class _FoodIdentity extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const SizedBox.square(
        dimension: _illustrationSize,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: PanganKitaColors.informationSurface,
            borderRadius: BorderRadius.all(
              Radius.circular(PanganKitaRadii.control),
            ),
          ),
          child: Icon(
            Icons.restaurant_outlined,
            color: _green,
            size: _illustrationIconSize,
          ),
        ),
      ),
      const SizedBox(width: _gutter),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.title,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: _ink),
            ),
            I18nText(food.merchant, style: const TextStyle(color: _muted)),
            const I18nText('Produk contoh', style: TextStyle(color: _green)),
          ],
        ),
      ),
    ],
  );
}

class _ConsumptionLimit extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: PanganKitaColors.positiveSurface,
      border: Border.all(color: _green),
      borderRadius: const BorderRadius.all(
        Radius.circular(PanganKitaRadii.control),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(_gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const I18nText(
            'Batas konsumsi dari toko',
            style: TextStyle(color: _green),
          ),
          const SizedBox(height: PanganKitaSpacing.xs),
          I18nText(
            _unknown,
            style: Theme.of(context).textTheme.headlineLarge
                ?.copyWith(color: _green),
          ),
          const SizedBox(height: PanganKitaSpacing.xs),
          const I18nText(
            'Pratinjau ini tidak memuat batas konsumsi dari toko.',
            style: TextStyle(color: _green),
          ),
        ],
      ),
    ),
  );
}

class _StorageInformation extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const _FoodSection(
    title: 'Penyimpanan & penanganan',
    children: [
      _FoodInfoRow(icon: Icons.storefront_outlined, label: 'Di toko'),
      Divider(color: PanganKitaColors.borderNeutral),
      _FoodInfoRow(icon: Icons.ac_unit, label: 'Setelah diambil'),
    ],
  );
}

class _IngredientsInformation extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const _FoodSection(
    title: 'Bahan & Alergen',
    children: [
      _FoodInfoRow(icon: Icons.restaurant_menu, label: 'Bahan utama'),
      SizedBox(height: _gap),
      _AllergenNotice(),
    ],
  );
}

class _AllergenNotice extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      color: PanganKitaColors.urgencySurface,
      borderRadius: BorderRadius.all(Radius.circular(PanganKitaRadii.control)),
    ),
    child: Padding(
      padding: EdgeInsets.all(_gap),
      child: _FoodInfoRow(
        icon: Icons.warning_amber_rounded,
        label: 'Alergen dan kontak silang belum diketahui',
        value: 'Tidak ada data bukan berarti bebas alergen.',
        color: PanganKitaColors.attentionText,
      ),
    ),
  );
}

class _FoodSection extends StatelessWidget {
  const new({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _FoodHeading(label: title),
      const SizedBox(height: _gap),
      Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(_gutter),
          child: Column(children: children),
        ),
      ),
    ],
  );
}

class _FoodHeading extends StatelessWidget {
  const new({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: I18nText(
      label,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(color: _ink),
    ),
  );
}

class _FoodInfoRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    this.value = _unknown,
    this.color = _ink,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: _green),
      const SizedBox(width: _gap),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              label,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: color),
            ),
            I18nText(value, style: TextStyle(color: color)),
          ],
        ),
      ),
    ],
  );
}
