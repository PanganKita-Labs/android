import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_catalog.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_order_example.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'merchant_pickup_queue_empty.dart';

const _completedTab = 2;
const _ink = Color(0xFF142638);
const _muted = Color(0xFF5B6573);
const _green = Color(0xFF0D5D38);
const _amber = Color(0xFFD38A24);
const _cardRadius = BorderRadius.all(Radius.circular(18));
const _imageRadius = BorderRadius.all(Radius.circular(12));
const _imageSize = 82.0;
const _checkCodeButtonWidth = 120.0;
const _sortRadius = BorderRadius.all(Radius.circular(30));
const _stackedLayoutScale = 1.25;
const _tabBorderHeight = 3.0;

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Shows the merchant queue and advances local orders to pickup.
class MerchantOrdersPage extends StatefulWidget {
  /// Creates a local merchant order queue preview.
  const new({required this.session, super.key});

  /// Store state shared across role switches.
  final MerchantPreviewSession session;

  @override
  State<MerchantOrdersPage> createState() => _MerchantOrdersPageState();
}

class _MerchantOrdersPageState extends State<MerchantOrdersPage> {
  MerchantPreviewSession get _session => widget.session;

  int _tab = 0;
  DemoSession? _local;

  @override
  void dispose() {
    _local?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = DemoSession.maybeOf(context) ?? (_local ??= DemoSession());
    return store.wrap(Builder(builder: _orders));
  }

  Widget _orders(BuildContext context) {
    final filter = ModalRoute.settingsOf(context)?.arguments;
    final orders = DemoSession.of(context).merchantOrders
        .where(
          (order) =>
              filter is! String ||
              order.lines.any((line) => line.food.id == filter),
        )
        .toList();
    final stage = OrderStage.values[_tab];
    final queue = merchantQueue(orders, stage);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          children: [
            _OrdersHeader(scan: _tab == 0),
            const SizedBox(height: PanganKitaSpacing.md),
            I18nText(
              'Senin, 14 Desember 2026',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: PanganKitaSpacing.sm),
            _OrderTabs(
              orders: orders,
              selected: _tab,
              onSelected: (value) => setState(() => _tab = value),
            ),
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
            const SizedBox(height: PanganKitaSpacing.sm),
            _OrderContent(
              queue: queue,
              stage: stage,
              session: _session,
              onCompleted: () => setState(() => _tab = _completedTab),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MerchantBottomNavigation(
        session: _session,
        selectedIndex: 1,
      ),
    );
  }
}

class _OrderContent extends StatelessWidget {
  const new({
    required this.queue,
    required this.stage,
    required this.session,
    required this.onCompleted,
  });
  final List<MockOrder> queue;
  final OrderStage stage;
  final MerchantPreviewSession session;
  final VoidCallback onCompleted;
  @override
  Widget build(BuildContext context) {
    if (queue.isNotEmpty) return _Queue(queue);
    if (stage == OrderStage.ready) {
      return _MerchantPickupQueueEmpty(
        onCompleted: onCompleted,
        onOffers: () => Navigator.pushReplacementNamed<void, void>(
          context,
          AppRoutes.merchantSurplusPreview,
          arguments: session,
        ).ignore(),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Center(
        child: Text(
          stage == OrderStage.preparing
              ? translateDisplayText(
                  context,
                  'Tidak ada pesanan yang perlu disiapkan.',
                )
              : _labels(context).merchantOrdersCompletedEmpty,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _muted),
        ),
      ),
    );
  }
}

class _OrdersHeader extends StatelessWidget {
  const new({required this.scan});
  final bool scan;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: I18nText(
              'Pesanan toko',
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
            ),
          ),
          SizedBox(
            width: _checkCodeButtonWidth,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: PanganKitaSpacing.sm,
                ),
                backgroundColor: Colors.white,
                foregroundColor: _ink,
                side: const BorderSide(color: PanganKitaColors.borderNeutral),
              ),
              onPressed: () => Navigator.pushNamed<void>(
                context,
                AppRoutes.merchantPickupVerificationPreview,
              ).ignore(),
              icon: Icon(scan ? Icons.qr_code_scanner : Icons.pin_outlined),
              label: I18nText(
                scan ? 'Scan QR' : 'Cek kode',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 3),
      Text(
        merchantSubtitle(context),
        style: const TextStyle(color: _muted, fontSize: 15),
      ),
    ],
  );
}

class _OrderTabs extends StatelessWidget {
  const new({
    required this.orders,
    required this.selected,
    required this.onSelected,
  });
  final List<MockOrder> orders;

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final tabs = [
      (
        label: labels.merchantOrdersPreparingTab,
        count: merchantQueue(orders, OrderStage.preparing).length,
      ),
      (
        label: labels.merchantOrdersReadyTab,
        count: merchantQueue(orders, OrderStage.ready).length,
      ),
      (
        label: labels.merchantOrdersCompletedTab,
        count: merchantQueue(orders, OrderStage.collected).length,
      ),
    ];
    final buttons = [
      for (final (index, tab) in tabs.indexed)
        _OrderTabButton(
          label: tab.label,
          count: tab.count,
          selected: selected == index,
          onTap: () => onSelected(index),
        ),
    ];
    if (MediaQuery.textScalerOf(context).scale(1) > _stackedLayoutScale) {
      return Wrap(alignment: WrapAlignment.center, children: buttons);
    }
    return Row(
      children: [for (final button in buttons) Expanded(child: button)],
    );
  }
}

class _OrderTabButton extends StatelessWidget {
  const new({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      label: _labels(context).merchantOrdersTabCount(label, count),
      selected: selected,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected ? _green : Colors.transparent,
              width: _tabBorderHeight,
            ),
          ),
        ),
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: PanganKitaSpacing.xs,
            ),
          ),
          child: ExcludeSemantics(
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: PanganKitaSpacing.xs,
              children: [
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: selected ? _green : _muted),
                ),
                if (count > 0)
                  Badge(
                    backgroundColor: selected
                        ? PanganKitaColors.positiveSurface
                        : PanganKitaColors.surfaceContainerLow,
                    textColor: selected ? _green : _ink,
                    label: Text(
                      MaterialLocalizations.of(context).formatDecimal(count),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _Queue extends StatelessWidget {
  const new(this.queue);
  final List<MockOrder> queue;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: PanganKitaSpacing.sm,
    children: [
      const _SortLabel(),
      for (final example in queue) ...[
        const SizedBox(height: PanganKitaSpacing.xs),
        _DeadlineLabel(example: example),
        _OrderCard(key: ValueKey(example.id), example: example),
      ],
    ],
  );
}

class _SortLabel extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
    decoration: const BoxDecoration(
      color: Color(0xFFF1F2F3),
      borderRadius: _sortRadius,
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.swap_vert, size: 19, color: _ink),
        SizedBox(width: 6),
        Flexible(
          child: I18nText(
            'Urutkan: Batas pengambilan terdekat',
            style: TextStyle(color: _ink, fontSize: 12),
          ),
        ),
      ],
    ),
  );
}

class _DeadlineLabel extends StatelessWidget {
  const new({required this.example});

  final MockOrder example;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(Icons.hourglass_bottom, color: _amber),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          _labels(context)
              .merchantOrdersDeadline(example.deadlineLabel(context)),
          style: const TextStyle(
            color: _ink,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
    ],
  );
}

class _OrderCard extends StatelessWidget {
  const new({required this.example, super.key});

  final MockOrder example;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: _cardRadius,
      border: Border.all(color: PanganKitaColors.borderNeutral),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _OrderCardHeader(example: example),
        const SizedBox(height: PanganKitaSpacing.sm),
        if (example.status == OrderStage.ready)
          FilledButton.icon(
            onPressed: () => Navigator.pushNamed<void>(
              context,
              AppRoutes.merchantPickupVerificationPreview,
              arguments: example.id,
            ).ignore(),
            icon: const Icon(Icons.pin_outlined),
            label: const I18nText('Cek kode'),
          )
        else if (example.status == OrderStage.preparing)
          FilledButton(
            onPressed: () => DemoSession.read(context)?.ready(example.id),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(kMinInteractiveDimension),
              padding: const EdgeInsets.symmetric(
                horizontal: PanganKitaSpacing.sm,
                vertical: 12,
              ),
              textStyle: Theme.of(context).textTheme.titleMedium,
            ),
            child: const I18nText(
              'Tandai siap diambil',
              textAlign: TextAlign.center,
            ),
          ),
      ],
    ),
  );
}

class _OrderCardHeader extends StatelessWidget {
  const new({required this.example});

  final MockOrder example;

  @override
  Widget build(BuildContext context) {
    final photo = PreviewThumbnail(
      merchantPhoto(example.food),
      size: _imageSize,
    );
    final chat = IconButton(
      tooltip: translateDisplayText(context, 'Chat pesanan'),
      onPressed: () => Navigator.pushNamed<void>(
        context,
        AppRoutes.merchantChat,
        arguments: (food: example.food, message: null),
      ).ignore(),
      icon: const Icon(Icons.chat_bubble_outline, size: 20, color: _ink),
    );
    final summary = _OrderSummary(example: example);
    if (MediaQuery.textScalerOf(context).scale(1) > _stackedLayoutScale) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PanganKitaSpacing.sm,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [photo, chat],
          ),
          summary,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        photo,
        const SizedBox(width: PanganKitaSpacing.sm),
        Expanded(child: summary),
        chat,
      ],
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const new({required this.example});

  final MockOrder example;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final amount = formatRupiah(example.total);
    final payment = switch (example.paymentMethod) {
      'QRIS' => '$amount · QRIS',
      'Bayar di toko' => copy.merchantOrdersPayment(amount),
      final method => '$amount · ${translateDisplayText(context, method)}',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: PanganKitaSpacing.xs,
      children: [
        Text(
          copy.merchantOrdersBuyer(example.id, example.buyer),
          style: const TextStyle(color: _muted, fontSize: 12),
        ),
        for (final line in example.lines)
          Text(
            copy.merchantOrdersProduct(line.quantity, line.food.title),
            style: const TextStyle(
              fontFamily: PanganKitaTheme.emphasisFontFamily,
              color: _ink,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
        Text(payment, style: const TextStyle(color: _muted, fontSize: 12)),
        if (example.note.isNotEmpty)
          _OrderNote(
            example.id == 'TRS-1042'
                ? copy.merchantOrdersColdNote
                : example.note,
          ),
      ],
    );
  }
}

class _OrderNote extends StatelessWidget {
  const new(this.note);
  final String note;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(PanganKitaSpacing.xs),
    decoration: const BoxDecoration(
      color: Color(0xFFE2F3FC),
      borderRadius: _imageRadius,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.ac_unit, size: 15, color: Color(0xFF185877)),
        const SizedBox(width: PanganKitaSpacing.xs),
        Flexible(
          child: Text(
            note,
            style: const TextStyle(
              color: Color(0xFF185877),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}
