import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/offer_price.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/copy_text.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const _summaryGap = 10.0;

/// Shares a selected product in a local conversation or via the clipboard.
class ShareProductPage extends StatelessWidget {
  /// Uses the same immutable listing as product detail.
  const new({required this.food, super.key});

  /// The selected product.
  final DemoFood food;

  String _description(BuildContext context) =>
      '${food.title} — ${food.merchant}\n${food.pickupAddress}\n'
      '${food.price} · ${translateDisplayText(context, 'Ambil hingga')} '
      '${food.pickupTime} WIB';

  bool _sharingOwnListing(BuildContext context) {
    final session = DemoSession.maybeOf(context);
    return session != null &&
        session.account.isMerchant &&
        session.listings.any((item) => item.food.id == food.id);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const I18nText('Bagikan produk')),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            child: AspectRatio(
              aspectRatio: 2,
              child: Image.asset(food.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          _ShareSummary(food: food),
          if (!_sharingOwnListing(context))
            ListTile(
              leading: const _ShareIcon(Icons.chat_outlined),
              title: const I18nText('Bagikan di chat'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed<void>(
                context,
                AppRoutes.merchantChat,
                arguments: (food: food, message: _description(context)),
              ).ignore(),
            ),
          ListTile(
            leading: const _ShareIcon(Icons.copy_outlined),
            title: const I18nText('Salin informasi produk'),
            onTap: () => copyText(
              context,
              _description(context),
              'Informasi produk disalin.',
            ).ignore(),
          ),
        ],
      ),
    ),
  );
}

class _ShareIcon extends StatelessWidget {
  const new(this.icon);
  final IconData icon;
  @override
  Widget build(BuildContext context) => CircleAvatar(
    backgroundColor: PanganKitaColors.savingsSurface,
    child: Icon(icon, color: PanganKitaColors.brandPrimary),
  );
}

class _ShareSummary extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _summaryGap,
        children: [
          I18nText(food.title, style: Theme.of(context).textTheme.titleLarge),
          Text('${food.merchant} · ${food.pickupAddress}'),
          OfferPrice(food: food, showSavings: true),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              const I18nText('Ambil hingga'),
              Text('${food.pickupTime} WIB'),
            ],
          ),
        ],
      ),
    ),
  );
}
