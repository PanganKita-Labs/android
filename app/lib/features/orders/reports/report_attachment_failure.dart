part of 'order_report_preview_page.dart';

const _attachmentActionMinSize = Size(0, 48);

class _ReportAttachmentFailure extends StatelessWidget {
  const new({required this.onRetry, required this.onRemove});

  final VoidCallback onRetry;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(PanganKitaSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: _gap,
              children: [
                const _ReportAttachmentSymbol(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: PanganKitaSpacing.xs,
                    children: [
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          translateDisplayText(context, 'Foto gagal diunggah'),
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: _attachmentError),
                        ),
                      ),
                      Text(
                        translateDisplayText(
                          context,
                          'Kamu dapat melanjutkan tanpa foto.',
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: PanganKitaSpacing.md),
            _AttachmentActions(onRetry: onRetry, onRemove: onRemove),
          ],
        ),
      ),
    );
  }
}

const _attachmentError = Color(0xFFA32020);

class _AttachmentActions extends StatelessWidget {
  const new({required this.onRetry, required this.onRemove});

  final VoidCallback onRetry;
  final VoidCallback onRemove;

  static const _borderOpacity = .25;

  static final ButtonStyle _removeStyle = OutlinedButton.styleFrom(
    minimumSize: _attachmentActionMinSize,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    foregroundColor: _attachmentError,
    backgroundColor: _attachmentError.withValues(alpha: _warningTintOpacity),
    side: BorderSide(color: _attachmentError.withValues(alpha: _borderOpacity)),
  );

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final actionStyle = OutlinedButton.styleFrom(
      minimumSize: _attachmentActionMinSize,
      padding: const EdgeInsets.symmetric(horizontal: 12),
    );
    return PairedActions(
      child: IntrinsicHeight(
        child: Row(
          spacing: _gap,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onRetry,
                style: actionStyle,
                icon: const Icon(Icons.refresh),
                label: Text(
                  labels.orderReportDemoRetryPhoto,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Expanded(
              child: Tooltip(
                message: translateDisplayText(context, 'Hapus foto'),
                child: OutlinedButton.icon(
                  onPressed: onRemove,
                  style: _removeStyle,
                  icon: const Icon(Icons.delete_outline),
                  label: Text(
                    labels.orderReportDemoRemovePhoto,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportAttachmentSymbol extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          PanganKitaColors.danger.withValues(alpha: _warningTintOpacity),
          PanganKitaColors.surfaceWarm,
        ),
        border: Border.all(color: _attachmentError),
        borderRadius: const BorderRadius.all(
          Radius.circular(PanganKitaRadii.control),
        ),
      ),
      child: const SizedBox.square(
        dimension: _sampleAttachmentHeight,
        child: Icon(Icons.broken_image_outlined, color: _attachmentError),
      ),
    );
  }
}
