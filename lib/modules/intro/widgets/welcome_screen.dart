import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/intro/intro_page.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroPage(
      image: Assets.images.welcome,
      title: 'Welcome To Islami App',
      description: 'Welcome To Islami App',
    );
  }
}