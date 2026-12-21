part of 'merchant_pickup_verification_page.dart';

const _imageSize = 64.0;
const _largeTextScale = 1.25;
const _matchedGap = 10.0;
const _noticeInset = 13.0;
const _noticeBorderAlpha = .24;
const _detailIconSize = 19.0;
const _minimumTapTarget = 48.0;
const _checkFontSize = 14.0;

const _heroIconSize = 78.0;
const Color _bodyInk = PanganKitaColors.inkDeep;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _coldSurface = Color(0xFFE1F0FA);
const _coldInk = Color(0xFF145475);

class _PickupMatched extends StatefulWidget {
  const new({required this.onChangeCode, required this.onConfirm});

  final VoidCallback onChangeCode;
  final VoidCallback onConfirm;

  @override
  State<_PickupMatched> createState() => _PickupMatchedState();
}

class _PickupMatchedState extends State<_PickupMatched> {
  var _foodMatches = false;
  var _paymentReceived = false;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _PickupNotice(
        icon: Icons.check_circle_rounded,
        child: Text(
          "${translateDisplayText(context, 'Kode cocok · Pesanan')} "
          '${context.receipt.id}',
        ),
      ),
      const SizedBox(height: _matchedGap),
      const _SampleOrderCard(view: _PickupView.matched),
      const SizedBox(height: _matchedGap),
      _MatchedDetails(
        onChangeCode: widget.onChangeCode,
        paid: _paymentReceived,
      ),
      const SizedBox(height: _matchedGap),
      if (context.receipt.note.isNotEmpty)
        _PickupNotice(
          icon: Icons.ac_unit,
          color: _coldInk,
          background: _coldSurface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const I18nText('Catatan pesanan'),
              Text(
                context.receipt.note,
                style: const TextStyle(fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      const SizedBox(height: _itemSpacing),
      _PickupChecklist(
        food: _foodMatches,
        payment: _paymentReceived,
        onFoodChanged: (value) => setState(() => _foodMatches = value ?? false),
        onPaymentChanged: (value) =>
            setState(() => _paymentReceived = value ?? false),
      ),
      _MatchedFooter(
        onConfirm: _foodMatches && _paymentReceived ? widget.onConfirm : null,
        onChangeCode: widget.onChangeCode,
      ),
    ],
  );
}

class _MatchedFooter extends StatelessWidget {
  const new({required this.onConfirm, required this.onChangeCode});

  final VoidCallback? onConfirm;
  final VoidCallback onChangeCode;

  @override
  Widget build(BuildContext context) => PairedActions(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(color: PanganKitaColors.borderNeutral),
        FilledButton(
          onPressed: onConfirm,
          child: const I18nText('Konfirmasi penyerahan'),
        ),
        const SizedBox(height: _itemSpacing),
        OutlinedButton(
          onPressed: onChangeCode,
          child: const I18nText('Periksa kode lain'),
        ),
      ],
    ),
  );
}

class _PickupChecklist extends StatelessWidget {
  const new({
    required this.food,
    required this.payment,
    required this.onFoodChanged,
    required this.onPaymentChanged,
  });

  final bool food;
  final bool payment;
  final ValueChanged<bool?> onFoodChanged;
  final ValueChanged<bool?> onPaymentChanged;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        minTileHeight: _minimumTapTarget,
        visualDensity: VisualDensity.compact,
        value: food,
        title: const I18nText(
          'Jumlah dan makanan sudah sesuai.',
          style: TextStyle(fontSize: _checkFontSize),
        ),
        onChanged: onFoodChanged,
      ),
      CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        minTileHeight: _minimumTapTarget,
        visualDensity: VisualDensity.compact,
        value: payment,
        title: const I18nText(
          'Pembayaran sudah diterima.',
          style: TextStyle(fontSize: _checkFontSize),
        ),
        onChanged: onPaymentChanged,
      ),
    ],
  );
}

class _MatchedDetails extends StatelessWidget {
  const new({required this.onChangeCode, required this.paid});
  final bool paid;

  final VoidCallback onChangeCode;

  @override
  Widget build(BuildContext context) => _PickupCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DetailLine(
          icon: Icons.pin_outlined,
          label: 'Kode verifikasi',
          value: context.shownCode,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: onChangeCode,
            child: const I18nText('Ubah'),
          ),
        ),
        const Divider(height: 16, color: Color(0xffd4dad6)),
        _DetailLine(
          icon: Icons.schedule,
          label: 'Jadwal ambil',
          value: context.receipt.pickup,
        ),
        const Divider(height: 22, thickness: 1.35, color: Color(0xffb4bfb9)),
        _DetailLine(
          icon: Icons.payments_outlined,
          label: context.payment,
          value: formatRupiah(context.receipt.total),
          paid: paid,
        ),
      ],
    ),
  );
}

class _SampleOrderCard extends StatelessWidget {
  const new({required this.view});

  final _PickupView view;

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return _PickupCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _ReceiptImage(),
          const SizedBox(width: _pageGutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.receipt.buyer,
                  style: type.titleLarge?.copyWith(color: _bodyInk),
                ),
                Text(
                  context.itemSummary,
                  style: type.titleSmall?.copyWith(color: _green),
                ),
                if (view == _PickupView.matched)
                  const I18nText('Siap diambil')
                else
                  Text(context.receipt.id),
                if (view == _PickupView.uncertain)
                  Text(
                    formatRupiah(context.receipt.total),
                    style: const TextStyle(
                      color: _green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReceiptImage extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.all(
      Radius.circular(PanganKitaRadii.control),
    ),
    child: SizedBox.square(
      dimension: _imageSize,
      child: Image.asset(
        context.receipt.food.image,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
      ),
    ),
  );
}

class _PickupCard extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(padding: const EdgeInsets.all(_noticeInset), child: child),
  );
}

class _PickupNotice extends StatelessWidget {
  const new({
    required this.icon,
    required this.child,
    this.color = _green,
    this.background = PanganKitaColors.positiveSurface,
  });

  final IconData icon;
  final Widget child;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: background,
      border: Border.all(color: color.withValues(alpha: _noticeBorderAlpha)),
      borderRadius: const BorderRadius.all(
        Radius.circular(PanganKitaRadii.control),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(_noticeInset),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: _itemSpacing),
          Expanded(
            child: DefaultTextStyle.merge(
              style: TextStyle(color: color, fontWeight: FontWeight.w700),
              child: child,
            ),
          ),
        ],
      ),
    ),
  );
}

class _DetailLine extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.value,
    this.paid,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool? paid;

  @override
  Widget build(BuildContext context) {
    final stack = MediaQuery.textScalerOf(context).scale(1) > _largeTextScale;
    final title = I18nText(label, style: const TextStyle(color: _bodyInk));
    final detail = _DetailValue(
      value: value,
      paid: paid,
      align: stack ? CrossAxisAlignment.start : CrossAxisAlignment.end,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _itemSpacing,
      children: [
        Icon(icon, color: _green, size: _detailIconSize),
        if (stack)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [title, detail],
            ),
          )
        else ...[
          Expanded(child: title),
          Expanded(child: detail),
        ],
      ],
    );
  }
}

class _DetailValue extends StatelessWidget {
  const new({required this.value, required this.paid, required this.align});

  final String value;
  final bool? paid;
  final CrossAxisAlignment align;
  static const _paymentSize = 13.0;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: align,
    children: [
      I18nText(
        value,
        textAlign: align == CrossAxisAlignment.end ? TextAlign.end : null,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      if (paid case final received?)
        I18nText(
          received
              ? (context.i18n ?? lookupAppLocalizations(const Locale('id')))
                    .sellerReceived
              : 'Belum dibayar',
          style: TextStyle(
            color: received ? _green : _bodyInk,
            fontSize: _paymentSize,
          ),
          textAlign: align == CrossAxisAlignment.end ? TextAlign.end : null,
        ),
    ],
  );
}

class _StatusHero extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.positive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool positive;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const SizedBox(height: _itemSpacing),
      Icon(
        icon,
        size: _heroIconSize,
        color: positive ? _green : PanganKitaColors.textSecondaryCool,
      ),
      const SizedBox(height: _pageGutter),
      Semantics(
        header: true,
        liveRegion: true,
        child: I18nText(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge
              ?.copyWith(color: positive ? _green : _bodyInk),
        ),
      ),
      const SizedBox(height: _itemSpacing),
      I18nText(subtitle, textAlign: TextAlign.center),
    ],
  );
}
