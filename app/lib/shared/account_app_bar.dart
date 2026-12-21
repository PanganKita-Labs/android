import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';

/// Common rounded back control and title for account information screens.
class AccountAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Displays [title] using the active app language.
  const new(this.title, {super.key});

  /// Account section title.
  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    leading: const Padding(
      padding: EdgeInsets.only(left: 12),
      child: BackButton(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(PanganKitaColors.inkCool),
          backgroundColor: WidgetStatePropertyAll(Colors.white),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(14)),
            ),
          ),
        ),
      ),
    ),
    titleTextStyle: const TextStyle(
      fontFamily: PanganKitaTheme.emphasisFontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 20,
      color: PanganKitaColors.inkCool,
    ),

    title: I18nText(title),
  );
}
