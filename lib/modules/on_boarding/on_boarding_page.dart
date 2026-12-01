import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/gen/assets.gen.dart';
import 'package:islami_app_c21/core/theme/app_colors.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.image,
    required this.text,
    this.subtext,
  });

  final Image image;
  final String text;
  final String? subtext;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 25,
      children: [
        Assets.images.headerImg.image(width: 300, height: 170),
        Expanded(child: image),
        Text(
          text,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge!.copyWith(
            fontSize: 24,
            color: AppColors.primary,
          ),
        ),
        if (subtext != null)
          Text(
            subtext!,
            textAlign: TextAlign.center,
            style: textTheme.titleSmall!.copyWith(
              fontSize: 20,
              color: AppColors.primary,
            ),
          ),
        const SizedBox(height: 10),
      ],
    );
  }
}