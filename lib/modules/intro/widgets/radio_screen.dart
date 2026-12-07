import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/intro/intro_page.dart';
import 'package:material_ui/material_ui.dart';

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroPage(
      image: Assets.images.radio,
      title: 'Holy Quran Radio',
      description:
      'You can listen to the Holy Quran Radio through the application for free and easily',
    );
  }
}