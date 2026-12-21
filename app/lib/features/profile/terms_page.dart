import 'package:flutter/material.dart';
import 'package:pangankita/features/profile/settings_document_page.dart';

/// Service summary opened from the terms link in Settings.
class TermsPage extends StatelessWidget {
  /// Creates the terms screen.
  const new({super.key});

  @override
  Widget build(BuildContext context) => const SettingsDocumentPage.terms();
}
