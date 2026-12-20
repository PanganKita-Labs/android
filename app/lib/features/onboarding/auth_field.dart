import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/reference_icon.dart';

const _errorLines = 6;
const _hintLines = 5;
const _visibilityIconSize = 20.0;

/// Accessible form field with local password visibility state.
class AuthField extends StatefulWidget {
  /// Creates a field using the caller-owned [controller] and [validator].
  ///
  /// [label] supplies the visible text and input label. [password] defaults
  /// to `false`; when enabled, an icon toggles masking for this field only.
  /// This widget never disposes [controller] or stores its contents.
  const new({
    required this.label,
    required this.controller,
    required this.validator,
    this.password = false,
    this.email = false,
    this.helper,
    super.key,
  });

  /// Whether to show the sample email and email keyboard.
  final bool email;

  /// Guidance replaced by validation feedback when an error occurs.
  final String? helper;

  /// Visible caption and screen-reader label.
  final String label;

  /// Controller owned by the form.
  final TextEditingController controller;

  /// Called by the enclosing form when validating this field.
  ///
  /// The callback returns an error string or `null` for accepted input.
  final FormFieldValidator<String> validator;

  /// Whether the field contains a password.
  final bool password;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

/// Owns the local password-visibility state of one form field.
///
/// Toggling visibility changes presentation only, not stored credentials.
class _AuthFieldState extends State<AuthField> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(
            widget.label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 6),
        Semantics(
          label: widget.label,
          child: TextFormField(
            controller: widget.controller,
            style: const TextStyle(
              fontFamily: PanganKitaTheme.bodyFontFamily,
              fontSize: 15,
              height: 1.2,
              color: Color(0xFF20242A),
            ),
            validator: _validate,
            obscureText: widget.password && !_visible,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: widget.email
                ? TextInputType.emailAddress
                : TextInputType.text,
            textInputAction: TextInputAction.next,
            decoration: _decoration(context),
          ),
        ),
      ],
    );
  }

  String? _validate(String? value) {
    final error = widget.validator(value);
    return error == null ? null : translateDisplayText(context, error);
  }

  InputDecoration _decoration(BuildContext context) => InputDecoration(
    hintText: widget.email
        ? (context.i18n ?? lookupAppLocalizations(const Locale('id')))
              .authEmailHint
        : null,
    helperText: widget.helper,
    helperMaxLines: _hintLines,
    errorMaxLines: _errorLines,
    helperStyle: const TextStyle(fontSize: 13),
    contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 14),
    enabledBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      borderSide: BorderSide(color: PanganKitaColors.borderNeutral),
    ),
    suffixIcon: widget.password
        ? _AuthVisibilityButton(
            visible: _visible,
            onToggle: () => setState(() => _visible = !_visible),
          )
        : null,
  );
}

/// Shows or hides password text through its caller callback.
class _AuthVisibilityButton extends StatelessWidget {
  const new({required this.visible, required this.onToggle});

  final bool visible;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: translateDisplayText(
      context,
      visible ? 'Sembunyikan password' : 'Tampilkan password',
    ),
    onPressed: onToggle,
    icon: ReferenceIcon(
      visible ? 'eye-off' : 'eye',
      size: _visibilityIconSize,
      color: const Color(0xFF657181),
    ),
  );
}
