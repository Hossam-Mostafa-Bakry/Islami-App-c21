import 'package:islami_app/core/app_colors.dart';
import 'package:material_ui/material_ui.dart';

abstract class AppTheme {
  static ThemeData getThemeData() => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBlack,
    bottomNavigationBarTheme:
    const BottomNavigationBarThemeData(
      backgroundColor: AppColors.primary,
      selectedItemColor: AppColors.white,
      unselectedItemColor: AppColors.darkBlack,
    ),
  );

}