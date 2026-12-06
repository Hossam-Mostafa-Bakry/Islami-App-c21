import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/gen/assets.gen.dart';
import 'package:islami_app_c21/core/theme/app_colors.dart';
import 'package:islami_app_c21/core/utils/shared_pref_storge_utils.dart';
import 'package:islami_app_c21/modules/layout/pages/layout_view.dart';
import 'package:islami_app_c21/modules/on_boarding/custom_Indicator.dart';
import 'package:islami_app_c21/modules/on_boarding/on_boarding_page.dart';

class AllOnboarding extends StatefulWidget {
  const AllOnboarding({super.key});

  static const String routeName = '/on_boarding';

  @override
  State<AllOnboarding> createState() => _AllOnboardingState();
}

class _AllOnboardingState extends State<AllOnboarding> {
  final PageController _controller = PageController();
  int index = 0;

  late final List<OnBoardingPage> _pages = [
    OnBoardingPage(
      image: Assets.images.tarhep.image(),
      text: "Welcome To Islami App",
    ),
    OnBoardingPage(
      image: Assets.images.welcome.image(),
      text: "Welcome To Islami App",
      subtext: "We Are Very Excited To Have You In Our Community",
    ),
    OnBoardingPage(
      image: Assets.images.kabba.image(),
      text: "Reading the Quran",
      subtext: "Read, and your Lord is the Most Generous",
    ),
    OnBoardingPage(
      image: Assets.images.bearish.image(),
      text: "Bearish",
      subtext: "Praise the name of your Lord, the Most High",
    ),
    OnBoardingPage(
      image: Assets.images.radio.image(),
      text: "Holy Quran Radio",
      subtext:
      "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];

  bool get _isLast => index == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 250),
      curve: Curves.linear,
    );
  }

  Future<void> _finish() async {
    await SharedPrefStorgeUtils.setbool("isFirstTime", false);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LayoutView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttonStyle = Theme.of(
      context,
    ).textTheme.titleSmall!.copyWith(fontSize: 16, color: AppColors.primary);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => index = value),
                children: _pages,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 70,
                  child: index == 0
                      ? null
                      : TextButton(
                    onPressed: () => _goTo(index - 1),
                    child: Text("Back", style: buttonStyle),
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pages.length, (currentIndex) {
                    return CustomIndicator(active: currentIndex == index);
                  }),
                ),
                const Spacer(),
                SizedBox(
                  width: 70,
                  child: TextButton(
                    onPressed: _isLast ? _finish : () => _goTo(index + 1),
                    child: Text(
                      _isLast ? "Finish" : "Next",
                      textAlign: TextAlign.center,
                      style: buttonStyle,
                    ),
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