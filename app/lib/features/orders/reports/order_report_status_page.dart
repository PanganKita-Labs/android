import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/buyer_orders.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'report_closed.dart';
part 'report_needs_information.dart';
part 'report_timeline.dart';

const double _gutter = PanganKitaSpacing.md;
const double _section = PanganKitaSpacing.lg;
const double _space = PanganKitaSpacing.sm;
const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _attachmentIconSize = 72.0;

/// Report details for the current buyer's local order.
class OrderReportStatusPage extends StatefulWidget {
  /// Opens a submitted report, or a standalone reference for isolated views.
  const new({super.key, this.order});

  /// Receipt this report covers.
  final MockOrder? order;

  @override
  State<OrderReportStatusPage> createState() => _OrderReportStatusPageState();
}

enum _ReportView { review, moreInfo, closed }

class _OrderReportStatusPageState extends State<OrderReportStatusPage> {
  _ReportView? _selected;
  BuyerReport _standalone = (
    id: 'LP-0241',
    details: 'Saya hanya menerima satu dari dua paket.',
    issue: '1 paket kurang',
    refund: true,
    photo: true,
    reply: null,
    closed: false,
  );

  @override
  Widget build(BuildContext context) {
    final session = DemoSession.maybeOf(context);
    final order = widget.order ?? sampleOrder(DemoFood.buns);
    final report = session == null
        ? _standalone
        : session.reports[widget.order?.id];
    if (report == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: I18nText('Tidak ada laporan untuk pesanan ini.'),
        ),
      );
    }
    final initial = !report.photo && report.reply == null
        ? _ReportView.moreInfo
        : _ReportView.review;
    final view = report.closed ? _ReportView.closed : _selected ?? initial;
    return _Case(
      order: order,
      report: report,
      onReply: (photo) => _reply(photo).ignore(),
      onSelected: (stage) => _select(stage).ignore(),
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            key: ValueKey(view),
            padding: const EdgeInsets.only(bottom: _section),
            children: [
              _ReportHeader(view: view),
              const Divider(color: PanganKitaColors.borderNeutral, height: 1),
              Padding(
                padding: const EdgeInsets.all(_gutter),
                child: switch (view) {
                  _ReportView.review => _ReviewContent(
                    onPreview: () => _showExampleAttachment(context),
                  ),
                  _ReportView.moreInfo => const _ReportNeedsInformation(),
                  _ReportView.closed => const _ReportClosed(),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save(BuyerReport report) {
    if (widget.order case final order?) {
      DemoSession.read(context)?.saveReport(order.id, report);
    } else {
      _standalone = report;
    }
    setState(() => _selected = _ReportView.review);
  }

  BuyerReport? get _report => widget.order == null
      ? _standalone
      : DemoSession.read(context)?.reports[widget.order?.id];

  Future<void> _select(_ReportView view) async {
    if (view != _ReportView.closed) {
      setState(() => _selected = view);
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const I18nText('Konfirmasi penerimaan'),
        content: const I18nText('Sudah menerima penyelesaian dari toko?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const I18nText('Kembali'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const I18nText('Konfirmasi'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    final report = _report;
    if (report == null || report.closed) return;
    _save((
      id: report.id,
      details: report.details,
      issue: report.issue,
      refund: report.refund,
      photo: report.photo,
      reply: report.reply,
      closed: true,
    ));
  }

  Future<void> _reply(bool photo) async {
    final reply = await showDialog<String>(
      context: context,
      builder: (context) => _ReplyDialog(photo: photo),
    );
    if (!mounted || reply == null) return;
    final report = _report;
    if (report == null || report.closed) return;
    _save((
      id: report.id,
      details: report.details,
      issue: report.issue,
      refund: report.refund,
      photo: photo || report.photo,
      reply: reply.isEmpty ? report.reply : reply,
      closed: false,
    ));
  }

  void _showExampleAttachment(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const I18nText('Lampiran'),
        content: const SingleChildScrollView(child: _AttachmentIllustration()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const I18nText('Tutup'),
          ),
        ],
      ),
    ).ignore();
  }
}

class _ReviewContent extends StatelessWidget {
  const new({required this.onPreview});

  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const _ReviewSummary(),
      const SizedBox(height: _section),
      const _ReportTimeline(),
      const SizedBox(height: _section),
      _RequestSummary(onPreview: onPreview),
      const SizedBox(height: _section),
      const _ReportActions(),
    ],
  );
}

class _ReportHeader extends StatelessWidget {
  const new({required this.view});

  final _ReportView view;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(_space),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BackButton(color: _ink),
        const SizedBox(width: _space),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: I18nText(
                  'Status laporan',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
                ),
              ),
              if (view == _ReportView.review) const _ExampleReportIdentity(),
            ],
          ),
        ),
        if (view != _ReportView.closed) _ReportPreviewMenu(view: view),
      ],
    ),
  );
}

class _Case extends InheritedWidget {
  const new({
    required this.order,
    required this.report,
    required this.onReply,
    required this.onSelected,
    required super.child,
  });
  final MockOrder order;
  final BuyerReport report;
  final ValueChanged<bool> onReply;
  final ValueChanged<_ReportView> onSelected;
  static _Case of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_Case>() ??
      (throw StateError('Report context missing'));
  String get amount => formatRupiah(order.lines.first.unitPrice);
  String request(BuildContext context) => report.refund
      ? '${translateDisplayText(context, 'Pengembalian dana')} · $amount'
      : translateDisplayText(context, 'Penggantian makanan');
  @override
  bool updateShouldNotify(_Case oldWidget) =>
      report != oldWidget.report || order != oldWidget.order;
}

class _ReplyDialog extends StatefulWidget {
  const new({required this.photo});
  final bool photo;
  @override
  State<_ReplyDialog> createState() => _ReplyDialogState();
}

class _ReplyDialogState extends State<_ReplyDialog> {
  String _text = '';
  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const I18nText('Tambahkan informasi'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.photo) const _AttachmentIllustration(),
          TextField(
            autofocus: !widget.photo,
            enableIMEPersonalizedLearning: false,
            onChanged: (value) => setState(() => _text = value.trim()),
            decoration: InputDecoration(
              labelText: translateDisplayText(context, 'Balasan'),
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const I18nText('Batal'),
      ),
      FilledButton(
        onPressed: widget.photo || _text.isNotEmpty
            ? () => Navigator.pop(context, _text)
            : null,
        child: const I18nText('Kirim'),
      ),
    ],
  );
}

class _ExampleReportIdentity extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) {
    final data = _Case.of(context);
    final name = data.order.food.title.replaceFirst(' (Isi 5 pcs)', '');
    final label = context.i18n?.buyerOrderLabel ?? 'Pesanan';
    final issue = translateDisplayText(context, data.report.issue);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${data.report.id} · $label ${data.order.id}',
          style: const TextStyle(color: _muted, fontSize: 12),
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        Text(
          '$name · $issue',
          style: const TextStyle(color: _green, fontSize: 12),
        ),
      ],
    );
  }
}

AppLocalizations _reportStrings(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

class _ReportPreviewMenu extends StatelessWidget {
  const new({required this.view});

  final _ReportView view;

  @override
  Widget build(BuildContext context) {
    final strings = _reportStrings(context);
    return PopupMenuButton<_ReportView>(
      tooltip: translateDisplayText(context, 'Opsi laporan'),
      initialValue: view,
      onSelected: _Case.of(context).onSelected,
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: _ReportView.review,
          child: I18nText('Sedang ditinjau'),
        ),
        PopupMenuItem(
          value: _ReportView.moreInfo,
          child: Text(strings.reportStatusNeedsInfo),
        ),
        const PopupMenuItem(
          value: _ReportView.closed,
          child: I18nText('Konfirmasi penerimaan'),
        ),
      ],
    );
  }
}

class _ReviewSummary extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => _ReportCard(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.find_in_page_outlined, color: _green, size: 32),
        const SizedBox(width: _gutter),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: I18nText(
                  'Sedang ditinjau',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(color: _green, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: PanganKitaSpacing.xs),
              I18nText(_Case.of(context).report.details),
              if (_Case.of(context).report.reply case final reply?) Text(reply),
            ],
          ),
        ),
      ],
    ),
  );
}

class _RequestSummary extends StatelessWidget {
  const new({required this.onPreview});

  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Semantics(
        header: true,
        child: I18nText(
          'Permintaan',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: _ink),
        ),
      ),
      const SizedBox(height: PanganKitaSpacing.xs),
      _ReportCard(
        padding: const EdgeInsets.symmetric(
          horizontal: _gutter,
          vertical: _space,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              _Case.of(context).request(context),
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: _ink),
            ),
            const SizedBox(height: PanganKitaSpacing.xs),
            const _PendingDecisionBadge(compact: true),
            if (_Case.of(context).report.photo)
              const Divider(
                color: PanganKitaColors.borderNeutral,
                height: _space,
              ),
            if (_Case.of(context).report.photo)
              Row(
                children: [
                  const Icon(Icons.attach_file, color: _ink),
                  const SizedBox(width: _space),
                  const Expanded(child: I18nText('1 lampiran')),
                  TextButton(
                    onPressed: onPreview,
                    child: const I18nText('Lihat'),
                  ),
                ],
              ),
          ],
        ),
      ),
    ],
  );
}

class _PendingDecisionBadge extends StatelessWidget {
  const new({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) => Chip(
    materialTapTargetSize: compact ? MaterialTapTargetSize.shrinkWrap : null,
    visualDensity: compact ? VisualDensity.compact : null,
    label: const I18nText(
      'Belum diputuskan',
      style: TextStyle(
        color: PanganKitaColors.attentionText,
        fontWeight: FontWeight.w700,
      ),
    ),
    avatar: const Icon(
      Icons.hourglass_bottom,
      color: PanganKitaColors.attentionText,
    ),
    backgroundColor: PanganKitaColors.urgencySurface,
    shape: const StadiumBorder(),
    side: BorderSide.none,
  );
}

class _ReportActions extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => PairedActions(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const I18nText(
          'Ada informasi tambahan?',
          style: TextStyle(color: _muted),
        ),
        const SizedBox(height: _space),
        OutlinedButton.icon(
          icon: const Icon(Icons.chat_bubble_outline),
          onPressed: () => _Case.of(context).onSelected(_ReportView.moreInfo),
          label: const I18nText('Tambahkan informasi'),
        ),
        const SizedBox(height: _space),
        TextButton(
          onPressed: () =>
              Navigator.pushNamed<void>(context, AppRoutes.support),
          child: const I18nText('Hubungi bantuan'),
        ),
      ],
    ),
  );
}

class _AttachmentIllustration extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => const Center(
    child: PreviewThumbnail(PreviewPhoto.package, size: _attachmentIconSize),
  );
}

class _ReportCard extends StatelessWidget {
  const new({
    required this.child,
    this.padding = const EdgeInsets.all(_gutter),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(padding: padding, child: child),
  );
}
