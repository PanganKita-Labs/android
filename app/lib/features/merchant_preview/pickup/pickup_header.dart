part of 'merchant_pickup_verification_page.dart';

const _codeLength = 6;

const _headerTop = 12.0;
const _headerBottom = 12.0;

class _PickupHeader extends StatelessWidget {
  const new({required this.title, required this.matched});

  final String title;
  final bool matched;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      _itemSpacing,
      _headerTop,
      _pageGutter,
      _headerBottom,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BackButton(color: PanganKitaColors.inkDeep),
        const SizedBox(width: _itemSpacing),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: I18nText(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: PanganKitaColors.inkDeep,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (matched)
                const I18nText(
                  'Verifikasi sebelum makanan diserahkan',
                  style: TextStyle(color: PanganKitaColors.textSecondaryCool),
                )
              else if (title == 'Status pengambilan')
                Text(
                  '${context.receipt.food.merchant} · Medan',
                  style: const TextStyle(
                    color: PanganKitaColors.textSecondaryCool,
                  ),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PickupCodeEntry extends StatefulWidget {
  const new({
    required this.form,
    required this.cameraUnavailable,
    required this.onToggleCamera,
  });

  final _CodeInput form;
  final bool cameraUnavailable;
  final VoidCallback onToggleCamera;

  @override
  State<_PickupCodeEntry> createState() => _PickupCodeEntryState();
}

/// The permission example changes the camera explanation only. The route
/// continues to own the form controller, validation and sample pickup state.
class _PickupCodeEntryState extends State<_PickupCodeEntry> {
  bool _permissionDenied = false;

  void _simulateDenial() {
    FocusScope.of(context).unfocus();
    setState(() => _permissionDenied = true);
    final scroll = Scrollable.of(context).position;
    scroll.jumpTo(scroll.minScrollExtent);
  }

  @override
  Widget build(BuildContext context) {
    if (_permissionDenied) return _PickupCameraPermission(form: widget.form);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.cameraUnavailable) _CameraExplanation(_simulateDenial),
        if (!widget.cameraUnavailable) ...[
          const _ScanSummary(),
          const SizedBox(height: _sectionSpacing),
          const Icon(
            Icons.qr_code_scanner,
            size: 80,
            color: PanganKitaColors.inkDeep,
          ),
          const SizedBox(height: _sectionSpacing),
          OutlinedButton(
            onPressed: widget.onToggleCamera,
            style: OutlinedButton.styleFrom(
              shape: const StadiumBorder(),
              backgroundColor: Colors.white,
            ),
            child: const I18nText('Pindai kode'),
          ),
          const SizedBox(height: _pageGutter),
          const I18nText(
            'atau masukkan kode dari pembeli',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: _pageGutter),
        ],
        widget.form,
      ],
    );
  }
}

class _ScanSummary extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final order = context.receipt;
    final type = Theme.of(context).textTheme;
    return _PickupCard(
      child: Row(
        spacing: _pageGutter,
        children: [
          const _ReceiptImage(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${order.id} · ${order.food.merchant}',
                  style: type.bodySmall,
                ),
                for (final line in order.lines)
                  Text(line.food.title, style: type.titleMedium),
                Text(
                  '${context.packages} · '
                  '${formatRupiah(order.total)}',
                  style: type.titleMedium?.copyWith(color: _green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeInput extends StatelessWidget {
  const new({
    required this.controller,
    required this.error,
    required this.onChanged,
    required this.onCheck,
  });

  final TextEditingController controller;
  final String? error;
  final VoidCallback onChanged;
  final VoidCallback onCheck;

  static final _partialCode = RegExp(r'^[0-9]{0,6}$');

  Widget _input(BuildContext context, TextEditingValue value, Widget? _) {
    final label = translateDisplayText(context, 'Kode pengambilan');
    // Keep invalid pastes visible for correction. Never silently truncate a
    // longer code into a valid pickup credential.
    final boxed = _partialCode.hasMatch(value.text);
    return Stack(
      fit: StackFit.expand,
      children: [
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            enableSuggestions: false,
            autocorrect: false,
            smartDashesType: SmartDashesType.disabled,
            onChanged: (_) => onChanged(),
            onSubmitted: (_) => onCheck(),
            decoration: boxed
                ? const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  )
                : InputDecoration(labelText: label),
          ),
        ),
        if (boxed)
          IgnorePointer(
            child: ExcludeSemantics(
              child: _CodeBoxes(value: value, invalid: error != null),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(
        height: MediaQuery.textScalerOf(context).scale(_boxHeight),
        child: ValueListenableBuilder(
          valueListenable: controller,
          builder: _input,
        ),
      ),
      if (error case final message?)
        Semantics(
          liveRegion: true,
          child: I18nText(
            message,
            style: const TextStyle(color: PanganKitaColors.danger),
          ),
        ),
      if (error == _mismatchCode) ...[
        const SizedBox(height: PanganKitaSpacing.xs),
        I18nText(
          'Periksa kembali keenam digit kode.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    ],
  );

  static const _boxHeight = 60.0;
}

class _CameraExplanation extends StatelessWidget {
  const new(this.onDenied);
  final VoidCallback onDenied;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const _StatusHero(
        icon: Icons.no_photography_outlined,
        title: 'Tidak ada kode yang siap dipindai',
        subtitle: 'Masukkan kode pembeli secara manual.',
      ),
      TextButton(
        onPressed: onDenied,
        child: Text(
          _cameraStrings(context).pickupSimulateDenied,
          textAlign: TextAlign.center,
        ),
      ),
      const SizedBox(height: _itemSpacing),
      const I18nText('Masukkan kode tanpa kamera', textAlign: TextAlign.center),
      const Divider(color: PanganKitaColors.borderNeutral),
      const SizedBox(height: _itemSpacing),
    ],
  );
}

class _CodeBoxes extends StatelessWidget {
  const new({required this.value, required this.invalid});

  final TextEditingValue value;
  final bool invalid;

  String _digitAt(int index) =>
      index < value.text.length ? value.text[index] : '';

  bool _showCaret(int index) =>
      value.selection.extentOffset == index && value.text.length == index;

  Color _border(int index) {
    if (invalid) return PanganKitaColors.danger;
    if (value.selection.extentOffset == index) return _green;
    return PanganKitaColors.borderNeutral;
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).scaffoldBackgroundColor,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.sm,
      children: [
        for (var i = 0; i < _codeLength; i++)
          Expanded(
            child: Container(
              key: ValueKey('pickup-digit-$i'),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.all(
                  Radius.circular(PanganKitaRadii.control),
                ),
                border: Border.all(color: _border(i)),
              ),
              child: _showCaret(i)
                  ? const SizedBox(
                      width: 2,
                      height: 24,
                      child: ColoredBox(color: _green),
                    )
                  : Text(
                      _digitAt(i),
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(color: _bodyInk),
                    ),
            ),
          ),
      ],
    ),
  );
}
