import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';

class IntroPage extends StatelessWidget {
  final AssetGenImage image;
  final String title;
  final String description;

  const IntroPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        const SizedBox(height: 10),

        Assets.images.islami.image(
          width: 250,
          height: 130,
          fit: BoxFit.contain,
        ),

        Expanded(
          child: Center(
            child: image.image(
              width: double.infinity,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
          ),
        ),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFFE2BE7F),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFE2BE7F),
              fontSize: 15,
            ),
          ),
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}