import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/messaging/conversation_history.dart';
import 'package:pangankita/features/messaging/message_composer.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';

const Color _ink = PanganKitaColors.inkDeep;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _bubbleWidthFraction = .78;
const _suggestionSpacing = 8.0;
const _suggestionRunSpacing = 4.0;

/// Display-only support conversation based on the supplied reference panel.
class SupportPage extends StatefulWidget {
  /// Creates the local conversation preview.
  const new({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

/// Owns the local support draft and its prewritten suggestions.
///
/// Creates and disposes the draft controller. Suggestions fill that input
/// without sending it, and tapping send only shows unavailable feedback.
class _SupportPageState extends State<SupportPage> {
  final _message = TextEditingController();

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  /// Explains that support message delivery is unavailable in this demo.
  void _unavailable() => DemoNotice.show(
    context,
    'Contoh tampilan. Pesan tidak dikirim ke customer service.',
  );

  /// Inserts [suggestion] into the local draft and moves the cursor to end.
  ///
  /// No message is sent or persisted.
  void _useSuggestion(String suggestion) {
    _message.text = suggestion;
    _message.selection = TextSelection.collapsed(offset: suggestion.length);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    appBar: AppBar(
      title: Text(_labels(context).chatSupport),
      titleSpacing: 0,
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.headset_mic, color: _green),
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ConversationHistory(
              children: [
                if (MediaQuery.viewInsetsOf(context).bottom == 0)
                  const _ExampleOrderCard(),
                const _ExampleMessages(),
                if (MediaQuery.viewInsetsOf(context).bottom == 0)
                  _Suggestions(onSelected: _useSuggestion),
              ],
            ),
          ),
          MessageComposer(
            controller: _message,
            onSend: _unavailable,
            tooltip: translateDisplayText(context, 'Kirim pesan contoh'),
          ),
        ],
      ),
    ),
  );
}

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

class _ExampleOrderCard extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(_labels(context).chatExample('MWR-028')),
      const SizedBox(height: 6),
      Row(
        children: [
          const Icon(Icons.shopping_bag, color: _green, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  'Mawar Bakery & Cake',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: _ink),
                ),
                Text(_labels(context).chatReady),
              ],
            ),
          ),
        ],
      ),
      const Divider(height: 24),
    ],
  );
}

class _ExampleMessages extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => const Column(
    children: [
      _MessageBubble(
        message: 'Halo! Ada yang bisa kami bantu terkait pesanan contoh?',
        time: '19.42',
      ),
      SizedBox(height: 18),
      _MessageBubble(
        message: 'Saya sudah di toko, tetapi pesanan belum tersedia.',
        time: '19.43',
        outgoing: true,
      ),
      SizedBox(height: 18),
      _MessageBubble(
        message: 'Baik, Kak. Bisa ceritakan kondisi di lokasi?',
        time: '19.43',
      ),
    ],
  );
}

/// Renders one local support message without a backend connection.
class _MessageBubble extends StatelessWidget {
  const new({required this.message, required this.time, this.outgoing = false});

  final String message;
  final String time;
  final bool outgoing;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: outgoing
        ? MainAxisAlignment.end
        : MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Flexible(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * _bubbleWidthFraction,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: outgoing ? PanganKitaColors.savingsSurface : Colors.white,
              borderRadius: const BorderRadius.all(Radius.circular(18)),
              border: Border.all(color: PanganKitaColors.borderNeutral),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  I18nText(
                    message,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    time,
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

/// Offers canned responses to populate the local message draft.
class _Suggestions extends StatelessWidget {
  const new({required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Wrap(
      spacing: _suggestionSpacing,
      runSpacing: _suggestionRunSpacing,
      children: [
        for (final label in ['Pesanan belum siap', 'Kendala pembayaran'])
          ActionChip(
            label: I18nText(label),
            backgroundColor: Colors.white,
            side: const BorderSide(color: PanganKitaColors.borderNeutral),
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            onPressed: () => onSelected(translateDisplayText(context, label)),
          ),
      ],
    ),
  );
}
