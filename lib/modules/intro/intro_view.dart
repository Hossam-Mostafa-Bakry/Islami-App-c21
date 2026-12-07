import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'widgets/welcome_screen.dart';
import 'widgets/mosque_screen.dart';
import 'widgets/quran_screen.dart';
import 'widgets/tasbeeh_screen.dart';
import 'widgets/radio_screen.dart';

import '../layout/pages/layout_view.dart';

class IntroView extends StatefulWidget {
  static const String routeName = '/intro';

  const IntroView({super.key});

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {

  final PageController pageController = PageController();

  int currentIndex = 0;

  final List<Widget> screens = const [
    WelcomeScreen(),
    MosqueScreen(),
    QuranScreen(),
    TasbeehScreen(),
    RadioScreen(),
  ];

  Future<void> finishIntro() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('introSeen', true);

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      LayoutView.routeName,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202020),

      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: PageView(
                controller: pageController,

                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },

                children: screens,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),

              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  TextButton(
                    onPressed: currentIndex == 0
                        ? null
                        : () {
                      pageController.previousPage(
                        duration: const Duration(
                          milliseconds: 300,
                        ),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Text(
                      'Back',
                      style: TextStyle(
                        color: Color(0xFFE2BE7F),
                      ),
                    ),
                  ),

                  Row(
                    children: List.generate(
                      screens.length,
                          (index) => Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 3,
                        ),
                        width: currentIndex == index ? 18 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: currentIndex == index
                              ? const Color(0xFFE2BE7F)
                              : Colors.white,
                          borderRadius:
                          BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      if (currentIndex < screens.length - 1) {
                        pageController.nextPage(
                          duration: const Duration(
                            milliseconds: 300,
                          ),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        finishIntro();
                      }
                    },
                    child: Text(
                      currentIndex == screens.length - 1
                          ? 'Finish'
                          : 'Next',
                      style: const TextStyle(
                        color: Color(0xFFE2BE7F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}