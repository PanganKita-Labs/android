import 'package:flutter/material.dart';

/// Aligns short conversations at the top and keeps the latest reply in view
/// when the keyboard reduces the available height.
class ConversationHistory extends StatelessWidget {
  /// Builds the scrollable content above the message composer.
  const new({required this.children, super.key});

  /// Order context, messages and suggestions in reading order.
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => SingleChildScrollView(
      reverse: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: box.maxHeight),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    ),
  );
}
