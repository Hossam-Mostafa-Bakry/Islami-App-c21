import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/intro/intro_page.dart';
import 'package:material_ui/material_ui.dart';

class TasbeehScreen extends StatelessWidget {
  const TasbeehScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroPage(
      image: Assets.images.dua,
      title: 'Bearish',
      description:
      'Praise the name of your Lord, the Most High',
    );
  }
}