import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/merchant_order_example.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'surplus_load_failure_preview.dart';
part 'surplus_empty_preview.dart';

enum _Preview { failure, empty }

const _ink = Color(0xFF102638);
const _muted = Color(0xFF5F6874);
const _green = Color(0xFF096237);
const _cardRadius = BorderRadius.all(Radius.circular(13));
const _noticeRadius = BorderRadius.all(Radius.circular(24));
const _photoWidth = 86.0;
const _priceGap = 4.0;
const _surplusTitleSize = 25.0;
const _tabWrapScale = 1.25;
const _selectedIndicatorHeight = 3.0;

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// A storefront-side surplus screen using local examples only.
class SurplusPage extends StatefulWidget {
  /// Creates the merchant preview without loading real listings or orders.
  const new({required this.offerDraft, required this.copyDraft, super.key});

  /// Session draft owned by the application.
  final ValueNotifier<MerchantOfferDraft?> offerDraft;

  /// Separate copy draft owned by the same app session.
  final ValueNotifier<MerchantOfferCopyDraft?> copyDraft;
  @override
  State<SurplusPage> createState() => _SurplusPageState();
}

class _SurplusPageState extends State<SurplusPage> {
  static const _closedTab = 2;

  int _tab = 0;
  _Preview? _preview;

  void _storeUnavailable() => DemoNotice.show(
    context,
    'Profil toko belum tersedia dalam pratinjau ini.',
  );

  void _openOfferEditor() => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferEditorPreview,
    arguments: widget.offerDraft,
  ).ignore();

  void _openCopyDraft() => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferCopyDraftPreview,
    arguments: widget.copyDraft,
  ).ignore();

  bool _openSavedDraft() {
    if (widget.offerDraft.value == null) return false;
    _openOfferEditor();
    return true;
  }

  void _openPreview(_Preview value) => setState(() => _preview = value);

  void _openFreshOffer() => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferEditorPreview,
    arguments: (owner: widget.offerDraft, startFresh: true),
  ).ignore();

  void _closePreview() => setState(() => _preview = null);

  void _restoreTab(int tab) => setState(() {
    _tab = tab;
    _preview = null;
  });

  void _handleBack() {
    if (_preview != null) {
      _closePreview();
    } else {
      Navigator.pop(context);
    }
  }

  void _handlePop(bool didPop, void _) {
    if (!didPop && _preview != null) _closePreview();
  }

  @override
  Widget build(BuildContext context) => PopScope<void>(
    canPop: _preview == null,
    onPopInvokedWithResult: _handlePop,
    child: Scaffold(
      appBar: _SurplusHeader(
        simulating: _preview != null,
        toolbarHeight: MediaQuery.textScalerOf(context).scale(kToolbarHeight),
        onBack: _handleBack,
        onStore: _storeUnavailable,
        onPreview: _openPreview,
      ),
      body: SafeArea(
        child: switch (_preview) {
          _Preview.empty => _SurplusEmptyPreview(
            drafts: widget.offerDraft,
            onAdd: _openFreshOffer,
            onResume: _openOfferEditor,
            onClosed: () => _restoreTab(_closedTab),
          ),
          _Preview.failure => _SurplusLoadFailurePreview(
            onRetryFinished: () => _restoreTab(0),
            onClosed: () => _restoreTab(_closedTab),
            onDraft: _openSavedDraft,
            hasDraft: widget.offerDraft.value != null,
          ),
          null => _SurplusNormalPanel(
            drafts: widget.offerDraft,
            selected: _tab,
            onSelected: (value) => setState(() => _tab = value),
            onCreate: _openOfferEditor,
            onCopy: _openCopyDraft,
          ),
        },
      ),
      bottomNavigationBar: const MerchantBottomNavigation(selectedIndex: 0),
    ),
  );
}

class _SurplusHeader extends StatelessWidget implements PreferredSizeWidget {
  const new({
    required this.simulating,
    required this.toolbarHeight,
    required this.onBack,
    required this.onStore,
    required this.onPreview,
  });

  final bool simulating;
  final double toolbarHeight;
  final VoidCallback onBack;
  final VoidCallback onStore;
  final ValueChanged<_Preview> onPreview;

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    leading: IconButton(
      tooltip: simulating
          ? _labels(context).merchantFailureBack
          : translateDisplayText(context, 'Kembali ke Home pembeli'),
      onPressed: onBack,
      icon: const Icon(Icons.arrow_back),
    ),
    actions: [
      if (!simulating) ...[
        IconButton(
          tooltip: translateDisplayText(context, 'Toko contoh'),
          onPressed: onStore,
          icon: const Icon(Icons.storefront_outlined),
        ),
        _SurplusPreviewMenu(onOpen: onPreview),
      ],
    ],
    toolbarHeight: toolbarHeight,
    titleSpacing: 0,
    title: const I18nText('Kelola surplus', maxLines: 2),
    titleTextStyle: const TextStyle(
      fontFamily: PanganKitaTheme.emphasisFontFamily,
      fontSize: _surplusTitleSize,
      fontWeight: FontWeight.w700,
      color: _ink,
    ),
  );
}

class _SurplusNormalPanel extends StatelessWidget {
  const new({
    required this.selected,
    required this.onSelected,
    required this.onCreate,
    required this.drafts,
    required this.onCopy,
  });

  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback onCreate;
  final VoidCallback onCopy;
  final ValueNotifier<MerchantOfferDraft?> drafts;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: _SurplusOverview(
          selected: selected,
          onSelected: onSelected,
          drafts: drafts,
          onResume: onCreate,
          onCopy: onCopy,
        ),
      ),
      _AddOfferButton(onPressed: onCreate),
    ],
  );
}

class _AddOfferButton extends StatelessWidget {
  const new({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
    child: FilledButton.icon(
      style: FilledButton.styleFrom(
        textStyle: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontWeight: FontWeight.w700),
        padding: const EdgeInsets.symmetric(
          horizontal: PanganKitaSpacing.sm,
          vertical: 12,
        ),
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.add),
      label: const I18nText('Tambah makanan', textAlign: TextAlign.center),
    ),
  );
}

class _SurplusOverview extends StatelessWidget {
  const new({
    required this.selected,
    required this.onSelected,
    required this.drafts,
    required this.onCopy,
    required this.onResume,
  });
  final VoidCallback onCopy;
  final ValueNotifier<MerchantOfferDraft?> drafts;
  final VoidCallback onResume;

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
    children: [
      const I18nText(
        'Toko Roti Sore · Medan',
        style: TextStyle(color: _muted, fontSize: 16),
      ),
      const SizedBox(height: PanganKitaSpacing.xs),
      const I18nText(
        'Pratinjau toko · data dan stok contoh',
        style: TextStyle(color: _muted, fontSize: 12),
      ),
      const SizedBox(height: PanganKitaSpacing.sm),
      I18nText(
        'Senin, 14 Desember 2026',
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: PanganKitaSpacing.sm),
      _OrderAlert(
        onTap: () => Navigator.pushReplacementNamed(
          context,
          AppRoutes.merchantOrdersPreview,
        ).ignore(),
      ),
      const SizedBox(height: PanganKitaSpacing.sm),
      const _ExpiryNotice(),
      const SizedBox(height: PanganKitaSpacing.lg),
      _SurplusTabs(selected: selected, onSelected: onSelected),
      const Divider(height: 1, color: PanganKitaColors.borderNeutral),
      const SizedBox(height: PanganKitaSpacing.lg),
      if (selected == 0)
        const _ActiveListings()
      else if (selected == 1)
        ValueListenableBuilder(
          valueListenable: drafts,
          builder: (context, draft, _) => draft == null
              ? _TabMessage(_labels(context).merchantSurplusDraftEmpty)
              : _ResumeDraft(onResume: onResume),
        )
      else
        _ClosedCopyExample(onCopy: onCopy),
    ],
  );
}

class _ActiveListings extends StatelessWidget {
  const new();

  static const ({int available, int reserved}) _croissant = (
    available: 3,
    reserved: 4,
  );
  static const ({int available, int reserved}) _bread = (
    available: 5,
    reserved: 2,
  );

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      children: [
        _SurplusItem(
          name: labels.merchantSurplusCroissant,
          symbol: PreviewPhoto.croissant,
          price: 'Rp15.000',
          oldPrice: 'Rp30.000',
          count: labels.merchantSurplusStock(
            _croissant.available,
            _croissant.reserved,
          ),
        ),
        const Divider(height: 28, color: PanganKitaColors.borderNeutral),
        _SurplusItem(
          name: labels.merchantSurplusChocolateBread,
          symbol: PreviewPhoto.chocolate,
          price: 'Rp10.000',
          oldPrice: 'Rp20.000',
          count: labels.merchantSurplusStock(_bread.available, _bread.reserved),
        ),
        const Divider(height: 28, color: PanganKitaColors.borderNeutral),
        const Row(
          children: [
            Icon(Icons.inventory_2_outlined, color: _muted, size: 18),
            SizedBox(width: 10),
            Expanded(
              child: I18nText(
                'Total 8 paket tersedia hari ini',
                style: TextStyle(color: _muted),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _OrderAlert extends StatelessWidget {
  const new({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFFFFF0C7),
    borderRadius: _cardRadius,
    child: InkWell(
      onTap: onTap,
      borderRadius: _cardRadius,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          children: [
            Icon(Icons.shopping_bag_outlined, color: Color(0xFF884316)),
            SizedBox(width: 8),
            Expanded(child: _OrderAlertMessage()),
            I18nText(
              'Lihat',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF884316),
              ),
            ),
            SizedBox(width: 4),
            Icon(Icons.arrow_forward, size: 18, color: Color(0xFF884316)),
          ],
        ),
      ),
    ),
  );
}

class _OrderAlertMessage extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = context.i18n ?? lookupAppLocalizations(const Locale('id'));
    const queue = MerchantOrderExample.values;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labels.merchantOrdersQueueAlert(queue.length),
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF884316),
          ),
        ),
        Text(
          labels.merchantOrdersEarliest(queue.first.deadlineLabel(context)),
          style: const TextStyle(color: Color(0xFF884316)),
        ),
      ],
    );
  }
}

class _ExpiryNotice extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: PanganKitaSpacing.sm,
      vertical: PanganKitaSpacing.xs,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: PanganKitaColors.borderNeutral),
      borderRadius: _noticeRadius,
    ),
    child: const Row(
      children: [
        Icon(Icons.inventory_2_outlined, color: _muted, size: 18),
        SizedBox(width: 10),
        Expanded(
          child: I18nText(
            '8 paket surplus berakhir pukul 20.00 WIB',
            style: TextStyle(color: _muted),
          ),
        ),
      ],
    ),
  );
}

class _SurplusTabs extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final tabs = [
      labels.merchantSurplusActiveTab,
      labels.merchantSurplusDraftTab,
      labels.merchantSurplusClosedTab,
    ];
    final buttons = [
      for (var index = 0; index < tabs.length; index++)
        _SurplusTabButton(
          label: tabs[index],
          selected: selected == index,
          onTap: () => onSelected(index),
        ),
    ];
    final enlarged = MediaQuery.textScalerOf(context).scale(1) > _tabWrapScale;
    if (enlarged) {
      return Wrap(alignment: WrapAlignment.center, children: buttons);
    }
    return Row(
      children: [for (final button in buttons) Expanded(child: button)],
    );
  }
}

class _SurplusTabButton extends StatelessWidget {
  const new({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      selected: selected,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected ? _green : Colors.transparent,
              width: _selectedIndicatorHeight,
            ),
          ),
        ),
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: PanganKitaSpacing.sm,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: PanganKitaTheme.emphasisFontFamily,
              color: selected ? _green : _muted,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    ),
  );
}

class _SurplusItem extends StatelessWidget {
  const new({
    required this.name,
    required this.symbol,
    required this.price,
    required this.oldPrice,
    required this.count,
  });

  final String name;
  final PreviewPhoto symbol;
  final String price;
  final String oldPrice;
  final String count;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      PreviewThumbnail(symbol, size: _photoWidth),
      const SizedBox(width: 12),
      Expanded(
        child: _SurplusItemDetails(
          name: name,
          price: price,
          oldPrice: oldPrice,
          count: count,
        ),
      ),
      PopupMenuButton<String>(
        tooltip: translateDisplayText(context, 'Opsi penawaran contoh'),
        onSelected: (_) => DemoNotice.show(
          context,
          'Mengelola penawaran belum tersedia dalam pratinjau ini.',
        ),
        itemBuilder: (context) => [
          const PopupMenuItem(value: 'edit', child: I18nText('Edit penawaran')),
        ],
      ),
    ],
  );
}

class _SurplusItemDetails extends StatelessWidget {
  const new({
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.count,
  });

  final String name;
  final String price;
  final String oldPrice;
  final String count;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        name,
        style: const TextStyle(
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontWeight: FontWeight.w700,
          color: _ink,
          fontSize: 16,
        ),
      ),
      const SizedBox(height: 3),
      _SurplusPrices(price: price, oldPrice: oldPrice),
      const SizedBox(height: PanganKitaSpacing.xs),
      Text(count, style: const TextStyle(color: _ink, fontSize: 13)),
      const SizedBox(height: PanganKitaSpacing.xs),
      const Row(
        children: [
          Icon(Icons.schedule, size: 15, color: _muted),
          SizedBox(width: PanganKitaSpacing.xs),
          Flexible(
            child: I18nText(
              'Ambil 18.00–20.00 WIB',
              style: TextStyle(
                color: _muted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

class _SurplusPrices extends StatelessWidget {
  const new({required this.price, required this.oldPrice});

  final String price;
  final String oldPrice;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: _priceGap,
    runSpacing: PanganKitaSpacing.xs,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(
        price,
        style: const TextStyle(
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontWeight: FontWeight.w700,
          color: _green,
        ),
      ),
      Text(
        oldPrice,
        style: const TextStyle(
          decoration: TextDecoration.lineThrough,
          color: _muted,
          fontSize: 11,
        ),
      ),
      const _SurplusSavingsBadge(),
    ],
  );
}

class _SurplusSavingsBadge extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: PanganKitaColors.positiveSurface,
      borderRadius: _cardRadius,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: PanganKitaSpacing.xs,
      vertical: 2,
    ),
    child: const I18nText(
      'Hemat 50%',
      style: TextStyle(
        color: _green,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _TabMessage extends StatelessWidget {
  const new(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 34),
    child: Text(
      label,
      textAlign: TextAlign.center,
      style: const TextStyle(color: _muted),
    ),
  );
}

class _SurplusPreviewMenu extends StatelessWidget {
  const new({required this.onOpen});
  final ValueChanged<_Preview> onOpen;
  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return PopupMenuButton<_Preview>(
      tooltip: copy.merchantFailureMenu,
      onSelected: onOpen,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _Preview.failure,
          child: Text(copy.merchantFailureEntry),
        ),
        PopupMenuItem(
          value: _Preview.empty,
          child: Text(copy.merchantEmptyEntry),
        ),
      ],
    );
  }
}

class _ClosedCopyExample extends StatelessWidget {
  const new({required this.onCopy});

  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const ExcludeSemantics(
            child: PreviewThumbnail(PreviewPhoto.croissant, size: 48),
          ),
          title: Text(labels.merchantCopySampleName),
          subtitle: Text(labels.merchantCopyClosedSample),
        ),
        const SizedBox(height: PanganKitaSpacing.sm),
        OutlinedButton(
          onPressed: onCopy,
          child: Text(labels.merchantCopyEntry, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}
