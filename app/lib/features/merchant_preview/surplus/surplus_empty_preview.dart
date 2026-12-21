part of 'surplus_page.dart';

const double _emptyGutter = PanganKitaSpacing.md;
const double _emptyGap = PanganKitaSpacing.sm;

class _SurplusEmptyPreview extends StatelessWidget {
  const new({
    required this.drafts,
    required this.onAdd,
    required this.onResume,
    required this.onClosed,
  });

  final ValueNotifier<MerchantOfferDraft?> drafts;
  final VoidCallback onAdd;
  final VoidCallback onResume;
  final VoidCallback onClosed;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: drafts,
    builder: (context, draft, _) {
      final copy = _labels(context);
      final resume = draft == null ? null : onResume;

      return ListView(
        padding: const EdgeInsets.all(_emptyGutter),
        children: [
          Text(
            merchantSubtitle(context),
            style: const TextStyle(color: _muted),
          ),
          const SizedBox(height: _emptyGap),
          Text(copy.uiDemoDate, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: _emptyGap),
          _ActivePreviewTabs(onResume: resume, onClosed: onClosed),
          const SizedBox(height: _emptyGutter),
          const _EmptyPreviewHeading(),
          const SizedBox(height: _emptyGap),
          const _EmptyPreviewChecklist(),
          const SizedBox(height: _emptyGap),
          _EmptyPreviewActions(onAdd: onAdd, onResume: resume),
        ],
      );
    },
  );
}

class _ActivePreviewTabs extends StatelessWidget {
  const new({required this.onResume, required this.onClosed});

  final VoidCallback? onResume;
  final VoidCallback onClosed;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);

    final draftLabel = onResume == null
        ? copy.merchantEmptyTabDraft
        : copy.merchantEmptyTabSaved;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            selected: true,
            child: DecoratedBox(
              decoration: _tabDecoration(selected: true),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: _emptyGap),
                child: Text(
                  copy.merchantEmptyTabActive,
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
        for (final (:label, :action) in [
          (label: draftLabel, action: onResume),
          (label: copy.merchantEmptyTabClosed, action: onClosed),
        ])
          Expanded(
            child: TextButton(
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: PanganKitaSpacing.xs,
                ),
              ),
              onPressed: action,
              child: Text(label, textAlign: TextAlign.center),
            ),
          ),
      ],
    );
  }
}

class _EmptyPreviewHeading extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(child: _EmptyTray()),
        const SizedBox(height: _emptyGutter),
        Semantics(
          header: true,
          child: Text(
            copy.merchantEmptyTitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: _ink),
          ),
        ),
        const SizedBox(height: _emptyGap),
        Text(
          copy.merchantEmptyNotice,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _muted),
        ),
      ],
    );
  }
}

class _EmptyPreviewChecklist extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final rows = [
      (icon: Icons.photo_camera_outlined, text: copy.merchantEmptyPhoto),
      (icon: Icons.schedule, text: copy.merchantEmptyTiming),
      (icon: Icons.inventory_2_outlined, text: copy.merchantEmptyPriceQuantity),
    ];

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(_emptyGutter),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _emptyGap,
          children: [
            Semantics(
              header: true,
              child: Text(
                copy.merchantEmptyChecklist,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final (:icon, :text) in rows)
              Row(
                children: [
                  Icon(icon, color: _green),
                  const SizedBox(width: _emptyGap),
                  Expanded(child: Text(text)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _EmptyPreviewActions extends StatelessWidget {
  const new({required this.onAdd, required this.onResume});

  final VoidCallback onAdd;
  final VoidCallback? onResume;

  @override
  Widget build(BuildContext context) {
    final copy = _labels(context);
    final resume = onResume;

    return PairedActions(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _emptyGap,
        children: [
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: Text(copy.merchantEmptyAdd, textAlign: TextAlign.center),
          ),
          if (resume != null) ...[
            _ResumeDraft(onResume: resume),
            Text(
              copy.merchantEmptyReplacementNote,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _muted),
            ),
          ] else
            Text(
              copy.merchantEmptyNoDraft,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _muted),
            ),
        ],
      ),
    );
  }
}

class _ResumeDraft extends StatelessWidget {
  const new({required this.onResume});
  final VoidCallback onResume;
  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onResume,
    child: Row(
      spacing: _emptyGap,
      children: [
        const Icon(Icons.description_outlined),
        Expanded(
          child: Text(
            _labels(context).merchantEmptyResume,
            textAlign: TextAlign.center,
          ),
        ),
        const Icon(Icons.arrow_forward),
      ],
    ),
  );
}

class _EmptyTray extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => const CustomPaint(
    key: ValueKey('empty-offer-tray'),
    size: Size(148, 88),
    painter: _TrayPainter(),
  );
}

class _TrayPainter extends CustomPainter {
  const new();
  @override
  void paint(Canvas canvas, Size size) {
    final edge = Paint()
      ..color = const Color(0xFF756E60)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint();
    canvas.drawOval(
      const Rect.fromLTWH(5, 53, 138, 28),
      fill..color = const Color(0xFFE6F0E6),
    );
    final tray = Path()
      ..addPolygon(const [
        Offset(29, 25),
        Offset(119, 25),
        Offset(142, 54),
        Offset(137, 64),
        Offset(11, 64),
        Offset(6, 54),
      ], true);
    canvas
      ..drawPath(tray, fill..color = const Color(0xFFDFD5C6))
      ..drawPath(tray, edge);
    final inside = Path()
      ..addPolygon(const [
        Offset(32, 30),
        Offset(116, 30),
        Offset(135, 54),
        Offset(13, 54),
      ], true);
    canvas
      ..drawPath(inside, fill..color = const Color(0xFFF8F1E7))
      ..drawPath(inside, edge..strokeWidth = 1);
    for (final dot in const [
      Offset(47, 38),
      Offset(76, 45),
      Offset(102, 41),
      Offset(54, 43),
    ]) {
      canvas.drawCircle(dot, 2, fill..color = const Color(0xFFBC935B));
    }
    _drawAccents(canvas, edge);
  }

  void _drawAccents(Canvas canvas, Paint edge) {
    edge
      ..color = _green
      ..strokeCap = StrokeCap.round
      ..strokeWidth = PanganKitaSpacing.xs;
    canvas
      ..drawLine(const Offset(109, 13), const Offset(108, 5), edge)
      ..drawLine(const Offset(116, 14), const Offset(120, 7), edge)
      ..drawLine(const Offset(122, 18), const Offset(129, 15), edge);
  }

  @override
  bool shouldRepaint(_TrayPainter oldDelegate) => false;
}
