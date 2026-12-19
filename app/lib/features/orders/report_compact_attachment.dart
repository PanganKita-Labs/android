part of 'order_report_preview_page.dart';

const _sampleAttachmentWidth = 104.0;
const _sampleAttachmentHeight = 56.0;
const _sampleAttachmentTouchSize = 48.0;

class _ReportCompactAttachment extends StatelessWidget {
  const new({
    required this.added,
    required this.onChange,
    required this.simulation,
  });

  final bool added;
  final _ReportSimulation simulation;
  final ValueChanged<bool> onChange;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final sending = simulation == _ReportSimulation.sending;
    final submitted = sending || simulation == _ReportSimulation.sendFailed;
    if (added && submitted) {
      return _ReportAttachmentSummary(
        onRemove: sending ? null : () => onChange(false),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: PanganKitaSpacing.xs,
      children: [
        Wrap(
          spacing: _gap,
          runSpacing: PanganKitaSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (added)
              _ReportAttachmentThumbnail(onRemove: () => onChange(false)),
            OutlinedButton.icon(
              style: _addButtonStyle,
              onPressed: added ? null : () => onChange(true),
              icon: const Icon(Icons.add),
              label: Text(
                labels.orderReportAddPhoto,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
        if (!submitted)
          Text(
            labels.orderReportAttachmentLimit,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _muted),
          ),
      ],
    );
  }

  ButtonStyle get _addButtonStyle => OutlinedButton.styleFrom(
    minimumSize: const Size(kMinInteractiveDimension, _sampleAttachmentHeight),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: _gap),
    disabledForegroundColor: _muted,
    side: BorderSide(
      color: added
          ? PanganKitaColors.borderNeutral
          : PanganKitaColors.brandPrimary,
    ),
  );
}

class _ReportAttachmentSummary extends StatelessWidget {
  const new({required this.onRemove});

  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final remove = onRemove;
    return Row(
      spacing: _gap,
      children: [
        if (remove == null)
          Semantics(
            image: true,
            label: labels.orderReportSamplePhoto,
            child: const PreviewThumbnail(
              PreviewPhoto.package,
              size: _sampleAttachmentHeight,
            ),
          )
        else
          _ReportAttachmentThumbnail(onRemove: remove),
        const Icon(
          Icons.check_circle_outline,
          color: PanganKitaColors.brandPrimaryStrong,
        ),
        Expanded(
          child: Text(
            labels.uiOrderReportStatusSampleAttachment,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: _ink),
          ),
        ),
      ],
    );
  }
}

class _ReportAttachmentThumbnail extends StatelessWidget {
  const new({required this.onRemove});

  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return SizedBox(
      width: _sampleAttachmentWidth,
      height: _sampleAttachmentHeight,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: PanganKitaColors.positiveSurface,
          borderRadius: BorderRadius.all(
            Radius.circular(PanganKitaRadii.control),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                image: true,
                label: labels.orderReportSamplePhoto,
                child: const PreviewThumbnail(
                  PreviewPhoto.package,
                  size: _sampleAttachmentHeight,
                ),
              ),
            ),
            IconButton(
              tooltip: labels.orderReportRemovePhoto,
              style: IconButton.styleFrom(
                minimumSize: const Size.square(_sampleAttachmentTouchSize),
              ),
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}
