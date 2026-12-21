import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_example.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'merchant_offer_management_sections.dart';
part 'merchant_offer_management_details.dart';
part 'merchant_published_offer.dart';

/// Displays an illustrative merchant offer without modifying any listings.
class MerchantOfferManagementPage extends StatefulWidget {
  /// Opens the selected [example]; a supplied session keeps changes until exit.
  ///
  /// A missing example displays a recoverable message, not a fabricated offer.
  const new({required this.example, this.session, super.key});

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
  late final Set<MerchantOfferExample> _pausedOffers =
      widget.session?.paused ?? <MerchantOfferExample>{};
  bool get _paused => _pausedOffers.contains(widget.example);
  bool _noticeVisible = true;
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _setPaused({required bool paused}) {
    final offer = widget.example;
    if (offer == null) return;
    final changed = paused
        ? _pausedOffers.add(offer)
        : _pausedOffers.remove(offer);
    if (!changed) return;
    setState(() => _noticeVisible = true);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Future<void> _confirmPause() async {
    final offer = widget.example;
    if (offer == null) return;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _PauseConfirmation(reserved: offer.reserved),
    );
    if (mounted && confirmed == true) _setPaused(paused: true);
  }

  @override
  Widget build(BuildContext context) {
    final labels = context._offerLabels;
    final example = widget.example;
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
              onPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => _MerchantPublishedOffer(example: example),
                ),
              ).ignore(),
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
