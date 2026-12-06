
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

  int _counter = 30;
  int _dhikrIndex = 0;
  double _turns = 0.0;

  final List<String> _dhikrs = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
  ];

  void _onTasbehTapped() {
    setState(() {
      _counter++;
      _turns += 1 / _beadsCount;

      if (_counter > _beadsCount) {
        _counter = 0;
        _dhikrIndex = (_dhikrIndex + 1) % _dhikrs.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;

    final double ringSize =
    (screenWidth * 0.8).clamp(240.0, 340.0);

    final double tailHeight = ringSize * 0.24;
    final double tailOverlap = tailHeight * 0.5;
    final double tailLift = tailHeight * 0.15;

    final double ringTop =
        tailHeight - tailOverlap + tailLift;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.sebhaBg1.image().image,
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.45),
            BlendMode.darken,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Assets.images.headerImg.image(height: 120),

            const SizedBox(height: 10),

            const Text(
              "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontFamily: "Janna",
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),

            Expanded(
              child: Center(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _onTasbehTapped,
                  child: SizedBox(
                    width: ringSize,
                    height: ringTop + ringSize,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        // Beads Ring
                        Positioned(
                          top: ringTop,
                          child: AnimatedRotation(
                            turns: _turns,
                            duration: const Duration(
                              milliseconds: 250,
                            ),
                            curve: Curves.easeOut,
                            child: Assets.images.sebhaBody11.image(
                              width: ringSize,
                              height: ringSize,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        // Sebha Tail
                        Positioned(
                          top: -10,
                          child: Assets.images.sabhaHid.image(
                            height: 86,
                            fit: BoxFit.contain,
                          ),
                        ),

                        // Dhikr and Counter
                        Positioned(
                          top: ringTop + ringSize * 0.36,
                          width: ringSize,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _dhikrs[_dhikrIndex],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: "Janna",
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                _counter.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: "Janna",
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
