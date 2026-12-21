part of 'merchant_pickup_verification_page.dart';

class _PickupComplete extends StatelessWidget {
  const new({required this.onReturn, required this.onDetails});

  final VoidCallback onReturn;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) => PairedActions(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StatusHero(
          icon: Icons.check_circle_rounded,
          title: 'Pengambilan berhasil',
          subtitle:
              '${context.packages} '
              "${translateDisplayText(context, 'diterima')} "
              '${context.receipt.buyer}.',
          positive: true,
        ),
        const SizedBox(height: _sectionSpacing),
        const _PickupCard(child: _CompletionSummary()),
        const SizedBox(height: _pageGutter),
        const _PickupNotice(
          icon: Icons.eco_outlined,
          child: I18nText('Pesanan selesai. Kode pengambilan sudah digunakan.'),
        ),
        const SizedBox(height: _sectionSpacing),
        FilledButton(
          onPressed: onReturn,
          child: const I18nText('Kembali ke antrean'),
        ),
        const SizedBox(height: _itemSpacing),
        TextButton(
          onPressed: onDetails,
          child: const I18nText('Lihat rincian'),
        ),
      ],
    ),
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
      Text(context.receipt.id, style: Theme.of(context).textTheme.titleLarge),
      const Divider(color: PanganKitaColors.borderNeutral),
      for (final line in context.receipt.lines)
        _DetailLine(
          icon: Icons.bakery_dining_outlined,
          label: line.food.title,
          value: context.pickupStrings.merchantFinalPackages(line.quantity),
        ),
      const Divider(color: PanganKitaColors.borderNeutral),
      _DetailLine(
        icon: Icons.payments_outlined,
        label: context.payment,
        value: formatRupiah(context.receipt.total),
      ),
      const Divider(color: PanganKitaColors.borderNeutral),
      const _DetailLine(
        icon: Icons.calendar_today_outlined,
        label: 'Waktu konfirmasi',
        value: '14 Des · 19.48 WIB',
      ),
      if (duplicate) ...[
        const Divider(color: PanganKitaColors.borderNeutral),
        Text(context.pickupStrings.merchantDemoCashier),
        const SizedBox(height: _itemSpacing),
        const I18nText('Kode ini tidak dapat digunakan kembali.'),
      ],
    ],
  );
}

class _PickupUncertain extends StatelessWidget {
  const new({required this.onRefresh});
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => PairedActions(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _StatusHero(
          icon: Icons.cloud_off_outlined,
          title: 'Status belum terpastikan',
          subtitle: 'Periksa status sebelum mencoba lagi.',
        ),
        const SizedBox(height: _sectionSpacing),
        const _SampleOrderCard(view: _PickupView.uncertain),
        const SizedBox(height: _pageGutter),
        const _PickupNotice(
          icon: Icons.schedule,
          child: I18nText('Menunggu pemeriksaan status'),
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
          onPressed: onRefresh,
          child: const I18nText('Periksa status'),
        ),
        const SizedBox(height: _itemSpacing),
        TextButton(
          onPressed: () =>
              Navigator.pushNamed<void>(context, AppRoutes.support).ignore(),
          child: const I18nText('Bantuan toko'),
        ),
      ],
    ),
  );
}
