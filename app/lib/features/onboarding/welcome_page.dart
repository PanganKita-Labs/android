import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';

const _ink = Color(0xFF102B1D);
const _muted = Color(0xFF526057);
typedef _WelcomeLayout = ({
  double contentBudget,
  double top,
  double artworkGap,
  double copyGap,
  double actionsGap,
  double bottom,
});

const _WelcomeLayout _compactLayout = (
  contentBudget: 490.0,
  top: 8.0,
  artworkGap: 8.0,
  copyGap: 12.0,
  actionsGap: 12.0,
  bottom: 8.0,
);
const _WelcomeLayout _regularLayout = (
  contentBudget: 440.0,
  top: 24.0,
  artworkGap: 16.0,
  copyGap: 30.0,
  actionsGap: 32.0,
  bottom: 20.0,
);
const _activeDotWidth = 26.0;
const _activeDotHeight = 8.0;
const _primaryButtonHeight = 56.0;
const _chevronStrokeWidth = 2.5;

/// Illustrated introduction with reachable actions on shorter phones.
class WelcomePage extends StatelessWidget {
  /// Creates the introduction.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final layout = constraints.maxHeight < 660
              ? _compactLayout
              : _regularLayout;
          final textScale = MediaQuery.textScalerOf(context).scale(30) / 30;
          final artworkHeight =
              (constraints.maxHeight - layout.contentBudget * textScale).clamp(
                90.0,
                constraints.maxWidth * 1.05,
              );
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: [
              SizedBox(height: layout.top),
              SizedBox(
                height: artworkHeight,
                child: Image.asset(
                  'assets/prototype/welcome-food.png',
                  width: double.infinity,
                  fit: BoxFit.contain,
                  excludeFromSemantics: true,
                ),
              ),
              SizedBox(height: layout.artworkGap),
              const _WelcomeCopy(),
              SizedBox(height: layout.copyGap),
              const _PageIndicator(),
              SizedBox(height: layout.actionsGap),
              const _WelcomeActions(),
              SizedBox(height: layout.bottom),
            ],
          );
        },
      ),
    ),
  );
}

class _WelcomeCopy extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        context.i18n?.welcomeHeadline ?? 'Lebih Hemat dengan\nMakanan Surplus',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: _ink,
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontSize: 30,
          height: 1.2,
          fontWeight: FontWeight.w700,
          letterSpacing: -.6,
        ),
      ),
      const SizedBox(height: 14),
      Text(
        context.i18n?.welcomeDescription ??
            'Pilih makanan layak dari toko terdekat.\n'
                'Ambil sendiri sesuai jadwal yang ditentukan.',
        textAlign: TextAlign.center,
        style: const TextStyle(color: _muted, fontSize: 16, height: 1.4),
      ),
    ],
  );
}

class _PageIndicator extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: _activeDotWidth,
          height: _activeDotHeight,
          decoration: const BoxDecoration(
            color: PanganKitaColors.brandPrimary,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        for (var index = 0; index < 2; index++) ...[
          const SizedBox(width: 8),
          const CircleAvatar(radius: 4, backgroundColor: Color(0xFFD6D6D2)),
        ],
      ],
    ),
  );
}

class _WelcomeActions extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const _RegisterButton(),
      const SizedBox(height: 10),
      Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const I18nText('Sudah punya akun?'),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            child: const I18nText('Masuk'),
          ),
        ],
      ),
      TextButton(
        onPressed: () =>
            Navigator.pushReplacementNamed(context, AppRoutes.home),
        child: Text(
          context.i18n?.welcomeExploreStores ?? 'Lewati untuk jelajahi toko',
          style: const TextStyle(color: _muted, fontWeight: FontWeight.w400),
        ),
      ),
    ],
  );
}

class _RegisterButton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: _primaryButtonHeight,
    child: FilledButton(
      onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            context.i18n?.welcomeRegisterNow ?? 'Daftar Sekarang',
            style: const TextStyle(
              fontFamily: PanganKitaTheme.emphasisFontFamily,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const Align(
            alignment: Alignment.centerRight,
            child: ExcludeSemantics(
              child: CustomPaint(
                size: Size(18, 24),
                painter: _ChevronPainter(),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _ChevronPainter extends CustomPainter {
  const new();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * .25, size.height * .2)
      ..lineTo(size.width * .75, size.height * .5)
      ..lineTo(size.width * .25, size.height * .8);
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..strokeWidth = _chevronStrokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ChevronPainter oldDelegate) => false;
}
