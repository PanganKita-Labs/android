part of 'surplus_page.dart';

/// Two local views of the Active tab. Retry keeps the sample list readable.
class _SurplusListPreview extends StatefulWidget {
  const new({
    required this.offline,
    required this.drafts,
    required this.onAdd,
    required this.onResume,
    required this.onTab,
  });

  final bool offline;
  final ValueNotifier<MerchantOfferDraft?> drafts;
  final VoidCallback onAdd;
  final VoidCallback onResume;
  final ValueChanged<int> onTab;

  @override
  State<_SurplusListPreview> createState() => _SurplusListPreviewState();
}

class _SurplusListPreviewState extends State<_SurplusListPreview> {
  static const _previewDuration = Duration(seconds: 4);
  static const _retryDuration = Duration(milliseconds: 600);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (!widget.offline) _timer = Timer(_previewDuration, _showActive);
  }

  void _showActive() => widget.onTab(0);

  void _retry() {
    if (_timer != null) return;
    setState(() => _timer = Timer(_retryDuration, _showActive));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: widget.drafts,
    builder: (context, draft, _) {
      final copy = _labels(context);
      final content = ListView(
        padding: const EdgeInsets.all(PanganKitaSpacing.md),
        children: [
          Text(copy.uiDemoStoreMedan, style: const TextStyle(color: _muted)),
          const SizedBox(height: PanganKitaSpacing.md),
          if (widget.offline)
            _OfflineBanner(onRetry: _timer == null ? _retry : null)
          else
            Text(
              copy.uiDemoDate,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          const SizedBox(height: PanganKitaSpacing.sm),
          _ActivePreviewTabs(
            onResume: draft == null ? null : widget.onResume,
            onClosed: () => widget.onTab(_SurplusPageState._closedTab),
          ),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          const SizedBox(height: PanganKitaSpacing.md),
          if (widget.offline)
            _SurplusOfflinePreview(onAdd: widget.onAdd, hasDraft: draft != null)
          else
            const _SurplusLoadingRows(),
        ],
      );

      if (widget.offline) return content;
      return Column(
        children: [
          Expanded(child: content),
          _AddOfferButton(onPressed: widget.onAdd),
        ],
      );
    },
  );
}

class _SurplusLoadingRows extends StatelessWidget {
  const new();

  static const _sampleProgress = .69;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    excludeSemantics: true,
    label: _labels(context).merchantLoadingEntry,
    child: const Column(
      children: [
        LinearProgressIndicator(
          value: _sampleProgress,
          borderRadius: BorderRadius.all(Radius.circular(4)),
          backgroundColor: PanganKitaColors.borderNeutral,
        ),
        SizedBox(height: 32),
        _OfferPlaceholder(),
        Divider(height: 32, color: PanganKitaColors.borderNeutral),
        _OfferPlaceholder(),
        Divider(height: 32, color: PanganKitaColors.borderNeutral),
        _OfferPlaceholder(),
      ],
    ),
  );
}

class _OfferPlaceholder extends StatelessWidget {
  const new();

  static const _imageSize = 78.0;
  static const _fill = BoxDecoration(
    color: PanganKitaColors.borderNeutral,
    borderRadius: BorderRadius.all(Radius.circular(10)),
  );
  static const _shortLine = SizedBox(
    width: 62,
    height: 16,
    child: DecoratedBox(decoration: _fill),
  );

  @override
  Widget build(BuildContext context) => const Row(
    spacing: PanganKitaSpacing.md,
    children: [
      SizedBox.square(
        dimension: _imageSize,
        child: DecoratedBox(decoration: _fill),
      ),
      Expanded(
        child: SizedBox(
          height: _imageSize,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FractionallySizedBox(
                widthFactor: .82,
                child: SizedBox(
                  height: 17,
                  child: DecoratedBox(decoration: _fill),
                ),
              ),
              FractionallySizedBox(
                widthFactor: .54,
                child: SizedBox(
                  height: 13,
                  child: DecoratedBox(decoration: _fill),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [_shortLine, _shortLine],
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
