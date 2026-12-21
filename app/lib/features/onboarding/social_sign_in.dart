import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/onboarding/account_flow.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_account.dart';

const _providerGap = 9.0;
const _providerIconSize = 26.0;
const _facebookIconHeight = 30.0;
const _socialBorder = Color(0xFFDADBD9);
const _dividerColor = Color(0xFFE4E8EB);

/// The original three providers share the local account picker.
class SocialSignIn extends StatelessWidget {
  /// Opens a local selection. No provider credentials are requested.
  const new({this.registration = false, super.key});

  /// Carries the selected registration role through the picker.
  final bool registration;

  void _open(BuildContext context) {
    final role = AccountFlow.registrationRole(context) ?? AccountRole.buyer;
    Navigator.pushNamed<void>(
      context,
      AppRoutes.chooseAccount,
      arguments: registration ? role : null,
    ).ignore();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const _SocialDivider(),
      const SizedBox(height: 10),
      Row(
        spacing: _providerGap,
        children: [
          for (final provider in ['Facebook', 'Google', 'Apple'])
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size.fromHeight(48),
                  side: const BorderSide(color: _socialBorder, width: 1.5),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(13)),
                  ),
                ),
                onPressed: () => _open(context),
                child: Semantics(
                  label:
                      (context.i18n ??
                              lookupAppLocalizations(const Locale('id')))
                          .uiContinueWithValue(provider),
                  child: Image.asset(
                    'assets/prototype/social-${provider.toLowerCase()}.png',
                    width: _providerIconSize,
                    height: provider == 'Facebook'
                        ? _facebookIconHeight
                        : _providerIconSize,
                    excludeFromSemantics: true,
                  ),
                ),
              ),
            ),
        ],
      ),
    ],
  );
}

/// Separates the local credential form from illustrative provider buttons.
class _SocialDivider extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Stack(
      alignment: Alignment.center,
      children: [
        const Positioned.fill(
          child: Center(child: Divider(color: _dividerColor, height: 1)),
        ),
        ColoredBox(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: I18nText(
              (context.i18n ?? lookupAppLocalizations(const Locale('id')))
                  .authSocial,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: PanganKitaTheme.bodyFontFamily,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6F7886),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
