
import 'package:islami_app/modules/hadith/hadith_view.dart';
import 'package:islami_app/modules/quran/quran_view.dart';
import 'package:islami_app/modules/radio/radio_view.dart';
import 'package:islami_app/modules/tasbeeh/pages/tasbeeh_screen.dart';
import 'package:islami_app/modules/times/times_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/modules/layout/widgets/bottom_nav_item.dart';
class LayoutView extends StatefulWidget {
  static const String routeName = '/layout_view';

  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const QuranView(),
      const HadithView(),
      const TasbeehScreen(),
      const RadioView(),
      const TimesView() ,
    ];

    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: Container(
        color: AppColors.primary,
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.primary,
          elevation: 0,
          showUnselectedLabels: false,
          selectedItemColor: AppColors.white,
          unselectedItemColor: AppColors.darkBlack,
          items: BottomNavItem.items,
        ),
      ),
    );
  }
}
