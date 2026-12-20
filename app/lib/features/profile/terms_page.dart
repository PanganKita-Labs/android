import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';

const _sectionIconSize = 20.0;
const Color _ink = PanganKitaColors.inkDeep;

/// Information about the current demo while official terms await approval.
class TermsPage extends StatelessWidget {
  /// Creates the terms preview opened from Settings.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final labels = context.i18n ?? lookupAppLocalizations(const Locale('id'));
    return Scaffold(
      backgroundColor: PanganKitaColors.surfaceWarm,
      appBar: AppBar(title: const I18nText('Syarat & Ketentuan')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: [
            _TermsNotice(labels.termsDemo),
            const SizedBox(height: 20),
            _TermsSection(
              icon: Icons.person,
              title: labels.uiAccount,
              description: labels.termsAccount,
            ),
            const Divider(height: 32),
            _TermsSection(
              icon: Icons.shopping_bag,
              title: labels.uiProductsAndOrders,
              description: labels.termsFood,
            ),
            const Divider(height: 32),
            _TermsSection(
              icon: Icons.payments,
              title: labels.uiPaymentAndPickup,
              description: labels.termsPayment,
            ),
          ],
        ),
      ),
    );
  }
}

/// Displays a labeled section of reference-only terms content.
class _TermsSection extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(
            icon,
            color: PanganKitaColors.brandPrimaryStrong,
            size: _sectionIconSize,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: _ink, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Text(description, style: Theme.of(context).textTheme.bodyLarge),
    ],
  );
}

class _TermsNotice extends StatelessWidget {
  const new(this.message);
  final String message;
  @override
  Widget build(BuildContext context) => Card(
    color: PanganKitaColors.informationSurface,
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info,
            color: Colors.blueGrey,
            size: _sectionIconSize,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      ),
    ),
  );
}
