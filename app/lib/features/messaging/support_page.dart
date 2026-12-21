import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/mock_order.dart';

const Color _ink = PanganKitaColors.inkDeep;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _orderImageSize = 80.0;
const _bubbleWidthFraction = .78;
const _suggestionSpacing = 8.0;
const _suggestionRunSpacing = 4.0;

/// Support conversation with local replies and an order summary.
class SupportPage extends StatefulWidget {
  /// Creates the local conversation preview.
  const new({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

/// Owns the local support draft and its prewritten suggestions.
///
/// Creates and disposes the draft controller. Suggestions fill that input
/// without sending it. Messages stay in this account's local session.
class _SupportPageState extends State<SupportPage> {
  final _message = TextEditingController();
  final _local = <ChatEntry>[];
  final _scroll = ScrollController();

  @override
  void dispose() {
    _message.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send() {
    final text = _message.text.trim();
    if (text.isEmpty) return;
    final session = DemoSession.read(context);
    final entries = <ChatEntry>[
      (message: text, incoming: false, time: '19.45'),
      (
        message: 'Terima kasih, Kak. Kami akan memeriksanya.',
        incoming: true,
        time: '19.46',
      ),
    ];
    if (session == null) {
      setState(() => _local.addAll(entries));
    } else {
      session.send(entries, food: null);
    }
    _message.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scroll.hasClients) {
        _scroll.jumpTo(0);
      }
    });
  }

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
    body: SafeArea(
      child: Column(
        children: [
          if (MediaQuery.viewInsetsOf(context).bottom == 0)
            const _SupportHeader()
          else
            const Row(
              children: [
                _SupportBackButton(),
                SizedBox(width: 12),
                Expanded(child: I18nText('Bantuan PanganKita')),
              ],
            ),
          if (MediaQuery.viewInsetsOf(context).bottom == 0 &&
              (DemoSession.maybeOf(context)?.latest != null ||
                  DemoSession.maybeOf(context) == null))
            _ExampleOrderCard(order: DemoSession.maybeOf(context)?.latest),
          Expanded(
            child: _ExampleMessages(
              scroll: _scroll,
              entries: DemoSession.maybeOf(context)?.messages(null) ?? _local,
            ),
          ),
          if (MediaQuery.viewInsetsOf(context).bottom == 0)
            _Suggestions(onSelected: _useSuggestion),
          _Composer(controller: _message, onSend: _send),
        ],
      ),
    ),
  );
}

/// Returns to the previous local support entry point.
class _SupportBackButton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: IconButton.filledTonal(
      tooltip: translateDisplayText(context, 'Kembali ke Profil Saya'),
      onPressed: () => Navigator.pop(context),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: _ink,
        minimumSize: const Size.square(52),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      icon: const Icon(Icons.arrow_back),
    ),
  );
}

/// Displays the support preview heading and status.
class _SupportHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
    child: Column(
      children: [
        const _SupportBackButton(),
        const SizedBox(height: 12),
        Row(
          children: [
            const CircleAvatar(
              radius: 36,
              backgroundColor: PanganKitaColors.savingsSurface,
              child: Icon(Icons.headset_mic, size: 38, color: _green),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  I18nText(
                    'Bantuan PanganKita',
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(color: _ink),
                  ),
                  I18nText(
                    'Customer Service',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: translateDisplayText(context, 'Pesanan saya'),
              onPressed: () =>
                  Navigator.pushNamed<void>(context, AppRoutes.orders),
              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),
      ],
    ),
  );
}

/// Shows static sample order-status information.
class _ExampleOrderStatus extends StatelessWidget {
  const new({required this.order});
  final MockOrder? order;
  String get _status => switch (order?.status) {
    OrderStage.preparing => 'Disiapkan',
    OrderStage.canceled => 'Dibatalkan',
    OrderStage.collected => 'Selesai',
    _ => 'Siap diambil',
  };

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: const BoxDecoration(
      color: PanganKitaColors.savingsSurface,
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.shopping_bag_outlined, size: 18, color: _green),
        const SizedBox(width: 6),
        Flexible(child: I18nText(_status)),
      ],
    ),
  );
}

/// Displays an illustrative order reference for support context.
class _ExampleOrderCard extends StatelessWidget {
  const new({required this.order});
  final MockOrder? order;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            child: SizedBox.square(
              dimension: _orderImageSize,
              child: Image.asset(
                order?.food.image ??
                    'assets/prototype/support-coconut-buns.webp',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  switch (order) {
                    final MockOrder purchase =>
                      '${purchase.id} • ${purchase.food.merchant}',
                    _ => 'MWR-028 • Mawar Bakery & Cake',
                  },
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(color: _ink),
                ),
                const SizedBox(height: 8),
                _ExampleOrderStatus(order: order),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Shows sample support conversation bubbles, not a live chat.
class _ExampleMessages extends StatelessWidget {
  const new({required this.entries, required this.scroll});
  final List<ChatEntry> entries;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    final bubbles = <Widget>[
      ...const [
        Center(
          child: Chip(
            label: I18nText('Hari ini'),
            backgroundColor: Color(0xFFECEBE9),
            side: BorderSide.none,
            shape: StadiumBorder(),
          ),
        ),
        SizedBox(height: 10),
        _MessageBubble(
          message: 'Halo! Ada yang bisa kami bantu terkait pesananmu?',
          time: '19.42',
        ),
        SizedBox(height: 18),
        _MessageBubble(
          message: 'Saya sudah di toko, tetapi pesanan belum siap.',
          time: '19.43',
          outgoing: true,
        ),
        SizedBox(height: 18),
        _MessageBubble(
          message: 'Baik, Kak. Bisa ceritakan kondisi di lokasi?',
          time: '19.43',
        ),
      ],
      for (final entry in entries) ...[
        const SizedBox(height: 18),
        _MessageBubble(
          message: entry.message,
          time: entry.time,
          outgoing: !entry.incoming,
          translate: entry.incoming,
        ),
      ],
    ];
    return ListView(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      reverse: entries.isNotEmpty,
      children: entries.isEmpty ? bubbles : bubbles.reversed.toList(),
    );
  }
}

/// Renders one local support message without a backend connection.
class _MessageBubble extends StatelessWidget {
  const new({
    required this.message,
    required this.time,
    this.outgoing = false,
    this.translate = true,
  });

  static const _agentAvatar = CircleAvatar(
    radius: 21,
    backgroundColor: PanganKitaColors.savingsSurface,
    child: Icon(Icons.headset_mic, color: _ink),
  );

  final String message;
  final String time;
  final bool outgoing;
  final bool translate;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: outgoing
        ? MainAxisAlignment.end
        : MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (!outgoing) ...[_agentAvatar, const SizedBox(width: 10)],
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
                  Text(
                    translate
                        ? translateDisplayText(context, message)
                        : message,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 6),
                  I18nText(
                    time,
                    textAlign: outgoing ? TextAlign.right : TextAlign.left,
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
    padding: const EdgeInsets.only(left: 16, right: 16, bottom: 4),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: _suggestionSpacing,
        runSpacing: _suggestionRunSpacing,
        children: [
          for (final label in ['Pesanan belum siap', 'Kendala pembayaran'])
            ActionChip(
              label: I18nText(label),
              backgroundColor: Colors.white,
              side: const BorderSide(color: PanganKitaColors.borderNeutral),
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              onPressed: () => onSelected(label),
            ),
        ],
      ),
    ),
  );
}

/// Displays the support composer and local attachment actions.
class _Composer extends StatelessWidget {
  const new({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;
  void _attach(BuildContext context) {
    final receipt = DemoSession.read(context)?.latest;
    controller.text = receipt == null
        ? 'MWR-028 • Mawar Bakery & Cake'
        : '${receipt.id} • ${receipt.food.merchant}';
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    color: Colors.white,
    child: Row(
      children: [
        IconButton.outlined(
          tooltip: translateDisplayText(context, 'Lampirkan pesanan'),
          onPressed: () => _attach(context),
          style: IconButton.styleFrom(
            minimumSize: const Size.square(48),
            shape: const CircleBorder(),
          ),
          icon: const Icon(Icons.add),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: TextField(
            controller: controller,
            onSubmitted: (_) => onSend(),
            decoration: InputDecoration(
              hintText: translateDisplayText(context, 'Tulis pesan...'),
              isDense: true,
              contentPadding: const EdgeInsets.all(16),
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(28)),
              ),
              suffixIcon: IconButton(
                tooltip: translateDisplayText(context, 'Emoji'),
                onPressed: () => controller.text += '🙂',
                icon: const Icon(Icons.sentiment_satisfied_alt_outlined),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          tooltip: translateDisplayText(context, 'Kirim pesan'),
          onPressed: onSend,
          style: IconButton.styleFrom(
            minimumSize: const Size.square(58),
            shape: const CircleBorder(),
          ),
          icon: const Icon(Icons.send),
        ),
      ],
    ),
  );
}
