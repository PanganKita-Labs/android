import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/buyer_orders.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'report_attachment_failure.dart';
part 'report_compact_attachment.dart';
part 'report_simulation_footer.dart';

const double _gap = PanganKitaSpacing.sm;
const double _gutter = PanganKitaSpacing.md;
const _minDetailsLength = 10;
const _detailsMinLines = 2;
const _firstReference = 241;
const _referenceLength = 4;
const _sampleProductSize = 60.0;
const _choiceLabelSize = 14.0;
const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const _reportSimulationDelay = Duration(seconds: 3);
const _detailsMaxLines = 5;
const _detailsHelperMaxLines = 3;
const _detailsErrorMaxLines = 3;

enum _Issue { quality, wrongOrder, pickup }

enum _Resolution { replacement, refund }

enum _ReportSimulation { none, ready, sending, sendFailed, attachmentFailed }

enum _ReportDemoChoice { normal, send, attachment }

/// Form for a local issue. No device file or remote service is accessed.
class OrderReportPreviewPage extends StatefulWidget {
  /// Retains the order when opened from history.
  const new({required this.food, this.order, super.key});

  /// First listing from the order.
  final DemoFood food;

  /// Specific purchase being reported.
  final MockOrder? order;

  @override
  State<OrderReportPreviewPage> createState() => _OrderReportPreviewPageState();
}

class _OrderReportPreviewPageState extends State<OrderReportPreviewPage> {
  final _form = GlobalKey<FormState>();
  final _scroll = ScrollController();
  _ReportSimulation _simulation = _ReportSimulation.none;
  bool _hasIllustration = false;
  Timer? _attempt;
  final _draft = _Draft();
  bool _failAttempt = false;

  @override
  void dispose() {
    _attempt?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sending = _simulation == _ReportSimulation.sending;
    final receipt = currentOrder(context, widget.food, widget.order);
    if (receipt == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: I18nText('Tidak ada pesanan yang cocok.')),
      );
    }
    final footer = _ReportSimulationFooter(
      simulation: _simulation,
      onPrimary: _checkForm,
      onDraft: _keepDraft,
    );
    return _ReportLayout(
      footer: footer,
      header: _ReportHeader(
        title: _labels(context).orderReportTitle,
        contextLabel: '${receipt.id} · ${receipt.food.merchant}',
        menu: _ReportDemoMenu(enabled: !sending, onSelected: _choosePreview),
      ),
      formKey: _form,
      scroll: _scroll,
      fields: _ReportFields(
        order: receipt,
        draft: _draft,
        simulation: _simulation,
        attachment: _SampleAttachment(
          added: _hasIllustration,
          simulation: _simulation,
          onChange: _changeIllustration,
          onRetry: _retryIllustration,
        ),
      ),
    );
  }

  void _choosePreview(_ReportDemoChoice choice) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _failAttempt = choice != _ReportDemoChoice.normal;
      _simulation = switch (choice) {
        _ReportDemoChoice.normal => _ReportSimulation.none,
        _ReportDemoChoice.send => _ReportSimulation.ready,
        _ReportDemoChoice.attachment => _ReportSimulation.attachmentFailed,
      };
      if (choice == _ReportDemoChoice.attachment) {
        _hasIllustration = true;
      }
    });
  }

  void _changeIllustration(bool added) => setState(() {
    _hasIllustration = added;
    if (_simulation == _ReportSimulation.attachmentFailed) {
      _simulation = _ReportSimulation.ready;
    }
  });

  void _retryIllustration() {
    _changeIllustration(true);
    _failAttempt = false;
    _notice(translateDisplayText(context, 'Foto siap dilampirkan.'));
  }

  void _keepDraft() {
    _choosePreview(_ReportDemoChoice.normal);
    _notice(_labels(context).orderReportDemoDraftKept);
  }

  void _checkForm() {
    if (_simulation == _ReportSimulation.sending) {
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    final errors = _form.currentState?.validateGranularly();
    if (errors == null) {
      return;
    }
    if (errors.isNotEmpty) {
      Scrollable.ensureVisible(errors.first.context).ignore();
      return;
    }
    if (_simulation == _ReportSimulation.none) {
      setState(() => _simulation = _ReportSimulation.ready);
      _notice(translateDisplayText(context, 'Isian sudah lengkap.'));
      return;
    }
    if (_failAttempt) {
      _simulateSend();
      return;
    }
    _submit().ignore();
  }

  Future<void> _submit() async {
    final session = DemoSession.read(context);
    final order = currentOrder(context, widget.food, widget.order);
    if (session == null ||
        order == null ||
        ModalRoute.isCurrentOf(context) != true) {
      _showSendFailure();
      return;
    }
    _form.currentState?.save();
    if (!session.reports.containsKey(order.id)) {
      final number = _firstReference + session.reports.length;
      session.saveReport(order.id, (
        id: 'LP-${number.toString().padLeft(_referenceLength, '0')}',
        details: _draft.details,
        issue: _draft.issue,
        refund: _draft.refund,
        photo: _hasIllustration,
        reply: null,
        closed: false,
      ));
    }
    if (!session.reports.containsKey(order.id)) {
      _showSendFailure();
      return;
    }
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final result = await Navigator.pushNamed<Object?>(
      context,
      AppRoutes.orderReportStatusPreview,
      arguments: order,
    );
    if (mounted && ModalRoute.isCurrentOf(context) == true) {
      Navigator.pop(context, result);
    }
  }

  void _simulateSend() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      if (_simulation == _ReportSimulation.attachmentFailed) {
        _hasIllustration = false;
      }
      _simulation = _ReportSimulation.sending;
    });
    _attempt = Timer(_reportSimulationDelay, _showSendFailure);
  }

  void _showSendFailure() {
    if (!mounted) {
      return;
    }
    _failAttempt = false;
    setState(() => _simulation = _ReportSimulation.sendFailed);
    if (_scroll.hasClients) {
      _scroll.jumpTo(0);
    }
  }

  void _notice(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _ReportLayout extends StatelessWidget {
  const new({
    required this.header,
    required this.footer,
    required this.formKey,
    required this.scroll,
    required this.fields,
  });
  static const _minRecoveryHeight = 460.0;
  final Widget header;
  final _ReportSimulationFooter footer;
  final GlobalKey<FormState> formKey;
  final ScrollController scroll;
  final Widget fields;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          header,
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          Expanded(child: LayoutBuilder(builder: _formBody)),
        ],
      ),
    ),
  );
  Widget _formBody(BuildContext context, BoxConstraints constraints) {
    final pin =
        footer.hasRecoveryActions &&
        constraints.maxHeight >=
            MediaQuery.textScalerOf(context).scale(_minRecoveryHeight);
    return Column(
      children: [
        Expanded(
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              controller: scroll,
              padding: const EdgeInsets.symmetric(
                horizontal: _gutter,
                vertical: PanganKitaSpacing.xs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: PanganKitaSpacing.md,
                children: [fields, if (!pin) footer],
              ),
            ),
          ),
        ),
        if (pin)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _gutter,
              vertical: _gap,
            ),
            child: footer,
          ),
      ],
    );
  }
}

class _Draft {
  String issue = '';
  String details = '';
  bool refund = false;
}

class _ReportFields extends StatelessWidget {
  const new({
    required this.order,
    required this.draft,
    required this.simulation,
    required this.attachment,
  });

  final MockOrder order;
  final _Draft draft;
  final _ReportSimulation simulation;
  final Widget attachment;

  @override
  Widget build(BuildContext context) {
    final sending = simulation == _ReportSimulation.sending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (simulation == _ReportSimulation.sendFailed)
          const _ReportSendFailure()
        else
          const SizedBox.shrink(),
        for (final line in order.lines) _SampleOrder(line: line),
        const SizedBox(height: _gap),
        ExcludeFocus(
          key: const ValueKey('report-inputs'),
          excluding: sending,
          child: AbsorbPointer(
            absorbing: sending,
            child: _ReportInputs(draft: draft, attachment: attachment),
          ),
        ),
      ],
    );
  }
}

class _ReportInputs extends StatelessWidget {
  const new({required this.attachment, required this.draft});
  final _Draft draft;

  final Widget attachment;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ReportChoices<_Issue>(
          onSaved: (issue) => draft.issue = switch (issue) {
            _Issue.quality => 'Kualitas makanan',
            _Issue.pickup => 'Masalah pengambilan',
            _ => 'Pesanan tidak sesuai',
          },
          title: labels.orderReportIssue,
          options: {
            _Issue.quality: labels.orderReportQuality,
            _Issue.wrongOrder: labels.uiIncorrectOrder,
            _Issue.pickup: labels.orderReportPickup,
          },
          missing: labels.orderReportChooseIssue,
        ),
        const SizedBox(height: PanganKitaSpacing.lg),
        _ReportDetails(draft: draft),
        const SizedBox(height: PanganKitaSpacing.lg),
        attachment,
        const SizedBox(height: PanganKitaSpacing.lg),
        _ReportChoices<_Resolution>(
          onSaved: (value) => draft.refund = value == _Resolution.refund,
          title: labels.orderReportResolution,
          options: {
            _Resolution.replacement: labels.orderReportReplacement,
            _Resolution.refund: labels.orderReportRefund,
          },
          missing: labels.orderReportChooseResolution,
        ),
      ],
    );
  }
}

class _ReportHeader extends StatelessWidget {
  const new({
    required this.title,
    required this.menu,
    required this.contextLabel,
  });

  final String title;
  final Widget menu;
  final String contextLabel;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: _gap,
      vertical: PanganKitaSpacing.xs,
    ),
    child: Row(
      children: [
        const BackButton(),
        const SizedBox(width: _gap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                contextLabel,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: _muted),
              ),
            ],
          ),
        ),
        menu,
      ],
    ),
  );
}

class _SampleOrder extends StatelessWidget {
  const new({required this.line});
  final MockLine line;
  DemoFood get food => line.food;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(_gap),
      child: Row(
        children: [
          PreviewThumbnail(
            PreviewPhoto.forProduct(food.id),
            size: _sampleProductSize,
          ),
          const SizedBox(width: _gap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _sampleTitle(context),
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(color: _ink),
                ),
                I18nText(food.merchant, style: const TextStyle(color: _muted)),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  String _sampleTitle(BuildContext context) {
    final title = translateDisplayText(context, food.title);
    return _labels(context).orderReportQuantityTitle(line.quantity, title);
  }
}

class _ReportHeading extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      label,
      style: Theme.of(context).textTheme.titleMedium
          ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
    ),
  );
}

class _ReportChoices<T> extends StatelessWidget {
  const new({
    required this.title,
    required this.options,
    required this.missing,
    required this.onSaved,
  });

  final String title;
  final Map<T, String> options;
  final String missing;
  final FormFieldSetter<T> onSaved;

  @override
  Widget build(BuildContext context) => FormField<T>(
    onSaved: onSaved,
    validator: (value) => value == null ? missing : null,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    builder: (field) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ReportHeading(title),
        RadioGroup<T>(
          groupValue: field.value,
          onChanged: field.didChange,
          child: Column(
            children: [
              for (final option in options.entries)
                RadioListTile<T>(
                  value: option.key,
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: _gap,
                  visualDensity: VisualDensity.compact,
                  title: Text(
                    option.value,
                    style: TextStyle(
                      color: PanganKitaColors.inkDeep,
                      fontSize: _choiceLabelSize,
                      fontWeight: field.value == option.key
                          ? FontWeight.w700
                          : FontWeight.normal,
                    ),
                  ),
                  selected: field.value == option.key,
                ),
            ],
          ),
        ),
        if (field.errorText case final error?)
          Semantics(
            liveRegion: true,
            child: Text(
              error,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    ),
  );
}

class _ReportDetails extends StatelessWidget {
  const new({required this.draft});
  final _Draft draft;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.xs,
      children: [
        ExcludeSemantics(child: _ReportHeading(labels.reportDetailsTitle)),
        Semantics(
          label: labels.reportDetailsTitle,
          child: TextFormField(
            onSaved: (value) => draft.details = value?.trim() ?? '',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: _ink),
            minLines: _detailsMinLines,
            maxLines: _detailsMaxLines,
            enableIMEPersonalizedLearning: false,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.newline,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.all(_gap),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF858F96)),
                borderRadius: BorderRadius.all(
                  Radius.circular(PanganKitaRadii.control),
                ),
              ),
              hintText: labels.reportHint,
              hintMaxLines: _detailsHelperMaxLines,
              errorMaxLines: _detailsErrorMaxLines,
            ),
            validator: (value) =>
                (value?.trim().characters.length ?? 0) < _minDetailsLength
                ? labels.orderReportMinimum(_minDetailsLength)
                : null,
          ),
        ),
      ],
    );
  }
}

class _SampleAttachment extends StatelessWidget {
  const new({
    required this.added,
    required this.simulation,
    required this.onChange,
    required this.onRetry,
  });

  final bool added;
  final _ReportSimulation simulation;
  final ValueChanged<bool> onChange;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('order-report-attachment'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ReportHeading(translateDisplayText(context, 'Foto · Opsional')),
        const SizedBox(height: PanganKitaSpacing.xs),
        if (simulation == _ReportSimulation.attachmentFailed)
          _ReportAttachmentFailure(
            onRetry: onRetry,
            onRemove: () => onChange(false),
          )
        else
          _ReportCompactAttachment(
            added: added,
            onChange: onChange,
            simulation: simulation,
          ),
      ],
    );
  }
}

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));
