import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_catalog.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_example.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/mock_listing.dart';
import 'package:pangankita/shared/paired_actions.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'merchant_offer_management_details.dart';
part 'merchant_offer_management_sections.dart';
part 'merchant_published_offer.dart';

/// Manages a store-owned listing and its unreserved stock.
class MerchantOfferManagementPage extends StatefulWidget {
  /// Opens the selected [example]; a supplied session keeps changes until exit.
  ///
  /// A missing example displays a recoverable message, not a fabricated offer.
  const new({
    required this.example,
    this.session,
    this.listingId,
    this.published = false,
    super.key,
  });

  /// Catalog entry created during this app session.
  final String? listingId;

  /// Whether the listing has just been published.
  final bool published;

  /// The local example selected in Surplus, or null for an invalid route.
  final MerchantOfferExample? example;

  /// In-memory merchant tab session, if opened from the list.
  final MerchantPreviewSession? session;

  @override
  State<MerchantOfferManagementPage> createState() =>
      _MerchantOfferManagementPageState();
}

class _MerchantOfferManagementPageState
    extends State<MerchantOfferManagementPage> {
  DemoSession? _local;
  late final DemoSession _store =
      DemoSession.read(context) ?? (_local = DemoSession());
  String? get _id => widget.listingId ?? widget.example?.name;
  MockListing? _listing(DemoSession store) =>
      store.listings.where((item) => item.food.id == _id).firstOrNull;

  bool get _paused => _listing(_store)?.paused ?? false;
  bool _noticeVisible = true;
  final _scroll = ScrollController();

  @override
  void dispose() {
    _local?.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _setPaused({required bool paused}) {
    final offer = _listing(_store);
    if (offer == null || !_store.pause(offer.food.id, paused: paused)) return;
    setState(() => _noticeVisible = true);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Future<void> _confirmPause() async {
    final offer = _listing(_store);
    if (offer == null) return;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _PauseConfirmation(offer),
    );
    if (mounted && confirmed == true) _setPaused(paused: true);
  }

  void _preview(MockListing example) => Navigator.push<void>(
    context,
    MaterialPageRoute<void>(
      builder: (_) =>
          _MerchantPublishedOffer(example: example, session: widget.session),
    ),
  ).ignore();

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final example = _listing(DemoSession.maybeOf(context) ?? _store);
    if (example != null && widget.published) {
      return _MerchantPublishedOffer(example: example, session: widget.session);
    }
    final togglePaused = _paused
        ? () => _setPaused(paused: false)
        : _confirmPause;
    return Scaffold(
      backgroundColor: PanganKitaColors.surfaceWarm,
      appBar: AppBar(
        title: Text(labels.merchantManageTitle, maxLines: 2),
        toolbarHeight: MediaQuery.textScalerOf(context).scale(kToolbarHeight),
        actions: [
          if (example != null && !_paused)
            IconButton(
              tooltip: labels.publishedEntry,
              icon: const Icon(Icons.preview_outlined),
              onPressed: () => _preview(example),
            ),
        ],
      ),
      body: SafeArea(
        child: example == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(PanganKitaSpacing.md),
                  child: Text(labels.merchantManageUnavailable),
                ),
              )
            : _MerchantOfferManagementSections(
                scroll: _scroll,
                onEdit: () => _editOffer(context, widget.session, example),
                example: example,
                paused: _paused,
                noticeVisible: _noticeVisible,
                onDismiss: () => setState(() => _noticeVisible = false),
                onToggle: togglePaused,
              ),
      ),
    );
  }
}

extension on BuildContext {
  AppLocalizations get _offerLabels =>
      AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale('id'));
}

void _editOffer(
  BuildContext context,
  MerchantPreviewSession? session,
  MockListing listing,
) {
  if (session == null) return;
  final editor = session.edit(
    listing.food.id,
    () => merchantCatalogDraft(listing),
  )..syncStock(listing.available);
  Navigator.pushNamed<void>(
    context,
    AppRoutes.merchantOfferEditorPreview,
    arguments: editor,
  ).ignore();
}
