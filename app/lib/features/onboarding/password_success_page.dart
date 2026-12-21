import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';

const _successTopFraction = .19;

/// Confirmation for the simulated password recovery flow.
///
/// No password is updated or stored; the action returns to demo login.
class PasswordSuccessPage extends StatelessWidget {
  /// Creates the confirmation screen.
  const new({super.key});

  void _signOut(BuildContext context) {
    DemoSession.read(context)?.account.signOut();
    Navigator.pushNamedAndRemoveUntil<void>(
      context,
      AppRoutes.login,
      (_) => false,
    ).ignore();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(30).copyWith(
          top: MediaQuery.sizeOf(context).height * _successTopFraction,
        ),
        children: [
          const Icon(
            Icons.verified,
            size: 134,
            color: PanganKitaColors.brandPrimary,
          ),
          const SizedBox(height: 21),
          const I18nText(
            'Password Berhasil Diperbarui!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: PanganKitaTheme.emphasisFontFamily,
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
          ),
          const I18nText(
            'Silakan masuk kembali menggunakan\npassword baru.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 19.5),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => _signOut(context),
            child: const I18nText('Kembali ke Login'),
          ),
        ],
      ),
    ),
  );
}
