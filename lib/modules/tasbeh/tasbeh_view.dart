import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/gen/assets.gen.dart';
import 'package:islami_app_c21/core/theme/app_colors.dart';

class TasbehView extends StatefulWidget {
  const TasbehView({super.key});

  @override
  State<TasbehView> createState() => _TasbehViewState();
}

class _TasbehViewState extends State<TasbehView> {
  static const int _beadsCount = 33;

  final List<String> _azkar = const [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
    'لا إله إلا الله',
  ];

  int _azkarIndex = 0;
  int _counter = 0;
  double _turns = 0;

  void _onTap() {
    setState(() {
      if (_counter == _beadsCount) {
        _counter = 1;
        _azkarIndex = (_azkarIndex + 1) % _azkar.length;
      } else {
        _counter++;
      }
      _turns += 1 / _beadsCount;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _turns = 0;
      _azkarIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.darkBlack,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Assets.images.sebhaBg.image(
            fit: BoxFit.cover,
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.darkBlack.withValues(alpha: 0.75),
                  AppColors.darkBlack.withValues(alpha: 0.95),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 10,
                  ),
                  child: Assets.images.headerImg.image(),
                ),
                const SizedBox(height: 8),
                Text(
                  'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                  style: textTheme.titleLarge?.copyWith(fontSize: 26),
                ),
                const SizedBox(height: 12),

                // مقبض السبحة
                Assets.images.sebhaHead.image(
                  width: 150,
                  height: 85,
                  fit: BoxFit.contain,
                ),

                Expanded(
                  child: Center(
                    child: GestureDetector(
                      onTap: _onTap,
                      behavior: HitTestBehavior.opaque,
                      child: SizedBox(
                        width: 300,
                        height: 300,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedRotation(
                              turns: _turns,
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                              child: CustomPaint(
                                size: const Size(300, 300),
                                painter: _BeadsPainter(
                                  count: _beadsCount,
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 16,
                              children: [
                                Text(
                                  _azkar[_azkarIndex],
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 30,
                                  ),
                                ),
                                Text(
                                  '$_counter',
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 32,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: _reset,
                  icon: const Icon(
                    Icons.refresh,
                    color: AppColors.primary,
                  ),
                  label: Text(
                    'Reset',
                    style: textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BeadsPainter extends CustomPainter {
  final int count;

  _BeadsPainter({required this.count});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const beadRadius = 15.0;
    final ringRadius = size.width / 2 - beadRadius - 2;

    for (int i = 0; i < count; i++) {
      final angle = (2 * math.pi / count) * i - math.pi / 2;
      final pos = Offset(
        center.dx + ringRadius * math.cos(angle),
        center.dy + ringRadius * math.sin(angle),
      );

      final paint = Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.3),
          colors: [Color(0xFFF3D690), AppColors.primary, Color(0xFFB98A33)],
          stops: [0, 0.6, 1],
        ).createShader(Rect.fromCircle(center: pos, radius: beadRadius));

      canvas.drawCircle(pos, beadRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BeadsPainter oldDelegate) =>
      oldDelegate.count != count;
}