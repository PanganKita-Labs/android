part of 'order_report_status_page.dart';

const _markerSize = 26.0;
const _connectorWidth = 2.0;

class _ReportTimeline extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _ReportStep(stage: _ReportStage.received),
      _ReportStep(stage: _ReportStage.review),
      _ReportStep(stage: _ReportStage.decision),
    ],
  );
}

class _ReportStep extends StatelessWidget {
  const new({required this.stage});

  final _ReportStage stage;

  @override
  Widget build(BuildContext context) {
    final isLast = stage == _ReportStage.decision;
    final isReceived = stage == _ReportStage.received;
    return Stack(
      children: [
        if (!isLast)
          PositionedDirectional(
            start: (_markerSize - _connectorWidth) / 2,
            top: _markerSize + PanganKitaSpacing.xs,
            bottom: PanganKitaSpacing.xs,
            width: _connectorWidth,
            child: ColoredBox(
              color: isReceived ? _green : PanganKitaColors.borderNeutral,
            ),
          ),
        Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : _gutter),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                stage.icon,
                size: _markerSize,
                color: isLast ? _muted : _green,
              ),
              const SizedBox(width: _gutter),
              Expanded(child: _ReportStepText(stage: stage)),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReportStepText extends StatelessWidget {
  const new({required this.stage});

  final _ReportStage stage;

  @override
  Widget build(BuildContext context) {
    final note = stage.note;
    final isPending = stage == _ReportStage.decision;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        I18nText(
          stage.label,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: isPending ? _muted : _ink),
        ),
        I18nText(stage.detail, style: const TextStyle(color: _muted)),
        if (note case final text?) ...[
          const SizedBox(height: PanganKitaSpacing.xs),
          I18nText(text),
        ],
      ],
    );
  }
}

enum _ReportStage {
  received(Icons.check_circle, 'Laporan diterima', '14 Des · 19.32 WIB'),
  review(
    Icons.radio_button_checked,
    'Bukti sedang diperiksa',
    '14 Des · 19.40 WIB',
    'Dalam contoh ini, rincian diperiksa bersama toko.',
  ),
  decision(
    Icons.radio_button_unchecked,
    'Keputusan laporan',
    'Belum ada keputusan dalam contoh ini.',
  );

  new(this.icon, this.label, this.detail, [this.note]);

  final IconData icon;
  final String label;
  final String detail;
  final String? note;
}
