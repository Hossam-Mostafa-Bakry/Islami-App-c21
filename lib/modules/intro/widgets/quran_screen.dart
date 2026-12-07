import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/intro/intro_page.dart';
import 'package:material_ui/material_ui.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroPage(
      image: Assets.images.quran,
      title: 'Reading the Quran',
      description:
      'Read, and your Lord is the Most Generous',
    );
  }
}