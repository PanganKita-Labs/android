import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'report_attachment_failure.dart';
part 'report_compact_attachment.dart';
part 'report_simulation_footer.dart';

const double _gap = PanganKitaSpacing.sm;
const double _gutter = PanganKitaSpacing.md;
const _minDetailsLength = 10;
const _detailsMinLines = 2;
const _sampleOrderQuantity = 1;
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

/// Shows the customer report form for a local order example only.
///
/// Input and the optional illustration are temporary. This page cannot
/// submit a case, access files, or request a replacement or refund.
class OrderReportPreviewPage extends StatefulWidget {
  /// Keeps [food] as context for the example while this route is open.
  const new({required this.food, super.key});

  /// Existing product fixture associated with the example order.
  final DemoFood food;

  @override
  State<OrderReportPreviewPage> createState() => _OrderReportPreviewPageState();
}

class _OrderReportPreviewPageState extends State<OrderReportPreviewPage> {
  final _form = GlobalKey<FormState>();
  final _scroll = ScrollController();
  _ReportSimulation _simulation = _ReportSimulation.none;
  bool _hasIllustration = false;
  Timer? _attempt;

  @override
  void dispose() {
    _attempt?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sending = _simulation == _ReportSimulation.sending;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _ReportHeader(
              title: _labels(context).orderReportTitle,
              contextLabel: _sampleReference(context),
              menu: _ReportDemoMenu(
                enabled: !sending,
                onSelected: _choosePreview,
              ),
            ),
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
            Expanded(
              child: Form(
                key: _form,
                child: SingleChildScrollView(
                  controller: _scroll,
                  padding: const EdgeInsets.symmetric(
                    horizontal: _gutter,
                    vertical: PanganKitaSpacing.xs,
                  ),
                  child: _ReportFields(
                    food: widget.food,
                    simulation: _simulation,
                    attachment: _SampleAttachment(
                      added: _hasIllustration,
                      simulation: _simulation,
                      onChange: _changeIllustration,
                      onRetry: _retryIllustration,
                    ),
                    actions: _ReportSimulationFooter(
                      simulation: _simulation,
                      onPrimary: _checkForm,
                      onDraft: _keepDraft,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _sampleReference(BuildContext context) =>
      _labels(context).reportLocal('DEMO-${widget.food.id.toUpperCase()}');

  void _choosePreview(_ReportDemoChoice choice) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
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
    _notice(_labels(context).orderReportDemoPhotoReady);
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
      _notice(_labels(context).orderReportChecked);
      return;
    }
    _simulateSend();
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

class _ReportFields extends StatelessWidget {
  const new({
    required this.food,
    required this.simulation,
    required this.attachment,
    required this.actions,
  });

  final DemoFood food;
  final _ReportSimulation simulation;
  final Widget attachment;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final editing =
        simulation == _ReportSimulation.none ||
        simulation == _ReportSimulation.ready;
    final sending = simulation == _ReportSimulation.sending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (simulation == _ReportSimulation.sendFailed)
          const _ReportSendFailure()
        else
          const SizedBox.shrink(),
        _SampleOrder(food: food),
        const SizedBox(height: _gap),
        ExcludeFocus(
          key: const ValueKey('report-inputs'),
          excluding: sending,
          child: AbsorbPointer(
            absorbing: sending,
            child: _ReportInputs(
              attachment: attachment,
              compact: simulation != _ReportSimulation.none,
            ),
          ),
        ),
        const SizedBox(height: PanganKitaSpacing.xs),
        if (editing) ...[
          Text(
            simulation == _ReportSimulation.none
                ? labels.reportLocalHint
                : labels.orderReportDemoOffline,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _muted),
          ),
          const SizedBox(height: 12),
        ],
        actions,
      ],
    );
  }
}

class _ReportInputs extends StatelessWidget {
  const new({required this.attachment, required this.compact});
  final bool compact;

  final Widget attachment;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ReportChoices<_Issue>(
          title: labels.orderReportIssue,
          options: {
            _Issue.quality: labels.orderReportQuality,
            _Issue.wrongOrder: labels.uiIncorrectOrder,
            _Issue.pickup: labels.orderReportPickup,
          },
          missing: labels.orderReportChooseIssue,
        ),
        SizedBox(height: compact ? PanganKitaSpacing.xs : PanganKitaSpacing.md),
        const _ReportDetails(),
        SizedBox(height: compact ? PanganKitaSpacing.xs : PanganKitaSpacing.md),
        attachment,
        SizedBox(height: compact ? PanganKitaSpacing.xs : PanganKitaSpacing.md),
        _ReportChoices<_Resolution>(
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
  const new({required this.food});

  final DemoFood food;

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
    return _labels(context)
        .orderReportQuantityTitle(_sampleOrderQuantity, title);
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
  });

  final String title;
  final Map<T, String> options;
  final String missing;

  @override
  Widget build(BuildContext context) => FormField<T>(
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
  const new();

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
    final labels = _labels(context);

    return Column(
      key: const ValueKey('order-report-attachment'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ReportHeading(labels.reportPhotoTitle),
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
