import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/intro/intro_view.dart';
import 'package:material_ui/material_ui.dart';

class SplashView extends StatefulWidget {
  static const String routeName = '/splash';

  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState() {
    super.initState();
    checkIntro();
  }
  Future<void> checkIntro() async {
    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    Navigator.of(context).pushReplacementNamed(
      IntroView.routeName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [

          Positioned.fill(
            child: Assets.images.backgroundSplash.image(
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),

          Positioned(
            top: size.height * 0.06,
            right: size.width * 0.06,
            child: Assets.images.glow.image(
              width: size.width * 0.16,
              filterQuality: FilterQuality.high,
            ),
          ),

          Positioned(
            top: size.height * 0.25,
            left: 0,
            child: Assets.images.shapeLeft.image(
              width: size.width * 0.23,
              filterQuality: FilterQuality.high,
            ),
          ),

          Positioned(
            bottom: size.height * 0.15,
            right: 0,
            child: Assets.images.shapeRight.image(
              width: size.width * 0.24,
              filterQuality: FilterQuality.high,
            ),
          ),

          Positioned(
            top: 70,
            left: 0,
            right: 0,
            child: Assets.images.mosque.image(
              width: 150,
              height: 100,
              fit: BoxFit.contain,
            ),
          ),

          Center(
            child: Assets.images.splashLogo.svg(
              width: 180,
              height: 180,
            ),
          ),
        ],
      ),
    );
  }
}