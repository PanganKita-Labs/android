import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_account.dart';

/// Shared destinations for email and provider sign-in and verification.
abstract final class AccountFlow {
  /// Optional role forwarded by the registration chooser.
  static AccountRole? registrationRole(BuildContext context) {
    final argument = ModalRoute.settingsOf(context)?.arguments;
    return argument is AccountRole ? argument : null;
  }

  /// Applies the saved role only to profiles that support both roles.
  static Future<void> signIn(BuildContext context, String email) async {
    final account = DemoSession.read(context)?.account;
    await account?.restoreRole();
    if (!context.mounted || !_active(context)) return;
    account?.open(email);
    if (account case DemoAccount(canSwitch: true, remembersRole: false)) {
      await Navigator.pushNamed<void>(context, AppRoutes.chooseRole);
      if (context.mounted && _active(context)) account.signOut();
      return;
    }
    home(context, merchant: account?.isMerchant ?? false);
  }

  /// Finishes a verified signup only after a buyer has confirmed their area.
  static Future<void> verified(BuildContext context) async {
    final registration = ModalRoute.settingsOf(context)?.arguments;
    if (registration is! Registration) {
      home(context, merchant: false);
      return;
    }
    final session = DemoSession.read(context);
    final merchant = registration.role == AccountRole.merchant;
    String? selectedArea;
    if (!merchant) {
      final area = await Navigator.pushNamed(context, AppRoutes.location);
      if (area is! String) return;
      if (!context.mounted || !_active(context)) return;
      selectedArea = area;
    }
    session?.account.open(registration.email, registration: registration);
    if (selectedArea != null) session?.setArea(selectedArea);
    _replaceStack(
      context,
      merchant ? AppRoutes.merchantStoreSetupPreview : AppRoutes.home,
    );
  }

  static bool _active(BuildContext context) =>
      ModalRoute.isCurrentOf(context) ?? false;

  /// Leaves no authentication forms or other role's pages on the stack.
  static void home(BuildContext context, {required bool merchant}) {
    _replaceStack(
      context,
      merchant ? AppRoutes.merchantSurplusPreview : AppRoutes.home,
    );
  }

  static void _replaceStack(BuildContext context, String route) {
    Navigator.pushNamedAndRemoveUntil<void>(
      context,
      route,
      (_) => false,
    ).ignore();
  }
}
