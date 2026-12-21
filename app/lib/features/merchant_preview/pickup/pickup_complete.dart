part of 'merchant_pickup_verification_page.dart';

class _PickupComplete extends StatelessWidget {
  const new({required this.onReturn, required this.onDetails});

  final VoidCallback onReturn;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const _StatusHero(
        icon: Icons.check_circle_rounded,
        title: 'Simulasi pengambilan berhasil',
        subtitle: '2 paket diterima Nadia dalam simulasi.',
        positive: true,
      ),
      const SizedBox(height: _sectionSpacing),
      const _PickupCard(child: _CompletionSummary()),
      const SizedBox(height: _pageGutter),
      const _PickupNotice(
        icon: Icons.eco_outlined,
        child: I18nText(
          'Ini hanya contoh alur penyerahan makanan surplus. '
          'Tidak ada transaksi yang tercatat.',
        ),
      ),
      const SizedBox(height: _sectionSpacing),
      FilledButton(
        onPressed: onReturn,
        child: const I18nText('Kembali ke antrean'),
      ),
      const SizedBox(height: _itemSpacing),
      TextButton(onPressed: onDetails, child: const I18nText('Lihat rincian')),
    ],
  );
}

class _CompletionSummary extends StatelessWidget {
  const new({this.duplicate = false});

  final bool duplicate;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(_fixtureNumber, style: Theme.of(context).textTheme.titleLarge),
      const Divider(color: PanganKitaColors.borderNeutral),
      const _DetailLine(
        icon: Icons.bakery_dining_outlined,
        label: 'Croissant isi krim',
        value: '2 paket',
      ),
      const Divider(color: PanganKitaColors.borderNeutral),
      const _DetailLine(
        icon: Icons.payments_outlined,
        label: 'Pembayaran di toko',
        value: _previewPrice,
      ),
      const Divider(color: PanganKitaColors.borderNeutral),
      const _DetailLine(
        icon: Icons.calendar_today_outlined,
        label: 'Waktu konfirmasi contoh',
        value: '14 Des · 18.42 WIB',
      ),
      if (duplicate) ...[
        const Divider(color: PanganKitaColors.borderNeutral),
        Text(context.pickupStrings.merchantDemoCashier),
        const SizedBox(height: _itemSpacing),
        const I18nText('Kode contoh ini tidak dapat digunakan kembali.'),
      ],
    ],
  );
}

class _PickupUncertain extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const _StatusHero(
        icon: Icons.cloud_off_outlined,
        title: 'Status belum terpastikan',
        subtitle:
            'Contoh ketika koneksi terputus. '
            'Periksa status sebelum mencoba lagi.',
      ),
      const SizedBox(height: _sectionSpacing),
      const _SampleOrderCard(view: _PickupView.uncertain),
      const SizedBox(height: _pageGutter),
      const _PickupNotice(
        icon: Icons.schedule,
        child: I18nText('Menunggu pemeriksaan status contoh'),
      ),
      const SizedBox(height: _pageGutter),
      const _PickupNotice(
        icon: Icons.warning_amber_rounded,
        color: PanganKitaColors.attentionText,
        background: PanganKitaColors.urgencySurface,
        child: I18nText('Jangan serahkan pesanan yang sama dua kali.'),
      ),
      const SizedBox(height: _sectionSpacing),
      FilledButton(
        onPressed: () => DemoNotice.show(
          context,
          'Pemeriksaan status tidak tersedia dalam demo offline.',
        ),
        child: const I18nText('Periksa status'),
      ),
      const SizedBox(height: _itemSpacing),
      TextButton(
        onPressed: () => DemoNotice.show(
          context,
          'Bantuan toko tidak terhubung dalam demo offline.',
        ),
        child: const I18nText('Bantuan toko'),
      ),
    ],
  );
}
