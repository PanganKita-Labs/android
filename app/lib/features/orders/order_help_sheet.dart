import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/buyer_orders.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

const Color _ink = PanganKitaColors.inkDeep;
const _paleGreen = Color(0xFFEAF7F0);
const _sheetHeightFactor = 0.68;
const _merchantRadius = 22.0;

/// Local help panel for the illustrative order-detail screen.
class OrderHelpSheet extends StatelessWidget {
  /// Shows static FAQ content for the order fixture [food].
  ///
  /// The page does not load case details or contact customer support.
  const new({required this.food, required this.order, super.key});

  /// Example item displayed in the order detail.
  final DemoFood food;

  /// Receipt associated with this help panel.
  final MockOrder order;

  /// Opens a local order-help sheet for [food] using [context].
  ///
  /// The returned [Future] completes after dismissal. The sheet's content
  /// is illustrative; opening it does not create a support request.
  static Future<void> show(
    BuildContext context, {
    required DemoFood food,
    required MockOrder order,
  }) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * _sheetHeightFactor,
    ),
    builder: (context) => OrderHelpSheet(food: food, order: order),
  );

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            children: [
              const _OrderHelpHeader(),
              I18nText(
                'Ada yang bisa kami bantu?',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              _ExampleOrder(food: food, order: order),
              const SizedBox(height: 20),
              _HelpQuestions(order: order, food: food),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () =>
                Navigator.pushNamed<void>(context, AppRoutes.support),
            icon: const Icon(Icons.support_agent_outlined),
            label: const I18nText('Hubungi CS'),
          ),
        ),
      ],
    ),
  );
}

/// Displays the help panel heading and its close action.
class _OrderHelpHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: I18nText(
          'Bantuan Pesanan',
          style: Theme.of(context).textTheme.headlineLarge
              ?.copyWith(color: _ink),
        ),
      ),
      IconButton(
        tooltip: translateDisplayText(context, 'Tutup Bantuan Pesanan'),
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.close, color: _ink),
      ),
    ],
  );
}

/// Provides fixture product context to the local help panel.
class _ExampleOrder extends StatelessWidget {
  const new({required this.food, required this.order});

  final DemoFood food;

  /// Receipt associated with this help panel.
  final MockOrder order;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: _paleGreen,
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          CircleAvatar(
            radius: _merchantRadius,
            backgroundImage: AssetImage(food.image),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  food.merchant,
                  style: Theme.of(context).textTheme.titleSmall,
                ),

                Text(
                  '${order.id} · '
                  '${order.stageLabel(context)}',
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Lists demonstration questions without contacting support.
class _HelpQuestions extends StatelessWidget {
  const new({required this.order, required this.food});
  final MockOrder order;
  final DemoFood food;
  String _guidance(BuildContext context) {
    final receipt = order;
    if (receipt.status != OrderStage.ready) {
      return 'Tunjukkan kode pengambilan di kasir.';
    }
    final prefix = translateDisplayText(context, 'Tunjukkan kode');
    final suffix = translateDisplayText(context, 'di kasir sebelum');
    return '$prefix ${receipt.displayCode} $suffix ${food.pickupTime} WIB.';
  }

  @override
  Widget build(BuildContext context) => Column(
    spacing: PanganKitaSpacing.sm,
    children: [
      _HelpQuestion(
        title: 'Bagaimana cara mengambil pesanan?',
        answer: _guidance(context),
        initiallyExpanded: true,
      ),
      const _HelpQuestion(
        title: 'Pesanan belum siap',
        answer: 'Periksa status pesanan atau hubungi toko melalui chat.',
      ),
      const _HelpQuestion(
        title: 'Toko tutup atau sulit ditemukan',
        answer: 'Periksa alamat pengambilan lalu hubungi toko.',
      ),
      _HelpQuestion(
        title: 'Pesanan tidak sesuai',
        answer: 'Laporkan masalah dan sertakan rincian pesanan.',
        action: _OpenReportPreview(order: order),
      ),
      const _HelpQuestion(
        title: 'Kendala pembayaran',
        answer: 'Periksa riwayat transaksi sebelum mencoba lagi.',
      ),
    ],
  );
}

class _HelpQuestion extends StatelessWidget {
  const new({
    required this.title,
    required this.answer,
    this.initiallyExpanded = false,
    this.action,
  });

  final String title;
  final String answer;
  final bool initiallyExpanded;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Card(
    color: initiallyExpanded ? _paleGreen : Colors.white,
    margin: EdgeInsets.zero,
    child: ExpansionTile(
      initiallyExpanded: initiallyExpanded,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      title: I18nText(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(color: _ink),
      ),
      childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      children: [
        Align(alignment: Alignment.centerLeft, child: I18nText(answer)),
        if (action case final button?)
          Align(alignment: Alignment.centerLeft, child: button),
      ],
    ),
  );
}

class _OpenReportPreview extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) {
    final filed =
        DemoSession.maybeOf(context)?.reports.containsKey(order.id) ?? false;
    return TextButton(
      onPressed: () => _openStatus(context, filed).ignore(),
      child: I18nText(filed ? 'Lihat status laporan' : 'Laporkan masalah'),
    );
  }

  Future<void> _openStatus(BuildContext context, bool filed) async {
    final returnToOrder = await Navigator.pushNamed<Object?>(
      context,
      filed ? AppRoutes.orderReportStatusPreview : AppRoutes.orderReportPreview,
      arguments: order,
    );
    if (returnToOrder == true &&
        context.mounted &&
        ModalRoute.isCurrentOf(context) == true) {
      Navigator.pop(context);
    }
  }
}
