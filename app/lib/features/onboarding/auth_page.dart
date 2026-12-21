import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/onboarding/account_flow.dart';
import 'package:pangankita/features/onboarding/auth_field.dart';
import 'package:pangankita/features/onboarding/auth_validation.dart';
import 'package:pangankita/features/onboarding/social_sign_in.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_account.dart';

const _loginTop = 70.0;
const _formTop = 16.0;
const _fieldGap = 11.0;
AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Distinguishes login, registration, and password replacement previews.
enum _AuthMode {
  login,
  register,
  password;

  String title(AppLocalizations labels) => switch (this) {
    login => labels.authWelcome,
    register => labels.authCreate,
    password => labels.authReset,
  };
  String submitLabel(AppLocalizations labels) => switch (this) {
    login => labels.uiSignIn,
    register => labels.uiSignUp,
    password => labels.authFinish,
  };
}

/// Reference sign-in, registration, and replacement-password screens.
class AuthPage extends StatelessWidget {
  /// Creates the sign-in screen.
  const new login({super.key}) : _mode = _AuthMode.login;

  /// Creates the registration screen.
  const new register({super.key}) : _mode = _AuthMode.register;

  /// Creates the local replacement-password screen.
  const new password({super.key}) : _mode = _AuthMode.password;

  final _AuthMode _mode;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(
                top: _mode == _AuthMode.login ? _loginTop : _formTop,
                bottom: _formTop,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_mode != _AuthMode.login)
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: BackButton(),
                    ),
                  const SizedBox(height: 20),
                  _AuthHeading(mode: _mode),
                  const SizedBox(height: 16),
                  _AuthForm(mode: _mode),
                  if (_mode != _AuthMode.password) ...[
                    const SizedBox(height: 14),
                    SocialSignIn(registration: _mode == _AuthMode.register),
                    const Spacer(),
                    const SizedBox(height: 12),
                    _AuthFooter(register: _mode == _AuthMode.register),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Displays the title and supporting text for the selected auth mode.
class _AuthHeading extends StatelessWidget {
  const new({required this.mode});
  final _AuthMode mode;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        mode.title(_labels(context)),
        style: const TextStyle(
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontSize: 24,
          height: 1.18,
          fontWeight: FontWeight.w700,
          letterSpacing: -.55,
        ),
      ),
    ],
  );
}

/// Shows the local route linking related authentication previews.
class _AuthFooter extends StatelessWidget {
  const new({required this.register});
  final bool register;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      I18nText(register ? 'Sudah punya akun?' : 'Belum punya akun?'),
      TextButton(
        onPressed: () => Navigator.pushReplacementNamed(
          context,
          register ? AppRoutes.login : AppRoutes.register,
        ),
        child: I18nText(register ? 'Masuk' : 'Daftar'),
      ),
    ],
  );
}

/// Builds the selected credential form without server authentication.
class _AuthForm extends StatefulWidget {
  const new({required this.mode});
  final _AuthMode mode;

  @override
  State<_AuthForm> createState() => _AuthFormState();
}

/// Owns temporary credentials and inline validation feedback.
///
/// Form submission only navigates among demonstration routes.
class _AuthFormState extends State<_AuthForm> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool get _login => widget.mode == _AuthMode.login;
  bool get _register => widget.mode == _AuthMode.register;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  /// Validates the confirmation field against the entered password.
  ///
  /// Returns an error for null, empty, or differing [value]; otherwise
  /// returns `null`.
  String? _confirmation(String? value) {
    if (value == null || value.isEmpty) {
      return _labels(context).uiThisFieldIsRequired;
    }
    return value == _password.text ? null : _labels(context).authMismatch;
  }

  String? _validateEmail(String? value) {
    final error = AuthValidation.email(value);
    if (error != null || !_register || value == null) return error;
    final account = DemoSession.read(context)?.account;
    return (account?.emailInUse(value, registration: true) ?? false)
        ? 'Email sudah digunakan.'
        : null;
  }

  /// Clears both password fields before local navigation.
  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    _password.clear();
    _confirm.clear();
    if (_login) {
      await AccountFlow.signIn(context, _email.text);
    } else if (_register) {
      final details = (
        name: _name.text.trim(),
        email: _email.text.trim(),
        role: AccountFlow.registrationRole(context) ?? AccountRole.buyer,
      );
      await Navigator.pushNamed<void>(
        context,
        AppRoutes.verify,
        arguments: details,
      );
    } else {
      await Navigator.pushNamed<void>(context, AppRoutes.success);
    }
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _form,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _fieldGap,
      children: [
        if (_register)
          AuthField(
            label: AccountFlow.registrationRole(context) == AccountRole.merchant
                ? translateDisplayText(context, 'Nama toko')
                : _labels(context).uiFullName,
            controller: _name,
            validator: AuthValidation.requiredValue,
          ),
        if (widget.mode != _AuthMode.password)
          AuthField(
            label: _labels(context).uiEmail,
            email: true,
            controller: _email,
            validator: _validateEmail,
          ),
        AuthField(
          label: widget.mode == _AuthMode.password
              ? _labels(context).authNew
              : _labels(context).authPassword,
          helper: _login ? null : _labels(context).authRule,
          controller: _password,
          password: true,
          validator: _login
              ? AuthValidation.requiredValue
              : AuthValidation.password,
        ),
        if (!_login)
          AuthField(
            label: _labels(context).authConfirm,
            controller: _confirm,
            password: true,
            validator: _confirmation,
          ),
        if (_login) const _ForgotPasswordLink(),
        if (!_login) const SizedBox(height: 10),
        FilledButton(
          onPressed: () => unawaited(_submit()),
          child: Text(widget.mode.submitLabel(_labels(context))),
        ),
      ],
    ),
  );
}

/// Opens the local account-recovery demonstration.
class _ForgotPasswordLink extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerRight,
    child: TextButton(
      onPressed: () => Navigator.pushNamed(context, AppRoutes.recover),
      child: Text(_labels(context).authForgot),
    ),
  );
}
