import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';

enum SakuraBackdropDensity { home, subtle }

/// Ornamen siluet bunga sakura geometris yang tenang dan minimalis:
/// 5 kelopak halus tanpa lekukan rumit, tanpa lubang, dan tanpa garis tepi.
class SakuraBackdrop extends StatelessWidget {
  const SakuraBackdrop({
    super.key,
    required this.density,
  });

  final SakuraBackdropDensity density;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _SakuraPainter(density: density),
        size: Size.infinite,
      ),
    );
  }
}

class _SakuraPainter extends CustomPainter {
  const _SakuraPainter({required this.density});

  final SakuraBackdropDensity density;

  @override
  void paint(Canvas canvas, Size size) {
    final bool isHome = density == SakuraBackdropDensity.home;

    if (isHome) {
      // Kanan atas: pasangan kuntum utama + sedang
      _drawSakuraBlossom(
        canvas: canvas,
        center: Offset(size.width - 20, 40),
        petalLength: 54,
        petalWidth: 28,
        rotation: -0.22,
        petalColor: AppColors.sakuraPetal.withValues(alpha: 0.56),
        centerColor: AppColors.sakuraCore.withValues(alpha: 0.52),
      );
      _drawSakuraBlossom(
        canvas: canvas,
        center: Offset(size.width - 96, 94),
        petalLength: 24,
        petalWidth: 13,
        rotation: 0.36,
        petalColor: AppColors.sakuraPetal.withValues(alpha: 0.44),
        centerColor: AppColors.sakuraCore.withValues(alpha: 0.42),
      );

      // Kiri atas: satu kuntum kecil lembut sebagai penyeimbang ruang atas
      _drawSakuraBlossom(
        canvas: canvas,
        center: const Offset(34, 66),
        petalLength: 26,
        petalWidth: 14,
        rotation: 0.18,
        petalColor: AppColors.sakuraPetal.withValues(alpha: 0.40),
        centerColor: AppColors.sakuraCore.withValues(alpha: 0.38),
      );

      // Kiri bawah: kuntum utama bawah + kuntum kecil pendamping
      _drawSakuraBlossom(
        canvas: canvas,
        center: Offset(22, size.height - 34),
        petalLength: 48,
        petalWidth: 25,
        rotation: 0.42,
        petalColor: AppColors.sakuraPetal.withValues(alpha: 0.50),
        centerColor: AppColors.sakuraCore.withValues(alpha: 0.46),
      );
      _drawSakuraBlossom(
        canvas: canvas,
        center: Offset(94, size.height - 62),
        petalLength: 20,
        petalWidth: 11,
        rotation: -0.35,
        petalColor: AppColors.sakuraPetal.withValues(alpha: 0.38),
        centerColor: AppColors.sakuraCore.withValues(alpha: 0.38),
      );

      // 3 kelopak sakura berjatuhan ringan di area kosong tepi kanvas
      _drawSinglePetal(
        canvas: canvas,
        center: Offset(size.width - 48, 152),
        length: 17,
        width: 9.5,
        rotation: -0.78,
        color: AppColors.sakuraCore.withValues(alpha: 0.36),
      );
      _drawSinglePetal(
        canvas: canvas,
        center: Offset(118, size.height - 122),
        length: 16,
        width: 9,
        rotation: 0.62,
        color: AppColors.sakuraPetal.withValues(alpha: 0.48),
      );
      _drawSinglePetal(
        canvas: canvas,
        center: Offset(size.width - 38, size.height - 86),
        length: 19,
        width: 10.5,
        rotation: 0.92,
        color: AppColors.sakuraPetal.withValues(alpha: 0.44),
      );
      return;
    }

    // Mode subtle untuk halaman Kuis & Ringkasan Skor Akhir:
    // tetap serasi dengan Beranda, namun tenang di sudut tanpa menimpa teks.
    _drawSakuraBlossom(
      canvas: canvas,
      center: Offset(size.width - 14, 24),
      petalLength: 40,
      petalWidth: 21,
      rotation: -0.24,
      petalColor: AppColors.sakuraPetal.withValues(alpha: 0.34),
      centerColor: AppColors.sakuraCore.withValues(alpha: 0.32),
    );
    _drawSakuraBlossom(
      canvas: canvas,
      center: Offset(size.width - 74, 70),
      petalLength: 17,
      petalWidth: 9.5,
      rotation: 0.40,
      petalColor: AppColors.sakuraPetal.withValues(alpha: 0.28),
      centerColor: AppColors.sakuraCore.withValues(alpha: 0.28),
    );
    _drawSakuraBlossom(
      canvas: canvas,
      center: Offset(14, size.height - 18),
      petalLength: 32,
      petalWidth: 17,
      rotation: 0.48,
      petalColor: AppColors.sakuraPetal.withValues(alpha: 0.30),
      centerColor: AppColors.sakuraCore.withValues(alpha: 0.28),
    );
    _drawSinglePetal(
      canvas: canvas,
      center: Offset(size.width - 28, size.height - 54),
      length: 15,
      width: 8.5,
      rotation: 0.85,
      color: AppColors.sakuraCore.withValues(alpha: 0.26),
    );
  }

  void _drawSakuraBlossom({
    required Canvas canvas,
    required Offset center,
    required double petalLength,
    required double petalWidth,
    required double rotation,
    required Color petalColor,
    required Color centerColor,
  }) {
    final Paint petalPaint = Paint()
      ..color = petalColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);

    for (int i = 0; i < 5; i++) {
      canvas.save();
      canvas.rotate((2 * math.pi / 5) * i);
      final Path petal = _buildCleanPetalPath(petalLength, petalWidth);
      canvas.drawPath(petal, petalPaint);
      canvas.restore();
    }

    final Paint corePaint = Paint()
      ..color = centerColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(Offset.zero, petalLength * 0.14, corePaint);

    canvas.restore();
  }

  void _drawSinglePetal({
    required Canvas canvas,
    required Offset center,
    required double length,
    required double width,
    required double rotation,
    required Color color,
  }) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    canvas.drawPath(_buildCleanPetalPath(length, width), paint);
    canvas.restore();
  }

  /// Kelopak tetes/oval simpel dengan ujung membulat lembut — tanpa lekukan tajam
  /// atau celah berlubang sehingga tetap modern dan rapi di ukuran kecil maupun besar.
  Path _buildCleanPetalPath(double length, double width) {
    final double halfW = width / 2;
    return Path()
      ..moveTo(0, -length * 0.10)
      ..cubicTo(
        halfW * 0.95,
        -length * 0.34,
        halfW,
        -length * 0.86,
        0,
        -length,
      )
      ..cubicTo(
        -halfW,
        -length * 0.86,
        -halfW * 0.95,
        -length * 0.34,
        0,
        -length * 0.10,
      )
      ..close();
  }

  @override
  bool shouldRepaint(covariant _SakuraPainter oldDelegate) {
    return oldDelegate.density != density;
  }
}
