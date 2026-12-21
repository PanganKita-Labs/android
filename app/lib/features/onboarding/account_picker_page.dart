import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/onboarding/account_flow.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/account_app_bar.dart';
import 'package:pangankita/shared/models/demo_account.dart';

const Color _ink = PanganKitaColors.inkCool;

/// Local social-account chooser, shared by all three provider buttons.
class AccountPickerPage extends StatelessWidget {
  /// Presents two fixed labels. No OAuth or credential entry occurs.
  const new({super.key});

  void _select(BuildContext context, ProfileDetails profile) {
    final role = AccountFlow.registrationRole(context);
    if (role == null) {
      unawaited(AccountFlow.signIn(context, profile.email));
      return;
    }
    final registration = (
      role: role,
      email: profile.email,
      name: role == AccountRole.buyer ? profile.name : '',
    );
    Navigator.pushNamed<void>(
      context,
      AppRoutes.verify,
      arguments: registration,
    ).ignore();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AccountAppBar('Masuk'),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 56, 20, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    I18nText(
                      'Pilih akun',
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(color: _ink, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const I18nText('Pilih akun untuk melanjutkan.'),
                    const SizedBox(height: 28),
                    _ProfileList(
                      profiles: DemoAccount.providers,
                      onSelected: (profile) => _select(context, profile),
                    ),
                  ],
                ),
              ),
            ),
            const SliverFillRemaining(
              hasScrollBody: false,
              child: _ReturnToLogin(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReturnToLogin extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.bottomCenter,
    child: Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 22),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: const StadiumBorder(),
          minimumSize: const Size.fromHeight(54),
        ),
        onPressed: () => Navigator.pop(context),
        child: const I18nText('Kembali ke pilihan masuk'),
      ),
    ),
  );
}

class _ProfileChoice extends StatelessWidget {
  const new({required this.profile, required this.onTap});
  final ProfileDetails profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: const CircleAvatar(
      backgroundColor: PanganKitaColors.savingsSurface,
      child: Icon(Icons.person_outline, color: PanganKitaColors.brandPrimary),
    ),
    title: Text(
      profile.name,
      style: const TextStyle(fontWeight: FontWeight.bold, color: _ink),
    ),
    subtitle: Text(profile.email),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}

class _ProfileList extends StatelessWidget {
  const new({required this.profiles, required this.onSelected});
  final Iterable<ProfileDetails> profiles;
  final ValueChanged<ProfileDetails> onSelected;

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        for (final (index, profile) in profiles.indexed) ...[
          if (index > 0)
            const Divider(
              height: 1,
              indent: 16,
              endIndent: 16,
              color: PanganKitaColors.borderNeutral,
            ),
          _ProfileChoice(profile: profile, onTap: () => onSelected(profile)),
        ],
      ],
    ),
  );
}
