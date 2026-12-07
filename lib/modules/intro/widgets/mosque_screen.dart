import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/modules/intro/intro_page.dart';
import 'package:material_ui/material_ui.dart';

class MosqueScreen extends StatelessWidget {
  const MosqueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroPage(
      image: Assets.images.kaaba,
      title: 'Welcome To Islami',
      description:
      'We Are Very Excited To Have You In Our Community',
    );
  }
}