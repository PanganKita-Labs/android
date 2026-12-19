part of 'order_report_preview_page.dart';

const _sampleAttachmentWidth = 96.0;
const _sampleAttachmentHeight = 56.0;
const _sampleAttachmentTouchSize = 48.0;
const _sampleAddTileWidth = 168.0;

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
    if (added && sending) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: Semantics(
          image: true,
          label: labels.orderReportSamplePhoto,
          child: const PreviewThumbnail(
            PreviewPhoto.package,
            size: _sampleAttachmentHeight,
          ),
        ),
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
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _sampleAddTileWidth),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, _sampleAttachmentHeight),
                ),
                onPressed: added ? null : () => onChange(true),
                icon: const Icon(Icons.add),
                label: Text(labels.orderReportAddPhoto),
              ),
            ),
          ],
        ),
        if (!sending && simulation != _ReportSimulation.sendFailed)
          Text(
            labels.orderReportAttachmentLimit,
            style: Theme.of(context).textTheme.bodySmall,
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
                  size: _sampleAttachmentTouchSize,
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
