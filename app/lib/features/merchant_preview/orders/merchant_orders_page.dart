import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_order_example.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'merchant_pickup_queue_empty.dart';

const _completedTab = 2;
const _completedCount = 0;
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

/// Displays illustrative merchant orders without changing order state.
class MerchantOrdersPage extends StatefulWidget {
  /// Creates a local merchant order queue preview.
  const new({super.key});

  @override
  State<MerchantOrdersPage> createState() => _MerchantOrdersPageState();
}

class _MerchantOrdersPageState extends State<MerchantOrdersPage> {
  late final MerchantPreviewSession _session = MerchantPreviewSession.fromRoute(
    context,
  );

  int _tab = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        children: [
          const _OrdersHeader(),
          const SizedBox(height: PanganKitaSpacing.md),
          I18nText(
            'Senin, 14 Desember 2026',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: PanganKitaSpacing.sm),
          _OrderTabs(
            selected: _tab,
            onSelected: (value) => setState(() => _tab = value),
          ),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          const SizedBox(height: PanganKitaSpacing.sm),
          if (_tab == 0)
            const _PreparingOrders()
          else if (_tab == 1)
            _MerchantPickupQueueEmpty(
              onCompleted: () => setState(() => _tab = _completedTab),
              onOffers: () => Navigator.pushReplacementNamed<void, void>(
                context,
                AppRoutes.merchantSurplusPreview,
                arguments: _session,
              ).ignore(),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 56),
              child: Center(
                child: Text(
                  _labels(context).merchantOrdersCompletedEmpty,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _muted),
                ),
              ),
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

class _OrdersHeader extends StatelessWidget {
  const new();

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
              icon: const Icon(Icons.pin_outlined),
              label: const I18nText('Cek kode', textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
      const SizedBox(height: 3),
      const I18nText(
        'Toko Roti Sore · Medan',
        style: TextStyle(color: _muted, fontSize: 15),
      ),
      const SizedBox(height: 2),
      const I18nText(
        'Pratinjau toko · semua pesanan adalah contoh',
        style: TextStyle(color: _muted, fontSize: 12),
      ),
    ],
  );
}

class _OrderTabs extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final tabs = [
      (
        label: labels.merchantOrdersPreparingTab,
        count: MerchantOrderExample.values.length,
      ),
      (label: labels.merchantOrdersReadyTab, count: 0),
      (label: labels.merchantOrdersCompletedTab, count: _completedCount),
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

class _PreparingOrders extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: PanganKitaSpacing.sm,
    children: [
      const _SortLabel(),
      for (final (index, example) in MerchantOrderExample.values.indexed) ...[
        const SizedBox(height: PanganKitaSpacing.xs),
        _DeadlineLabel(example: example),
        _OrderCard(
          key: ValueKey(example.reference),
          example: example,
          highlighted: index == 0,
        ),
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

  final MerchantOrderExample example;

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
  const new({required this.example, required this.highlighted, super.key});

  final MerchantOrderExample example;
  final bool highlighted;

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
        if (highlighted)
          FilledButton(
            onPressed: () => _showUnavailable(context),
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
          )
        else
          OutlinedButton(
            onPressed: () => _showUnavailable(context),
            child: const I18nText(
              'Tandai siap diambil',
              textAlign: TextAlign.center,
            ),
          ),
      ],
    ),
  );

  void _showUnavailable(BuildContext context) => DemoNotice.show(
    context,
    'Status pesanan tidak dapat diubah dalam pratinjau offline.',
  );
}

class _OrderCardHeader extends StatelessWidget {
  const new({required this.example});

  final MerchantOrderExample example;

  @override
  Widget build(BuildContext context) {
    final photo = PreviewThumbnail(
      example == MerchantOrderExample.croissant
          ? PreviewPhoto.croissant
          : PreviewPhoto.chocolate,
      size: _imageSize,
    );
    final chat = IconButton(
      tooltip: translateDisplayText(context, 'Chat pesanan contoh'),
      onPressed: () => DemoNotice.show(
        context,
        'Chat pesanan toko belum tersedia dalam pratinjau ini.',
      ),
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

  final MerchantOrderExample example;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final isCroissant = example == MerchantOrderExample.croissant;
    final product = isCroissant
        ? copy.merchantOrdersCroissant
        : copy.merchantOrdersChocolateBread;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: PanganKitaSpacing.xs,
      children: [
        Text(
          copy.merchantOrdersBuyer(example.reference, example.buyer),
          style: const TextStyle(color: _muted, fontSize: 12),
        ),
        Text(
          copy.merchantOrdersProduct(example.quantity, product),
          style: const TextStyle(
            fontFamily: PanganKitaTheme.emphasisFontFamily,
            color: _ink,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        Text(
          copy.merchantOrdersPayment(formatRupiah(example.totalRupiah)),
          style: const TextStyle(color: _muted, fontSize: 12),
        ),
        if (isCroissant) const _ExampleHandlingNote(),
      ],
    );
  }
}

class _ExampleHandlingNote extends StatelessWidget {
  const new();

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
            _labels(context).merchantOrdersColdNote,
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
