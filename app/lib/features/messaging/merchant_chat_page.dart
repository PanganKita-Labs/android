import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/messaging/conversation_history.dart';
import 'package:pangankita/features/messaging/message_composer.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const _photoSize = 48.0;
const _bubbleWidthFraction = .82;

/// A local conversation example without message delivery or persistence.
class MerchantChatPage extends StatefulWidget {
  /// Displays a local conversation preview for [food].
  ///
  /// [previewMessage] is nullable; without it, an empty-chat placeholder
  /// appears. User drafts remain in widget-local memory and are not sent.
  const new({required this.food, this.previewMessage, super.key});

  /// Example listing used only for the merchant and product context.
  final DemoFood food;

  /// Illustrative snippet shown in the chat list, if opened from that list.
  final String? previewMessage;

  @override
  State<MerchantChatPage> createState() => _MerchantChatPageState();
}

/// Owns the message draft and session-only preview conversation.
///
/// Submitting a draft adds local UI text; no network message is sent.
class _MerchantChatPageState extends State<MerchantChatPage> {
  final _controller = TextEditingController();
  final _localMessages = <String>[];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Adds the trimmed draft to the local message list.
  ///
  /// Empty or whitespace-only text is ignored without a state update.
  /// Other drafts are appended and the composer is cleared, without delivery.
  void _addLocalMessage() {
    final message = _controller.text.trim();
    if (message.isEmpty) return;
    setState(() {
      _localMessages.add(message);
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    appBar: _MerchantHeader(food: widget.food),
    body: SafeArea(
      top: false,
      child: Column(
        children: [
          Expanded(
            child: ConversationHistory(
              children: [
                if (MediaQuery.viewInsetsOf(context).bottom == 0) ...[
                  _ProductContext(food: widget.food),
                  const Divider(height: 32),
                ],
                if (widget.previewMessage case final message?)
                  _MessageBubble(message: message, local: false)
                else if (_localMessages.isEmpty)
                  const Center(
                    child: I18nText('Belum ada contoh pesan untuk toko ini.'),
                  ),
                for (final message in _localMessages) ...[
                  const SizedBox(height: 12),
                  _MessageBubble(message: message, local: true),
                ],
              ],
            ),
          ),
          MessageComposer(
            controller: _controller,
            onSend: _addLocalMessage,
            tooltip: translateDisplayText(context, 'Tambahkan pesan contoh'),
          ),
        ],
      ),
    ),
  );
}

/// Shows the fixture merchant identity and navigation controls.
class _MerchantHeader extends StatelessWidget implements PreferredSizeWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    leading: const BackButton(),
    titleSpacing: 0,
    title: Text(
      food.merchant,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.titleLarge,
    ),
  );
}

/// Displays the selected food fixture above the conversation.
class _ProductContext extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        child: SizedBox.square(
          dimension: _photoSize,
          child: Image.asset(food.image, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.title.replaceAll('\n', ' '),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const I18nText('Produk contoh'),
          ],
        ),
      ),
    ],
  );
}

/// Renders one local example message and its alignment.
class _MessageBubble extends StatelessWidget {
  const new({required this.message, required this.local});

  final String message;
  final bool local;

  @override
  Widget build(BuildContext context) => Align(
    alignment: local ? Alignment.centerRight : Alignment.centerLeft,
    child: ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * _bubbleWidthFraction,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: local ? const Color(0xFFE0F1E7) : Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (local) Text(message) else I18nText(message),
              const SizedBox(height: 6),
              I18nText(
                local
                    ? (context.i18n ??
                              lookupAppLocalizations(const Locale('id')))
                          .chatOnScreen
                    : 'Pesan contoh toko',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
