import 'package:flutter/material.dart';
import 'package:pangankita/i18n/i18n.dart';

/// Shared local chat input. The caller owns the draft and submission action.
class MessageComposer extends StatelessWidget {
  /// Creates a draft input with an explicit demo notice.
  const new({
    required this.controller,
    required this.onSend,
    required this.tooltip,
    super.key,
  });

  /// Draft owned by the current conversation.
  final TextEditingController controller;

  /// Previews the draft or explains why sending is unavailable.
  final VoidCallback onSend;

  /// Describes the appropriate local action.
  final String tooltip;
  @override
  Widget build(BuildContext context) {
    final labels = context.i18n ?? lookupAppLocalizations(const Locale('id'));
    return ColoredBox(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              labels.chatLocal,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => onSend(),
                    decoration: InputDecoration(
                      hintText: labels.chatPrompt,
                      isDense: true,
                      contentPadding: const EdgeInsets.all(14),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(28)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  tooltip: tooltip,
                  onPressed: onSend,
                  style: IconButton.styleFrom(
                    minimumSize: const Size.square(48),
                  ),
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
