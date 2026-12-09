
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';

class BottomNavItem {
  final Widget icon;
  final Widget activeIcon;
  final String label;

  const BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  static List<BottomNavigationBarItem> get items => [

    BottomNavigationBarItem(
      icon: Assets.icons.icQuran.svg(),
      activeIcon: Assets.icons.icQuran.svg(
        colorFilter: ColorFilter.mode(
          AppColors.darkBlack,
          BlendMode.srcIn,
        ),
      ),
      label: 'Quran',
    ),

    BottomNavigationBarItem(
      icon: Assets.icons.icHadeth.svg(),
      activeIcon: Assets.icons.icHadeth.svg(
        colorFilter: ColorFilter.mode(
          AppColors.darkBlack,
          BlendMode.srcIn,
        ),
      ),
      label: 'Hadith',
    ),

    BottomNavigationBarItem(
      icon: Assets.icons.icSebha.svg(),
      activeIcon: Assets.icons.icSebha.svg(
        colorFilter: ColorFilter.mode(
          AppColors.darkBlack,
          BlendMode.srcIn,
        ),
      ),
      label: 'Tasbeeh',
    ),

    BottomNavigationBarItem(
      icon: Assets.icons.icRadio.svg(),
      activeIcon: Assets.icons.icRadio.svg(
        colorFilter: ColorFilter.mode(
          AppColors.darkBlack,
          BlendMode.srcIn,
        ),
      ),
      label: 'Radio',
    ),

    BottomNavigationBarItem(
      icon: Assets.icons.icTime.svg(),
      activeIcon: Assets.icons.icTime.svg(
        colorFilter: ColorFilter.mode(
          AppColors.darkBlack,
          BlendMode.srcIn,
        ),
      ),
      label: 'Time',
    ),

  ];
}

