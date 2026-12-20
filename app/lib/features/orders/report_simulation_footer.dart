part of 'order_report_preview_page.dart';

class _ReportSimulationFooter extends StatelessWidget {
  const new({
    required this.simulation,
    required this.onPrimary,
    required this.onDraft,
  });

  final _ReportSimulation simulation;
  final VoidCallback onPrimary;
  final VoidCallback onDraft;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (simulation != _ReportSimulation.attachmentFailed &&
            simulation != _ReportSimulation.none) ...[
          _SimulationNotice(simulation),
          const SizedBox(height: _gap),
        ],
        if (simulation == _ReportSimulation.sending)
          const _ReportSimulatedProgress()
        else
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(kMinInteractiveDimension),
              padding: const EdgeInsets.symmetric(
                horizontal: _gap,
                vertical: 12,
              ),
              textStyle: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            onPressed: onPrimary,
            child: Text(_action(labels), textAlign: TextAlign.center),
          ),
        if (simulation == _ReportSimulation.sendFailed ||
            simulation == _ReportSimulation.attachmentFailed) ...[
          const SizedBox(height: _gap),
          OutlinedButton(
            onPressed: onDraft,
            child: Text(
              labels.orderReportDemoKeepDraft,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }

  String _action(AppLocalizations labels) => switch (simulation) {
    _ReportSimulation.none => labels.reportValidate,
    _ReportSimulation.sendFailed => labels.orderReportDemoRetrySend,
    _ReportSimulation.attachmentFailed =>
      labels.orderReportDemoSendWithoutPhoto,
    _ => labels.orderReportDemoStart,
  };
}

class _SimulationNotice extends StatelessWidget {
  const new(this.simulation);

  final _ReportSimulation simulation;

  static const _hintIconSize = 16.0;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      children: [
        Icon(
          simulation == _ReportSimulation.sendFailed
              ? Icons.wifi_off_outlined
              : Icons.info_outline,
          color: _muted,
          size: _hintIconSize,
        ),
        const SizedBox(width: _gap),
        Expanded(
          child: Text(
            _hint(_labels(context)),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _muted),
          ),
        ),
      ],
    ),
  );

  String _hint(AppLocalizations labels) => switch (simulation) {
    _ReportSimulation.sending => labels.orderReportDemoProgressHint,
    _ReportSimulation.sendFailed => labels.orderReportDemoRetryHint,
    _ => labels.orderReportResolutionNote,
  };
}

class _ReportSimulatedProgress extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    onPressed: null,
    style: FilledButton.styleFrom(
      disabledBackgroundColor: PanganKitaColors.brandPrimaryStrong,
      disabledForegroundColor: Colors.white,
    ),
    icon: ExcludeSemantics(
      child: SizedBox.square(
        dimension: _reportProgressSize,
        child: CircularProgressIndicator(
          color: Colors.white,
          strokeWidth: _reportProgressStroke,
          value: MediaQuery.disableAnimationsOf(context)
              ? _reportStillProgress
              : null,
        ),
      ),
    ),
    label: Text(
      _labels(context).orderReportDemoSending,
      textAlign: TextAlign.center,
    ),
  );
}

const _warningTintOpacity = 0.12;
const _warningTextOpacity = 0.62;

const _reportProgressSize = 20.0;
const _reportProgressStroke = 2.0;
const _reportStillProgress = 0.68;

class _ReportSendFailure extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final background = Color.alphaBlend(
      PanganKitaColors.danger.withValues(alpha: _warningTintOpacity),
      PanganKitaColors.surfaceWarm,
    );
    final emphasis = Color.alphaBlend(
      PanganKitaColors.danger.withValues(alpha: _warningTextOpacity),
      PanganKitaColors.inkDeep,
    );
    return Semantics(
      liveRegion: true,
      child: Card(
        color: background,
        margin: const EdgeInsets.only(bottom: _gap),
        child: Padding(
          padding: const EdgeInsets.all(PanganKitaSpacing.xs),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline, color: emphasis),
              const SizedBox(width: _gap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      labels.orderReportDemoSendFailed,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(color: emphasis),
                    ),
                    Text(
                      labels.orderReportDemoFailureRetains,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportDemoMenu extends StatelessWidget {
  const new({required this.enabled, required this.onSelected});

  final bool enabled;
  final ValueChanged<_ReportDemoChoice> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return PopupMenuButton<_ReportDemoChoice>(
      enabled: enabled,
      tooltip: labels.orderReportDemoOptions,
      onSelected: onSelected,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _ReportDemoChoice.normal,
          child: Text(labels.orderReportDemoNormal),
        ),
        PopupMenuItem(
          value: _ReportDemoChoice.send,
          child: Text(labels.orderReportDemoSendOption),
        ),
        PopupMenuItem(
          value: _ReportDemoChoice.attachment,
          child: Text(labels.orderReportDemoPhotoOption),
        ),
      ],
    );
  }
}
