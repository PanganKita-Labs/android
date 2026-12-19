part of 'merchant_pickup_verification_page.dart';

const _imageSize = 64.0;
const _largeTextScale = 1.25;
const _matchedGap = 10.0;
const _noticeInset = 13.0;
const _noticeBorderAlpha = .24;
const _detailIconSize = 19.0;
const _codeFontSize = 20.0;
const _minimumTapTarget = 48.0;
const _checkFontSize = 14.0;
const _disclaimerFontSize = 12.0;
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
      const _PickupNotice(
        icon: Icons.check_circle_rounded,
        child: I18nText('Kode cocok · Pesanan #DEMO-VER-1042'),
      ),
      const SizedBox(height: _matchedGap),
      const _SampleOrderCard(view: _PickupView.matched),
      const SizedBox(height: _matchedGap),
      _MatchedDetails(onChangeCode: widget.onChangeCode),
      const SizedBox(height: _matchedGap),
      const _PickupNotice(
        icon: Icons.ac_unit,
        color: _coldInk,
        background: _coldSurface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText('Contoh penanganan dingin'),
            I18nText(
              'Ini contoh catatan toko, bukan panduan keamanan pangan.',
              style: TextStyle(fontWeight: FontWeight.w400),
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
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Divider(color: PanganKitaColors.borderNeutral),
      const I18nText(
        'Simulasi saja. Tidak mengubah pesanan.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: PanganKitaColors.textSecondaryCool,
          fontSize: _disclaimerFontSize,
        ),
      ),
      const SizedBox(height: _matchedGap),
      FilledButton(
        onPressed: onConfirm,
        child: const I18nText('Simulasikan penyerahan'),
      ),
      const SizedBox(height: _itemSpacing),
      OutlinedButton(
        onPressed: onChangeCode,
        child: const I18nText('Periksa kode lain'),
      ),
    ],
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
          'Jumlah dan makanan contoh sudah sesuai.',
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
          'Pembayaran contoh sudah diterima.',
          style: TextStyle(fontSize: _checkFontSize),
        ),
        onChanged: onPaymentChanged,
      ),
    ],
  );
}

class _MatchedDetails extends StatelessWidget {
  const new({required this.onChangeCode});

  final VoidCallback onChangeCode;

  @override
  Widget build(BuildContext context) => _PickupCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(child: I18nText('Kode verifikasi')),
            const SizedBox(width: _itemSpacing),
            Flexible(
              child: Text(
                _shownMatchingCode,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: _bodyInk,
                  fontSize: _codeFontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            TextButton(onPressed: onChangeCode, child: const I18nText('Ubah')),
          ],
        ),
        const Divider(color: PanganKitaColors.borderNeutral),
        const _DetailLine(
          icon: Icons.schedule,
          label: 'Jadwal ambil',
          value: '18.00 – 19.00 WIB',
        ),
        const Divider(color: PanganKitaColors.borderNeutral),
        const _DetailLine(
          icon: Icons.payments_outlined,
          label: 'Pembayaran di toko',
          value: _previewPrice,
          showUnpaid: true,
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
          const _SamplePastryIllustration(),
          const SizedBox(width: _pageGutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  'Nadia (contoh)',
                  style: type.titleLarge?.copyWith(color: _bodyInk),
                ),
                I18nText(
                  '2 paket · Croissant isi krim',
                  style: type.titleSmall?.copyWith(color: _green),
                ),
                if (view == _PickupView.matched)
                  const I18nText('Siap diambil (contoh)')
                else
                  const Text(_fixtureNumber),
                if (view == _PickupView.uncertain)
                  const Text(
                    _previewPrice,
                    style: TextStyle(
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

// This locally drawn icon avoids food photographs with unverified rights.
class _SamplePastryIllustration extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const ExcludeSemantics(
    child: SizedBox.square(
      dimension: _imageSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Color(0xFFFFEDD8),
          borderRadius: BorderRadius.all(
            Radius.circular(PanganKitaRadii.control),
          ),
        ),
        child: Icon(Icons.bakery_dining_outlined, color: _bodyInk),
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
    this.showUnpaid = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool showUnpaid;

  @override
  Widget build(BuildContext context) {
    final stack = MediaQuery.textScalerOf(context).scale(1) > _largeTextScale;
    final title = I18nText(label, style: const TextStyle(color: _bodyInk));
    final detail = _DetailValue(
      value: value,
      showUnpaid: showUnpaid,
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
  const new({
    required this.value,
    required this.showUnpaid,
    required this.align,
  });

  final String value;
  final bool showUnpaid;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: align,
    children: [
      I18nText(
        value,
        textAlign: align == CrossAxisAlignment.end ? TextAlign.end : null,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      if (showUnpaid)
        I18nText(
          'Belum dibayar (contoh)',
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
