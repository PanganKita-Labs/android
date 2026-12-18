import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const double _gap = PanganKitaSpacing.sm;
const double _gutter = PanganKitaSpacing.md;
const double _sectionGap = PanganKitaSpacing.lg;
const _minDetailsLength = 10;
const _detailsMinLines = 3;
const _detailsMaxLines = 5;
const _detailsHelperMaxLines = 3;
const _detailsErrorMaxLines = 3;

enum _Issue { quality, wrongOrder, pickup }

enum _Resolution { replacement, refund }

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

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          _ReportHeader(title: _labels(context).orderReportTitle),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          Expanded(
            child: Form(
              key: _form,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(_gutter),
                child: _ReportFields(food: widget.food, onCheck: _checkForm),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  void _checkForm() {
    FocusManager.instance.primaryFocus?.unfocus();
    final errors = _form.currentState?.validateGranularly();
    if (errors == null) {
      return;
    }
    if (errors.isNotEmpty) {
      Scrollable.ensureVisible(errors.first.context).ignore();
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(_labels(context).orderReportChecked)),
      );
  }
}

class _ReportFields extends StatelessWidget {
  const new({required this.food, required this.onCheck});

  final DemoFood food;
  final VoidCallback onCheck;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SampleOrder(food: food),
        const SizedBox(height: _gap),
        Text(labels.orderReportOffline),
        const SizedBox(height: _sectionGap),
        _ReportChoices<_Issue>(
          title: labels.orderReportIssue,
          options: {
            _Issue.quality: labels.orderReportQuality,
            _Issue.wrongOrder: labels.uiIncorrectOrder,
            _Issue.pickup: labels.orderReportPickup,
          },
          missing: labels.orderReportChooseIssue,
        ),
        const SizedBox(height: _sectionGap),
        const _ReportDetails(),
        const SizedBox(height: _sectionGap),
        const _SampleAttachment(),
        const SizedBox(height: _sectionGap),
        _ReportChoices<_Resolution>(
          title: labels.orderReportResolution,
          options: {
            _Resolution.replacement: labels.orderReportReplacement,
            _Resolution.refund: labels.orderReportRefund,
          },
          missing: labels.orderReportChooseResolution,
        ),
        const SizedBox(height: _gutter),
        Text(labels.orderReportResolutionNote),
        const SizedBox(height: _gutter),
        FilledButton(
          onPressed: onCheck,
          child: Text(labels.orderReportCheck, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _ReportHeader extends StatelessWidget {
  const new({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: _gap, vertical: _gutter),
    child: Row(
      children: [
        const BackButton(),
        const SizedBox(width: _gap),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: PanganKitaColors.inkDeep),
            ),
          ),
        ),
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
      padding: const EdgeInsets.all(_gutter),
      child: Row(
        children: [
          const Icon(
            Icons.shopping_bag_outlined,
            color: PanganKitaColors.brandPrimaryStrong,
          ),
          const SizedBox(width: _gutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_labels(context).orderReportSampleOrder),
                I18nText(
                  food.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                I18nText(food.merchant),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _ReportHeading extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(label, style: Theme.of(context).textTheme.titleMedium),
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
            children: ListTile.divideTiles(
              color: PanganKitaColors.borderNeutral,
              tiles: [
                for (final option in options.entries)
                  RadioListTile<T>(
                    value: option.key,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      option.value,
                      style: TextStyle(
                        color: PanganKitaColors.inkDeep,
                        fontWeight: field.value == option.key
                            ? FontWeight.w700
                            : FontWeight.normal,
                      ),
                    ),
                    selected: field.value == option.key,
                  ),
              ],
            ).toList(),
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

    return TextFormField(
      minLines: _detailsMinLines,
      maxLines: _detailsMaxLines,
      enableIMEPersonalizedLearning: false,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.newline,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        alignLabelWithHint: true,
        labelText: labels.orderReportDetails,
        helperText: labels.orderReportMinimum(_minDetailsLength),
        helperMaxLines: _detailsHelperMaxLines,
        errorMaxLines: _detailsErrorMaxLines,
      ),
      validator: (value) =>
          (value?.trim().characters.length ?? 0) < _minDetailsLength
          ? labels.orderReportMinimum(_minDetailsLength)
          : null,
    );
  }
}

class _SampleAttachment extends StatefulWidget {
  const new();

  @override
  State<_SampleAttachment> createState() => _SampleAttachmentState();
}

class _SampleAttachmentState extends State<_SampleAttachment> {
  bool _added = false;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ReportHeading(labels.orderReportPhoto),
        const SizedBox(height: _gap),
        if (_added)
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.image_outlined),
              title: Text(labels.orderReportSamplePhoto),
              trailing: IconButton(
                tooltip: labels.orderReportRemovePhoto,
                onPressed: () => setState(() => _added = false),
                icon: const Icon(Icons.delete_outline),
              ),
            ),
          )
        else
          OutlinedButton.icon(
            onPressed: () => setState(() => _added = true),
            icon: const Icon(Icons.add),
            label: Text(labels.orderReportAddPhoto),
          ),
      ],
    );
  }
}

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));
