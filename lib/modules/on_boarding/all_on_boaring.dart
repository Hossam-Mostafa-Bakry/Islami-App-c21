
import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/gen/assets.gen.dart';
import 'package:islami_app_c21/core/theme/app_colors.dart';
import 'package:islami_app_c21/modules/layout/pages/layout_view.dart';
import 'package:islami_app_c21/modules/on_boarding/custom_Indictor.dart';
import 'package:islami_app_c21/modules/on_boarding/on_boarding_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AllOnboarding extends StatefulWidget {
  const AllOnboarding({super.key});

  static const String routeName = '/on_bording';

  @override
  State<AllOnboarding> createState() => _AllOnboardingState();
}

class _AllOnboardingState extends State<AllOnboarding> {
  PageController controller = PageController();
  int index = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (value) {
                  setState(() {
                    index = value;
                  });
                },
                children: [
                  OnBoardingPage(
                    image: Assets.images.tarhib.image(),
                    text: "Welcome To Islmi App",
                  ),
                  OnBoardingPage(
                    image: Assets.images.kabba.image(),
                    text: "Welcome To Islmi App",
                    subtext:
                    "We Are Very Excited To Have You In Our Community",
                  ),
                  OnBoardingPage(
                    image: Assets.images.frame31.image(),
                    text: "Reading the Quran",
                    subtext:
                    "Read, and your Lord is the Most Generous",
                  ),
                  OnBoardingPage(
                    image: Assets.images.bearish.image(),
                    text: "Bearish",
                    subtext:
                    "Praise the name of your Lord, the Most High",
                  ),
                  OnBoardingPage(
                    image: Assets.images.radio.image(),
                    text: "Holy Quran Radio",
                    subtext:
                    "You can listen to the Holy Quran Radio through the application for free and easily",
                  ),
                ],
              ),
            ),

            Row(
              children: [
                if (index > 0)
                  TextButton(
                    onPressed: () {
                      controller.previousPage(
                        duration: Duration(milliseconds: 250),
                        curve: Curves.linear,
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(color: AppColors.primary),
                    ),
                  )
                else
                  SizedBox(width: 70),

                Spacer(),

                Row(
                  children: List.generate(
                    5,
                        (i) => CustomIndicator(active: i == index),
                  ),
                ),

                Spacer(),

                TextButton(
                  onPressed: () async {
                    if (index < 4) {
                      controller.nextPage(
                        duration: Duration(milliseconds: 250),
                        curve: Curves.linear,
                      );
                    } else {
                      final prefs =
                      await SharedPreferences.getInstance();

                      await prefs.setBool("isFirstTime", false);

                      if (!mounted) return;

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LayoutView(),
                        ),
                      );
                    }
                  },
                  child: Text(
                    index == 4 ? "Finish" : "Next",
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
