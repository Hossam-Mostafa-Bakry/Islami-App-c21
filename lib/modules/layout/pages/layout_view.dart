
import 'package:islami_app/modules/tasbeeh/pages/tasbeeh_screen.dart';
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
      const Center(child: Text('Quran Page')),
      const Center(child: Text('Hadeth Page')),
      const TasbeehScreen(),
      const Center(child: Text('Radio Page')),
      const Center(child: Text('Time Page')),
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
