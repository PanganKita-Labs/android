import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/navigation/app_bottom_navigation.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/buyer_orders.dart';
import 'package:pangankita/features/orders/history/canceled_orders_section.dart';
import 'package:pangankita/features/orders/history/completed_orders_section.dart';
import 'package:pangankita/features/orders/order_pickup_ticket.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';

const Color _ink = PanganKitaColors.inkCool;
const _chipGap = 8.0;
const _chipRunGap = 10.0;
const _cardGap = 7.0;
const _merchantRadius = 17.0;
const _photoSize = 68.0;
const _photoRadius = 10.0;

/// Orders tab based on the supplied active-orders design, using demo examples.
class OrdersPage extends StatefulWidget {
  /// Creates a fixture orders page initially showing [initialTab].
  ///
  /// The default `0` shows active examples; `1` shows completed examples,
  /// and other indices use the canceled examples section. No order is loaded
  /// from a server or persisted by this page.
  const new({super.key, this.initialTab = 0});

  /// Initial tab index, read once when the page state is created.
  ///
  /// `0` selects active, `1` completed, and other values canceled examples.
  final int initialTab;

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

/// Owns the selected orders tab and optional local search query.
///
/// New orders and merchant handoffs update the active list in this session.
class _OrdersPageState extends State<OrdersPage> {
  late int _selectedTab = widget.initialTab;
  bool _searching = false;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final active = ordersMatching(context, _query, OrderStage.ready);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 24),
          children: [
            _OrdersTitle(
              onSearch: () => setState(() {
                _searching = !_searching;
                if (!_searching) _query = '';
              }),
            ),
            const I18nText('Makanan favoritmu, siap dinikmati.'),
            if (_searching) ...[
              const SizedBox(height: 12),
              _OrderSearchField(
                onChanged: (value) => setState(() => _query = value.trim()),
              ),
            ],
            const SizedBox(height: 18),
            _OrderTabs(
              selected: _selectedTab,
              onSelected: (index) => setState(() => _selectedTab = index),
            ),
            const SizedBox(height: 22),
            if (_selectedTab == 0) ...[
              if (active.isNotEmpty) const _ActiveOrdersIntro(),
              for (final order in active) ...[
                _OrderCard(order: order),
                const SizedBox(height: 16),
              ],
              if (active.isEmpty)
                if (_query.trim().isNotEmpty)
                  const I18nText('Tidak ada pesanan yang cocok.')
                else
                  const _NoActiveOrders(),
            ] else if (_selectedTab == 1)
              CompletedOrdersSection(query: _query)
            else
              CanceledOrdersSection(query: _query),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _NoActiveOrders extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    spacing: PanganKitaSpacing.sm,
    children: [
      const CircleAvatar(
        radius: 30,
        backgroundColor: PanganKitaColors.savingsSurface,
        child: Icon(
          Icons.shopping_bag_outlined,
          color: PanganKitaColors.brandPrimary,
        ),
      ),
      I18nText(
        'Belum ada pesanan aktif',
        style: Theme.of(context).textTheme.titleMedium,
        textAlign: TextAlign.center,
      ),
      const I18nText(
        'Pesanan yang sedang diproses akan muncul di sini.',
        textAlign: TextAlign.center,
      ),
    ],
  );
}

/// Shows the orders heading and toggles local search.
class _OrdersTitle extends StatelessWidget {
  const new({required this.onSearch});

  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: I18nText(
          'Pesanan',
          style: Theme.of(context).textTheme.displayLarge
              ?.copyWith(color: _ink),
        ),
      ),
      IconButton(
        tooltip: translateDisplayText(context, 'Cari pesanan'),
        onPressed: onSearch,
        icon: const Image(
          image: AssetImage('assets/prototype/icon-search.png'),
          width: 26,
          height: 26,
        ),
      ),
    ],
  );
}

/// Labels the illustrative active-orders section.
class _ActiveOrdersIntro extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      I18nText(
        'Pesanan aktif',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: _ink),
      ),
      const SizedBox(height: 16),
    ],
  );
}

/// Displays fixture merchant identity and preview marking.
class _OrderMerchantRow extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  bool get _hasLogo => food.merchant == 'Mawar Bakery & Cake';

  @override
  Widget build(BuildContext context) => Row(
    children: [
      DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: _hasLogo ? Border.all(color: Colors.black12) : null,
        ),
        child: CircleAvatar(
          radius: _merchantRadius,
          backgroundColor: PanganKitaColors.savingsSurface,
          backgroundImage: _hasLogo
              ? const AssetImage('assets/prototype/mawar-mark.webp')
              : null,
          child: _hasLogo ? null : I18nText(food.merchant.substring(0, 1)),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: PanganKitaSpacing.sm,
          runSpacing: PanganKitaSpacing.xs,
          children: [
            I18nText(
              food.merchant,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            _StatusBadge(label: order.stageLabel(context), stage: order.status),
          ],
        ),
      ),
    ],
  );
}

/// Collects text for local order filtering.
class _OrderSearchField extends StatelessWidget {
  const new({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => TextField(
    autofocus: true,
    decoration: InputDecoration(
      hintText: translateDisplayText(context, 'Cari nama produk atau toko'),
      prefixIcon: const Padding(
        padding: EdgeInsets.all(14),
        child: Image(
          image: AssetImage('assets/prototype/icon-search.png'),
          width: 20,
          height: 20,
        ),
      ),
    ),
    onChanged: onChanged,
  );
}

/// Selects active, completed, or canceled fixture groups.
class _OrderTabs extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: _chipGap,
    runSpacing: _chipRunGap,
    children: [
      for (final (index, label) in ['Aktif', 'Selesai', 'Dibatalkan'].indexed)
        ChoiceChip(
          label: I18nText(label),
          selected: selected == index,
          showCheckmark: false,
          selectedColor: PanganKitaColors.brandPrimaryStrong,
          backgroundColor: Colors.white,
          labelStyle: TextStyle(
            fontFamily: PanganKitaTheme.emphasisFontFamily,
            color: selected == index ? Colors.white : _ink,
            fontWeight: FontWeight.w600,
          ),
          side: BorderSide.none,
          onSelected: (_) => onSelected(index),
        ),
    ],
  );
}

/// Displays one active-order example with navigation controls.
class _OrderCard extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _cardGap,
        children: [
          _OrderMerchantRow(order: order),
          for (final line in order.lines) _OrderItemSummary(line: line),
          const Divider(height: 1, color: Colors.black12),
          Row(
            children: [
              const Icon(
                Icons.schedule_outlined,
                color: PanganKitaColors.textSecondaryCool,
                size: 17,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${translateDisplayText(context, 'Waktu pickup')}: '
                  '${food.pickupTime}',
                ),
              ),
            ],
          ),
          if (order.status == OrderStage.ready)
            OrderPickupTicket(code: order.displayCode),
          Row(
            children: [
              const Expanded(child: I18nText('Total pembayaran')),
              I18nText(
                formatRupiah(order.total),
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: PanganKitaColors.brandPrimary),
              ),
            ],
          ),
          _OrderCardActions(order: order),
        ],
      ),
    ),
  );
}

/// Shows fixture item, quantity, and subtotal information.
class _OrderItemSummary extends StatelessWidget {
  const new({required this.line});
  final MockLine line;
  DemoFood get food => line.food;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(_photoRadius)),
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
            I18nText(food.title, style: Theme.of(context).textTheme.titleSmall),
            I18nText('${line.quantity} × ${formatRupiah(line.unitPrice)}'),
          ],
        ),
      ),
    ],
  );
}

/// Provides navigation actions for one example order.
class _OrderCardActions extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  @override
  Widget build(BuildContext context) => PairedActions(
    child: IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pushNamed<void>(
                context,
                AppRoutes.merchantChat,
                arguments: (food: food, message: null),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomPaint(
                    size: Size.square(19),
                    painter: _ChatBubblePainter(),
                  ),
                  SizedBox(width: 8),
                  Flexible(
                    child: I18nText('Chat Toko', textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton(
              onPressed: () => Navigator.pushNamed(
                context,
                AppRoutes.orderDetail,
                arguments: order,
              ).ignore(),
              child: const I18nText(
                'Detail Pesanan',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Small round chat bubble drawn in the action's 19-pixel icon box.
class _ChatBubblePainter extends CustomPainter {
  const new();

  @override
  void paint(Canvas canvas, Size size) {
    const tail = Offset(1.5, 17.5);
    const start = Offset(2.5, 14);
    const end = Offset(5, 16.5);
    const radius = Radius.circular(8.25);
    const dotRadius = 1.0;
    const strokeWidth = 1.5;
    final bubble = Path()
      ..moveTo(start.dx, start.dy)
      ..arcToPoint(end, radius: radius, largeArc: true)
      ..lineTo(tail.dx, tail.dy)
      ..close();
    final ink = Paint()
      ..color = PanganKitaColors.brandPrimary
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawPath(bubble, ink);
    ink.style = PaintingStyle.fill;
    for (final x in const [6.0, 9.5, 13.0]) {
      canvas.drawCircle(Offset(x, size.height / 2), dotRadius, ink);
    }
  }

  @override
  bool shouldRepaint(_ChatBubblePainter oldDelegate) => false;
}

/// Labels the current preparation or pickup state.
class _StatusBadge extends StatelessWidget {
  const new({required this.label, required this.stage});
  final String label;
  final OrderStage stage;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: stage == OrderStage.preparing
          ? const Color(0xFFFFF3CC)
          : PanganKitaColors.positiveSurfaceMuted,
      borderRadius: const BorderRadius.all(Radius.circular(20)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: I18nText(
        label,
        style: TextStyle(
          color: stage == OrderStage.preparing
              ? const Color(0xFF896000)
              : PanganKitaColors.brandPrimary,
        ),
      ),
    ),
  );
}
