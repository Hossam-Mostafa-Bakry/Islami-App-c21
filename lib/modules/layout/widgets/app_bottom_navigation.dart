import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/modules/layout/widgets/bottom_nav_item.dart';
import 'package:material_ui/material_ui.dart';

class AppBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const AppBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onItemTapped,
      backgroundColor: AppColors.primary,
      showUnselectedLabels: false,
      selectedItemColor: AppColors.white,
      selectedLabelStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      selectedIconTheme: const IconThemeData(size: 30),
      unselectedIconTheme: const IconThemeData(size: 25),
      items: BottomNavItem.items,
    );
  }
}

