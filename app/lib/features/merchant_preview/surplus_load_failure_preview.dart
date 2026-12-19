part of 'surplus_page.dart';

const double _failureGutter = PanganKitaSpacing.md;
const double _failureGap = PanganKitaSpacing.sm;

class _SurplusLoadFailurePreview extends StatefulWidget {
  const new({
    required this.onRetryFinished,
    required this.onClosed,
    required this.onDraft,
    required this.hasDraft,
  });

  final VoidCallback onRetryFinished;
  final VoidCallback onClosed;
  final bool Function() onDraft;
  final bool hasDraft;

  @override
  State<_SurplusLoadFailurePreview> createState() =>
      _SurplusLoadFailurePreviewState();
}

class _SurplusLoadFailurePreviewState
    extends State<_SurplusLoadFailurePreview> {
  static const _retryDelay = Duration(milliseconds: 450);

  Timer? _retryTimer;
  _SurplusFailureFeedback? _feedback;

  @override
  void dispose() {
    _retryTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final retrying = _retryTimer != null;

    return ListView(
      padding: const EdgeInsets.all(_failureGutter),
      children: [
        Text(copy.uiDemoStoreMedan, style: const TextStyle(color: _muted)),
        const SizedBox(height: _failureGutter),
        Text(copy.uiDemoDate, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: _failureGutter),
        _SurplusFailureTabs(
          hasDraft: widget.hasDraft,
          onDraft: retrying ? null : _openDraft,
          onClosed: retrying ? null : widget.onClosed,
        ),
        const Divider(height: 1),
        const SizedBox(height: PanganKitaSpacing.lg),
        _SurplusFailurePanel(
          onRetry: retrying ? null : _retry,
          onDraft: retrying ? null : _openDraft,
          onSupport: retrying ? null : _showSupportUnavailable,
          hasDraft: widget.hasDraft,
          message: retrying
              ? copy.merchantFailureRetrying
              : _feedback?.label(copy),
        ),
      ],
    );
  }

  void _retry() {
    if (_retryTimer != null) return;
    setState(() => _retryTimer = Timer(_retryDelay, widget.onRetryFinished));
  }

  void _openDraft() {
    if (widget.onDraft()) return;
    setState(() => _feedback = _SurplusFailureFeedback.noDraft);
  }

  void _showSupportUnavailable() =>
      setState(() => _feedback = _SurplusFailureFeedback.noSupport);
}

enum _FailurePreviewOption { failure }

class _SurplusFailureMenu extends StatelessWidget {
  const new({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    return PopupMenuButton<_FailurePreviewOption>(
      tooltip: copy.merchantFailureMenu,
      onSelected: (_) => onOpen(),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _FailurePreviewOption.failure,
          child: Text(copy.merchantFailureEntry),
        ),
      ],
    );
  }
}

enum _SurplusFailureFeedback {
  noDraft,
  noSupport;

  String label(AppLocalizations copy) => switch (this) {
    noDraft => copy.merchantFailureNoDraft,
    noSupport => copy.merchantFailureNoSupport,
  };
}

class _SurplusFailureTabs extends StatelessWidget {
  const new({
    required this.onDraft,
    required this.onClosed,
    required this.hasDraft,
  });
  final bool hasDraft;

  final VoidCallback? onDraft;
  final VoidCallback? onClosed;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);

    return Row(
      children: [
        Expanded(
          child: Semantics(
            selected: true,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: _green, width: 2)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: _failureGap),
                child: Text(
                  copy.merchantFailureTabActive,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _green,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: TextButton(
            onPressed: onDraft,
            child: Text(
              hasDraft
                  ? '${copy.merchantFailureTabDraft} (1)'
                  : copy.merchantFailureTabDraft,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Expanded(
          child: TextButton(
            onPressed: onClosed,
            child: Text(
              copy.merchantFailureTabClosed,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

class _SurplusFailurePanel extends StatelessWidget {
  const new({
    required this.onRetry,
    required this.onDraft,
    required this.onSupport,
    required this.hasDraft,
    required this.message,
  });

  final VoidCallback? onRetry;
  final VoidCallback? onDraft;
  final VoidCallback? onSupport;
  final bool hasDraft;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final feedback = message;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: PanganKitaSpacing.lg),
        const _RetryArtwork(),
        const SizedBox(height: _failureGutter),
        Semantics(
          header: true,
          child: Text(
            copy.merchantFailureTitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: _green),
          ),
        ),
        const SizedBox(height: _failureGap),
        Text(
          copy.merchantFailureDescription,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _muted),
        ),
        const SizedBox(height: _failureGutter),
        _SurplusFailureActions(
          onRetry: onRetry,
          onDraft: onDraft,
          onSupport: onSupport,
          hasDraft: hasDraft,
        ),
        if (feedback != null)
          Semantics(
            liveRegion: true,
            child: Text(feedback, textAlign: TextAlign.center),
          ),
      ],
    );
  }
}

class _SurplusFailureActions extends StatelessWidget {
  const new({
    required this.onRetry,
    required this.onDraft,
    required this.onSupport,
    required this.hasDraft,
  });

  final bool hasDraft;
  final VoidCallback? onRetry;
  final VoidCallback? onDraft;
  final VoidCallback? onSupport;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _failureGap,
      children: [
        FilledButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: Text(copy.merchantFailureRetry, textAlign: TextAlign.center),
        ),
        OutlinedButton(
          onPressed: onDraft,
          child: Text(
            hasDraft
                ? copy.merchantFailureSavedDraft
                : copy.merchantFailureOpenDraft,
            textAlign: TextAlign.center,
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(copy.uiNeedHelp, style: const TextStyle(color: _muted)),
            TextButton(
              onPressed: onSupport,
              child: Text(
                copy.merchantFailureSupport,
                textAlign: TextAlign.center,
                style: const TextStyle(decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RetryArtwork extends StatelessWidget {
  const new();
  static const _retrySize = 34.0;
  static const _illustrationSize = 76.0;

  @override
  Widget build(BuildContext context) => const Center(
    child: Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Icon(Icons.cloud_queue_rounded, size: _illustrationSize, color: _muted),
        Material(
          type: MaterialType.circle,
          color: Color(0xFFFAF7F0),
          child: Icon(Icons.refresh_rounded, size: _retrySize, color: _ink),
        ),
      ],
    ),
  );
}
