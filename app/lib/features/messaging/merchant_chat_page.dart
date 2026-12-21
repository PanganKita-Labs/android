import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/offer_price.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

const _thumbnailSize = 58.0;
const _draftLines = 3;
const _bubbleWidth = .72;

/// Store thread with a product question or a purchased order as context.
class MerchantChatPage extends StatefulWidget {
  /// A supplied message pre-fills an editable draft and is never auto-sent.
  const new({required this.food, this.previewMessage, super.key});

  /// Selected product.
  final DemoFood food;

  /// Initial draft from share or food information.
  final String? previewMessage;
  @override
  State<MerchantChatPage> createState() => _MerchantChatPageState();
}

class _MerchantChatPageState extends State<MerchantChatPage> {
  final _draft = TextEditingController();
  final _scroll = ScrollController();
  final _local = <ChatEntry>[];
  String get _merchant => widget.food.merchant;

  @override
  void initState() {
    super.initState();
    _draft.text = widget.previewMessage ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) DemoSession.read(context)?.openThread(widget.food);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _draft.dispose();
    super.dispose();
  }

  void _send() {
    final text = _draft.text.trim();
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
      session.send(_merchant, entries, food: widget.food);
    }
    _draft.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }

  Future<void> _attach() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: ListTile(
          leading: Image.asset(widget.food.image, width: 48),
          title: I18nText(widget.food.title),
          subtitle: Text(widget.food.price),
          onTap: () => Navigator.pop(
            context,
            '${widget.food.title} · ${widget.food.price}',
          ),
        ),
      ),
    );
    if (mounted && selected != null) _draft.text = selected;
  }

  @override
  Widget build(BuildContext context) {
    final owner = DemoSession.maybeOf(context);
    final order = widget.previewMessage == null
        ? owner?.orderFor(widget.food)
        : null;
    final entries = owner?.messages(_merchant) ?? _local;
    final asking = widget.previewMessage != null;
    return Scaffold(
      appBar: AppBar(
        title: asking ? const I18nText('Tanya toko') : Text(_merchant),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (MediaQuery.viewInsetsOf(context).bottom == 0) ...[
              if (asking) _StoreTitle(food: widget.food),
              _ContextCard(food: widget.food, order: order),
            ],
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(12),
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  color: Color(0xFFEDECE4),
                  borderRadius: BorderRadius.all(Radius.circular(18)),
                ),
                child: CustomPaint(
                  painter: const _ChatPaper(),
                  child: ListView(
                    controller: _scroll,
                    padding: const EdgeInsets.all(12),
                    children: [
                      _Opening(order: order, asking: asking),
                      for (final entry in entries) _Bubble(entry),
                    ],
                  ),
                ),
              ),
            ),
            _Composer(
              draft: _draft,
              send: _send,
              attach: () => _attach().ignore(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContextCard extends StatelessWidget {
  const new({required this.food, required this.order});
  final DemoFood food;
  final MockOrder? order;
  @override
  Widget build(BuildContext context) {
    final purchase = order;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: ListTile(
        onTap: () => Navigator.pushNamed<void>(
          context,
          AppRoutes.product(food.id),
        ).ignore(),
        leading: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          child: SizedBox.square(
            dimension: _thumbnailSize,
            child: Image.asset(food.image, fit: BoxFit.cover),
          ),
        ),
        title: I18nText(
          food.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: purchase == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${food.merchant} · Medan'),
                  OfferPrice(food: food, showSavings: true),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${purchase.id} · ${food.merchant}'),
                  I18nText(
                    '${purchase.quantity} paket · '
                    '${formatRupiah(purchase.total)}',
                  ),
                ],
              ),
      ),
    );
  }
}

class _Opening extends StatelessWidget {
  const new({required this.order, required this.asking});
  final MockOrder? order;
  final bool asking;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Center(child: I18nText('Hari ini')),
      if (!asking && order?.status == OrderStage.ready) ...[
        const _Bubble((
          message: 'Halo, Kak! Pesananmu sudah siap.',
          time: '19.42',
          incoming: true,
        )),
        const _Bubble((
          message: 'Saya sudah tiba.',
          time: '19.44',
          incoming: false,
        )),
        _Bubble(const (
          message: 'Tunjukkan kode pesanan ke kasir, ya.',
          time: '19.44',
          incoming: true,
        ), order: order),
      ] else if (order?.status == OrderStage.preparing)
        const _Bubble((
          message: 'Baik, kak. Pesanan sedang kami siapkan.',
          time: '10.42',
          incoming: true,
        ))
      else
        const _Bubble((
          message: 'Halo! Ada yang ingin ditanyakan tentang produk ini?',
          time: '17.20',
          incoming: true,
        )),
    ],
  );
}

class _Bubble extends StatelessWidget {
  const new(this.entry, {this.order});
  final ChatEntry entry;
  final MockOrder? order;
  @override
  Widget build(BuildContext context) => Align(
    alignment: entry.incoming ? Alignment.centerLeft : Alignment.centerRight,
    child: Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(12),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * _bubbleWidth,
      ),
      decoration: BoxDecoration(
        color: entry.incoming ? Colors.white : PanganKitaColors.savingsSurface,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (entry.incoming) I18nText(entry.message) else Text(entry.message),
          if (order != null)
            TextButton(
              onPressed: () => Navigator.pushNamed<void>(
                context,
                AppRoutes.orderDetail,
                arguments: order,
              ),
              child: const I18nText('Lihat kode pesanan →'),
            ),
          Text(entry.time, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    ),
  );
}

class _ChatPaper extends CustomPainter {
  const new();
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 15.0;
    final paint = Paint()..color = const Color(0x1A586F61);
    for (var y = spacing; y < size.height; y += spacing) {
      for (var x = spacing; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_ChatPaper oldDelegate) => false;
}

class _Composer extends StatelessWidget {
  const new({required this.draft, required this.send, required this.attach});
  final TextEditingController draft;
  final VoidCallback send;
  final VoidCallback attach;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(
        tooltip: translateDisplayText(context, 'Lampirkan produk'),
        onPressed: attach,
        icon: const Icon(Icons.add),
      ),
      Expanded(
        child: TextField(
          controller: draft,
          minLines: 1,
          maxLines: _draftLines,
          onSubmitted: (_) => send(),
          textInputAction: TextInputAction.send,
          decoration: InputDecoration(
            hintText: translateDisplayText(context, 'Tulis pesan...'),
            border: InputBorder.none,
          ),
        ),
      ),
      IconButton(
        tooltip: translateDisplayText(context, 'Kirim pesan'),
        onPressed: send,
        icon: const Icon(
          Icons.send_outlined,
          color: PanganKitaColors.brandPrimary,
        ),
      ),
    ],
  );
}

class _StoreTitle extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => ListTile(
    leading: CircleAvatar(backgroundImage: AssetImage(food.image)),
    title: Text(food.merchant),
    subtitle: Text(food.pickupAddress),
  );
}
