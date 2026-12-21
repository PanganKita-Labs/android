import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';

/// Matches the size and type of related actions without changing their colors.
class PairedActions extends StatelessWidget {
  /// Applies the paired action treatment to buttons under [child].
  const new({required this.child, super.key});

  /// A pair of actions, laid out by the calling screen.
  final Widget child;

  static const _label = TextStyle(
    fontFamily: PanganKitaTheme.emphasisFontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 14,
  );

  static ButtonStyle _style(ButtonStyle? base) =>
      (base ?? const ButtonStyle()).copyWith(
        textStyle: const WidgetStatePropertyAll(_label),
        minimumSize: const WidgetStatePropertyAll(Size(0, 46)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        filledButtonTheme: FilledButtonThemeData(
          style: _style(theme.filledButtonTheme.style),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: _style(theme.outlinedButtonTheme.style),
        ),
        textButtonTheme: TextButtonThemeData(
          style: _style(theme.textButtonTheme.style),
        ),
      ),
      child: child,
    );
  }
}
