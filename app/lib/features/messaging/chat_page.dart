import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const Color _ink = PanganKitaColors.inkCool;
const _searchRadius = 24.0;
const _chipSpacing = 10.0;
const _avatarRadius = 27.0;
const _unreadBadgeRadius = 12.0;
const _trailingWidth = 48.0;

typedef _Conversation = ({
  DemoFood food,
  String message,
  String time,
  int unreadCount,
  bool designMark,
});

final List<_Conversation> _conversations = [
  (
    food: DemoFood.examples[0],
    message: 'Pesanan Kakak sudah siap diambil, ya',
    time: '10.42',
    unreadCount: 2,
    designMark: true,
  ),
  (
    food: DemoFood.examples[1],
    message: 'Baik, kak. Pesanan sedang kami siapkan.',
    time: '10.42',
    unreadCount: 1,
    designMark: false,
  ),
  (
    food: DemoFood.examples[2],
    message: 'Terima kasih sudah berbelanja, kak!',
    time: 'Kemarin',
    unreadCount: 0,
    designMark: true,
  ),
  (
    food: DemoFood.examples[3],
    message: 'Siap, kak. Terima kasih!',
    time: '22 Okt',
    unreadCount: 0,
    designMark: true,
  ),
];

List<_Conversation> _threads(BuildContext context) {
  final session = DemoSession.maybeOf(context);
  if (session == null) return _conversations;
  final catalog = <String, _Conversation>{
    if (session.account.identity == 'vincent')
      for (final c in _conversations) c.food.merchant: c,
    for (final food in session.contacts)
      food.merchant: (
        food: food,
        message: '',
        time: '',
        unreadCount: 0,
        designMark: false,
      ),
  };
  return [for (final c in catalog.values) _updated(session, c)];
}

_Conversation _updated(DemoSession session, _Conversation c) {
  final name = c.food.merchant;
  final last = session.messages(name).lastOrNull;
  return (
    food: c.food,
    designMark: c.designMark,
    message: last?.message ?? c.message,
    time: last?.time ?? c.time,
    unreadCount: session.opened(name) ? 0 : c.unreadCount,
  );
}

/// Search, unread filters and conversations for the current account.
class ChatPage extends StatefulWidget {
  /// Creates the preview without live conversations.
  const new({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

/// Owns the local query and unread-only conversation filter.
///
/// Both controls filter fixed sample messages by merchant and preview text.
/// They neither read a mailbox nor change unread state on the server.
class _ChatPageState extends State<ChatPage> {
  String _query = '';
  bool _unreadOnly = false;

  @override
  Widget build(BuildContext context) {
    final visible = _threads(context).where((conversation) {
      final merchant = conversation.food.merchant;
      return (!_unreadOnly || conversation.unreadCount > 0) &&
          '$merchant ${conversation.message}'.toLowerCase().contains(
            _query.trim().toLowerCase(),
          );
    });
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(23, 24, 23, 32),
          children: [
            I18nText(
              'Chat',
              style: Theme.of(context).textTheme.displayLarge
                  ?.copyWith(color: _ink),
            ),
            const I18nText('Terhubung dengan toko favoritmu.'),
            const SizedBox(height: 18),
            _ChatSearch(onChanged: (value) => setState(() => _query = value)),
            const SizedBox(height: 16),
            _ChatFilters(
              unreadOnly: _unreadOnly,
              onSelected: (value) => setState(() => _unreadOnly = value),
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty)
              _EmptyChats(
                searching: _query.trim().isNotEmpty,
                unread: _unreadOnly,
              )
            else
              _ConversationList(conversations: visible),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 2),
    );
  }
}

/// Displays the fixture conversation entries matching the local query.
class _ConversationList extends StatelessWidget {
  const new({required this.conversations});

  final Iterable<_Conversation> conversations;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final conversation in conversations)
        _ConversationRow(
          food: conversation.food,
          message: conversation.message,
          time: conversation.time,
          unreadCount: conversation.unreadCount,
          designMark: conversation.designMark,
        ),
    ],
  );
}

class _EmptyChats extends StatelessWidget {
  const new({required this.searching, required this.unread});

  final bool searching;
  final bool unread;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 36),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.md,
      children: [
        if (searching)
          const I18nText(
            'Tidak ada percakapan yang cocok.',
            textAlign: TextAlign.center,
          )
        else if (unread)
          const I18nText(
            'Semua pesan sudah dibaca.',
            textAlign: TextAlign.center,
          )
        else ...[
          const Center(
            child: CircleAvatar(
              backgroundColor: PanganKitaColors.savingsSurface,
              radius: 30,
              child: Icon(
                Icons.chat_outlined,
                color: PanganKitaColors.brandPrimary,
              ),
            ),
          ),
          I18nText(
            'Belum ada percakapan',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const I18nText(
            'Buka produk lalu pilih Tanya Toko.',
            textAlign: TextAlign.center,
          ),
          OutlinedButton.icon(
            onPressed: () =>
                Navigator.pushNamed<void>(context, AppRoutes.search).ignore(),
            icon: const Icon(Icons.search),
            label: const I18nText('Cari makanan'),
          ),
        ],
      ],
    ),
  );
}

/// Collects text for filtering the on-device example conversations.
class _ChatSearch extends StatelessWidget {
  const new({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => TextField(
    onChanged: onChanged,
    decoration: InputDecoration(
      hintText: translateDisplayText(context, 'Cari toko atau pesan...'),
      prefixIcon: const Icon(Icons.search, color: Colors.black45),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(_searchRadius)),
      ),
    ),
  );
}

/// Shows static example conversation categories.
class _ChatFilters extends StatelessWidget {
  const new({required this.unreadOnly, required this.onSelected});

  final bool unreadOnly;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _chipSpacing,
      children: [
        for (final unread in [false, true])
          Expanded(
            child: Semantics(
              selected: unreadOnly == unread,
              child: TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: unreadOnly == unread ? Colors.white : _ink,
                  backgroundColor: unreadOnly == unread
                      ? PanganKitaColors.brandPrimaryStrong
                      : Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(PanganKitaSpacing.sm),
                    ),
                  ),
                  padding: const EdgeInsets.all(PanganKitaSpacing.sm),
                ),
                onPressed: () => onSelected(unread),
                child: unread
                    ? const I18nText(
                        'Belum dibaca',
                        textAlign: TextAlign.center,
                      )
                    : const I18nText('Semua', textAlign: TextAlign.center),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Per-conversation time and unread count.
class _ConversationMeta extends StatelessWidget {
  const new({required this.time, required this.unreadCount});

  final String time;
  final int unreadCount;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: _trailingWidth,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        I18nText(time, style: Theme.of(context).textTheme.bodySmall),
        if (unreadCount > 0)
          CircleAvatar(
            radius: _unreadBadgeRadius,
            backgroundColor: PanganKitaColors.brandPrimaryStrong,
            child: I18nText(
              '$unreadCount',
              style: const TextStyle(color: Colors.white),
            ),
          ),
      ],
    ),
  );
}

/// Opens a fixture merchant conversation with preview information.
class _ConversationRow extends StatelessWidget {
  const new({
    required this.food,
    required this.message,
    required this.time,
    required this.unreadCount,
    required this.designMark,
  });

  final DemoFood food;
  final String message;
  final String time;
  final int unreadCount;
  final bool designMark;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        leading: CircleAvatar(
          radius: _avatarRadius,
          backgroundImage: AssetImage(food.image),
        ),
        title: Row(
          children: [
            Flexible(
              child: I18nText(
                food.merchant,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            if (designMark) ...[
              const SizedBox(width: 4),
              const ExcludeSemantics(
                child: Icon(
                  Icons.check_circle,
                  size: 15,
                  color: PanganKitaColors.brandPrimaryStrong,
                ),
              ),
            ],
          ],
        ),
        subtitle: I18nText(
          message,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: _ConversationMeta(time: time, unreadCount: unreadCount),
        onTap: () => Navigator.pushNamed<void>(
          context,
          AppRoutes.merchantChat,
          arguments: (food: food, message: null),
        ),
      ),
      const Divider(height: 1),
    ],
  );
}
