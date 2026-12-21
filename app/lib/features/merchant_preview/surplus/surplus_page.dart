import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_catalog.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_example.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_management_page.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_order_example.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/market_fixtures.dart';
import 'package:pangankita/shared/models/mock_listing.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'merchant_surplus_listing.dart';
part 'surplus_closed_offers.dart';
part 'surplus_empty_preview.dart';
part 'surplus_list_preview.dart';
part 'surplus_load_failure_preview.dart';
part 'surplus_offline_preview.dart';

enum _Preview { failure, empty, loading, offline, online, role }

List<MockListing> _listings(BuildContext context) {
  final store = DemoSession.maybeOf(context);
  if (store != null) return store.listings;
  final fixtures = MarketFixtures.inventory();
  return [fixtures['croissant']!, fixtures['chocolate']!];
}

const _ink = Color(0xFF102638);
const _muted = Color(0xFF5F6874);
const _green = Color(0xFF096237);
const _cardRadius = BorderRadius.all(Radius.circular(13));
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
  const new({
    required this.offerDraft,
    required this.copyDraft,
    required this.session,
    super.key,
  });

  /// Store state shared across role switches.
  final MerchantPreviewSession session;

  /// Session draft owned by the application.
  final ValueNotifier<MerchantOfferDraft?> offerDraft;

  /// Separate copy draft owned by the same app session.
  final ValueNotifier<MerchantOfferCopyDraft?> copyDraft;
  @override
  State<SurplusPage> createState() => _SurplusPageState();
}

class _SurplusPageState extends State<SurplusPage> {
  MerchantPreviewSession get _session => widget.session;

  static const _closedTab = 2;

  int _tab = 0;
  _Preview? _preview;

  void _openStoreSetup() => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantStoreSetupPreview,
    arguments: _session,
  ).ignore();

  void _openOfferEditor() => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferEditorPreview,
    arguments: widget.offerDraft,
  ).ignore();

  void _openCopyDraft(MerchantCopyExample example) => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferCopyDraftPreview,
    arguments: example == MerchantCopyExample.bread
        ? (owner: widget.copyDraft, example: example)
        : widget.copyDraft,
  ).ignore();

  bool _openSavedDraft() {
    if (widget.offerDraft.value == null) return false;
    _openOfferEditor();
    return true;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final store = DemoSession.read(context);
    if (_session.initialized || store == null) return;
    _session.initialized = true;
    final listing = store.listings
        .where((item) => item.food.id == 'croissant')
        .firstOrNull;
    if (listing == null) return;
    final draft = merchantCatalogDraft(listing);
    widget.offerDraft.value ??= (
      details: draft.details,
      timing: null,
      ingredients: null,
      savedAt: draft.savedAt,
    );
  }

  void _openPreview(_Preview value) {
    if (value == _Preview.role) {
      _chooseRole();
      return;
    }
    if (value == _Preview.online) {
      _restoreTab(0);
      return;
    }
    _session.offline = value == _Preview.offline;
    setState(() => _preview = value);
  }

  void _chooseRole() {
    final dual = DemoSession.read(context)?.account.canSwitch ?? false;
    if (dual) {
      Navigator.pushNamed<void>(context, AppRoutes.chooseRole).ignore();
      return;
    }
    DemoSession.read(context)?.account.signOut();
    Navigator.pushNamedAndRemoveUntil<void>(
      context,
      AppRoutes.login,
      (_) => false,
    ).ignore();
  }

  void _openFreshOffer() => Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferEditorPreview,
    arguments: (owner: widget.offerDraft, startFresh: true),
  ).ignore();

  void _closePreview() => _restoreTab(_tab);

  void _restoreTab(int tab) => setState(() {
    _session.offline = false;
    _tab = tab;
    _preview = null;
  });

  void _handleBack() {
    if (_preview != null) {
      _closePreview();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      _chooseRole();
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
        onStore: _openStoreSetup,
        onPreview: _openPreview,
      ),
      body: SafeArea(
        child: switch (_preview ??
            (_tab == 0 && _listings(context).isEmpty ? _Preview.empty : null)) {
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
          _Preview.loading || _Preview.offline => _SurplusListPreview(
            offline: _preview == _Preview.offline,
            drafts: widget.offerDraft,
            onAdd: _openFreshOffer,
            onResume: _openOfferEditor,
            onTab: _restoreTab,
          ),
          null || _Preview.online || _Preview.role => _SurplusNormalPanel(
            session: _session,
            drafts: widget.offerDraft,
            selected: _tab,
            onSelected: (value) => setState(() => _tab = value),
            onCreate: _openOfferEditor,
            onCopy: _openCopyDraft,
          ),
        },
      ),
      bottomNavigationBar: MerchantBottomNavigation(
        session: _session,
        selectedIndex: 0,
      ),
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
          tooltip: translateDisplayText(context, 'Toko'),
          onPressed: onStore,
          icon: const Icon(Icons.storefront_outlined),
        ),
      ],
      _SurplusPreviewMenu(onOpen: onPreview, active: simulating),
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
    required this.session,
    required this.onCopy,
  });

  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback onCreate;
  final ValueChanged<MerchantCopyExample> onCopy;
  final MerchantPreviewSession session;
  final ValueNotifier<MerchantOfferDraft?> drafts;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: _SurplusOverview(
          session: session,
          selected: selected,
          onSelected: onSelected,
          drafts: drafts,
          onResume: onCreate,
          onCopy: onCopy,
        ),
      ),
      if (selected != _SurplusPageState._closedTab)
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

class _SurplusOverview extends StatefulWidget {
  const new({
    required this.selected,
    required this.onSelected,
    required this.drafts,
    required this.session,
    required this.onCopy,
    required this.onResume,
  });
  final ValueChanged<MerchantCopyExample> onCopy;
  final MerchantPreviewSession session;
  final ValueNotifier<MerchantOfferDraft?> drafts;
  final VoidCallback onResume;

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  State<_SurplusOverview> createState() => _SurplusOverviewState();
}

class _SurplusOverviewState extends State<_SurplusOverview> {
  void _openOrders() => Navigator.pushReplacementNamed(
    context,
    AppRoutes.merchantOrdersPreview,
    arguments: widget.session,
  ).ignore();

  void _manage(MockListing item) {
    if (item.food.id == 'croissant') {
      Navigator.pushNamed<void>(
        context,
        AppRoutes.merchantOfferManagementPreview,
        arguments: (
          example: MerchantOfferExample.croissant,
          session: widget.session,
        ),
      ).ignore();
      return;
    }
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => MerchantOfferManagementPage(
          example: null,
          listingId: item.food.id,
          session: widget.session,
        ),
      ),
    ).ignore();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
    children: [
      Text(
        merchantSubtitle(context),
        style: const TextStyle(color: _muted, fontSize: 16),
      ),
      const SizedBox(height: PanganKitaSpacing.sm),
      I18nText(
        'Senin, 14 Desember 2026',
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: PanganKitaSpacing.sm),
      if (widget.selected != _SurplusPageState._closedTab) ...[
        _OrderAlert(onTap: _openOrders),
        const SizedBox(height: PanganKitaSpacing.sm),
        const SizedBox(height: PanganKitaSpacing.xs),
      ],
      ValueListenableBuilder(
        valueListenable: widget.drafts,
        builder: (context, value, _) => _SurplusTabs(
          selected: widget.selected,
          onSelected: widget.onSelected,
          listings: _listings(context),
          hasDraft: value != null,
        ),
      ),
      const SizedBox(height: PanganKitaSpacing.md),
      if (widget.selected == 0)
        _ActiveListings(onManage: _manage)
      else if (widget.selected == 1)
        ValueListenableBuilder(
          valueListenable: widget.drafts,
          builder: (context, draft, _) => draft == null
              ? _TabMessage(_labels(context).merchantSurplusDraftEmpty)
              : _ResumeDraft(onResume: widget.onResume),
        )
      else
        _SurplusClosedOffers(onCopy: widget.onCopy, onOrders: _openOrders),
    ],
  );
}

class _ActiveListings extends StatelessWidget {
  const new({required this.onManage});
  final ValueChanged<MockListing> onManage;
  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final item in _listings(context)) ...[
          MerchantSurplusListing(
            name: item.food.title,
            symbol: merchantPhoto(item.food),
            onOpen: () => onManage(item),
            price: item.food.price,
            oldPrice: item.food.original,
            pickup: item.pickup,
            savings: item.food.savingPercent,
            count: copy.merchantSurplusStock(item.available, item.reserved),
          ),
          if (item.paused)
            Text(
              copy.merchantManagePaused,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          const SizedBox(height: PanganKitaSpacing.md),
        ],
      ],
    );
  }
}

class _OrderAlert extends StatelessWidget {
  const new({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFF105735),
    borderRadius: _cardRadius,
    child: InkWell(
      onTap: onTap,
      borderRadius: _cardRadius,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StockSummary(),
            Divider(color: Colors.white38, height: 14),
            Row(
              children: [
                Expanded(child: _OrderAlertMessage()),
                Icon(Icons.arrow_forward, color: Colors.white, size: 18),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _StockSummary extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) {
    final active = _listings(context)
        .where((item) => !item.paused && item.available > 0);
    final productLabel = translateDisplayText(context, 'produk aktif');
    final available = active.fold<int>(0, (sum, item) => sum + item.available);
    final deadlines = active.map((item) => item.food.pickupTime).toList()
      ..sort();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${active.length} $productLabel',
                style: const TextStyle(fontSize: 13, color: Colors.white),
              ),
            ),
            const Icon(
              Icons.inventory_2_outlined,
              color: Colors.white,
              size: 18,
            ),
          ],
        ),
        Text(
          _labels(context).publishedAvailable(available),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 21,
          ),
        ),
        if (deadlines.isNotEmpty)
          Text(
            "${translateDisplayText(context, 'Ambil hingga')} "
            '${deadlines.last} WIB',
            style: const TextStyle(color: Colors.white),
          ),
      ],
    );
  }
}

class _OrderAlertMessage extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = context.i18n ?? lookupAppLocalizations(const Locale('id'));
    final orders =
        DemoSession.maybeOf(context)?.merchantOrders ??
        MarketFixtures.initialOrders().where((o) => o.id.startsWith('TRS-'));
    final queue = merchantQueue(orders, OrderStage.preparing);
    final packages = queue.fold<int>(0, (sum, item) => sum + item.quantity);
    final earliest = queue.firstOrNull?.deadlineLabel(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labels.merchantOrdersQueueAlert(queue.length),
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        if (earliest != null)
          Text(
            '${labels.merchantFinalPackages(packages)} · '
            '${labels.merchantOrdersEarliest(earliest)}',
            style: const TextStyle(color: Colors.white),
          ),
      ],
    );
  }
}

class _SurplusTabs extends StatelessWidget {
  const new({
    required this.selected,
    required this.onSelected,
    required this.listings,
    required this.hasDraft,
  });
  final List<MockListing> listings;
  final bool hasDraft;

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final paused = listings.where((e) => e.paused).length;
    final active = listings.length - paused;
    final mixed =
        '${labels.merchantManageActive} $active · '
        '${labels.merchantManagePaused} $paused';
    final tabs = [
      if (paused == 0) '${labels.merchantManageActive} ($active)' else mixed,
      if (!hasDraft)
        labels.merchantEmptyTabDraft
      else
        labels.merchantSurplusDraftTab,
      labels.merchantSurplusClosedTab,
    ];
    final buttons = [
      for (var index = 0; index < tabs.length; index++)
        _SurplusTabButton(
          label: tabs[index],
          count: index == _SurplusPageState._closedTab
              ? MerchantCopyExample.values.length
              : null,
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

BoxDecoration _tabDecoration({required bool selected}) => BoxDecoration(
  color: selected ? PanganKitaColors.positiveSurface : null,
  border: Border(
    bottom: BorderSide(
      color: selected ? _green : Colors.transparent,
      width: _selectedIndicatorHeight,
    ),
  ),
);

class _SurplusTabButton extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final int? count;

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      selected: selected,
      child: DecoratedBox(
        decoration: _tabDecoration(selected: selected),
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: PanganKitaSpacing.sm,
            ),
          ),
          child: Wrap(
            spacing: PanganKitaSpacing.xs,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: PanganKitaTheme.emphasisFontFamily,
                  color: selected ? _green : _muted,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              if (count case final value?)
                Badge(
                  label: Text('$value'),
                  textColor: selected ? _green : _muted,
                  backgroundColor: PanganKitaColors.borderNeutral,
                ),
            ],
          ),
        ),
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
  const new({required this.onOpen, required this.active});
  final bool active;
  final ValueChanged<_Preview> onOpen;
  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return PopupMenuButton<_Preview>(
      tooltip: copy.merchantFailureMenu,
      onSelected: onOpen,
      itemBuilder: (context) => [
        if (active)
          const PopupMenuItem(value: _Preview.online, child: I18nText('Online'))
        else ...[
          if (DemoSession.read(context)?.account.canSwitch ?? false)
            const PopupMenuItem(
              value: _Preview.role,
              child: I18nText('Ganti peran'),
            ),
          PopupMenuItem(
            value: _Preview.failure,
            child: Text(copy.merchantFailureEntry),
          ),
          PopupMenuItem(
            value: _Preview.empty,
            child: Text(copy.merchantEmptyEntry),
          ),
          PopupMenuItem(
            value: _Preview.loading,
            child: Text(copy.merchantLoadingEntry),
          ),
          PopupMenuItem(
            value: _Preview.offline,
            child: Text(copy.merchantOfflineEntry),
          ),
        ],
      ],
    );
  }
}
