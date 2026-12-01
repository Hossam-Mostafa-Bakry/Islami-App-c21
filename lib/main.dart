import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/theme/app_theme_manager.dart';
import 'package:islami_app_c21/modules/layout/pages/layout_view.dart';
import 'package:islami_app_c21/modules/on_boarding/all_onboarding.dart';
import 'package:islami_app_c21/modules/quran/quran_details_view.dart';
import 'package:islami_app_c21/modules/splash/pages/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami',
      theme: AppThemeManager.getThemeData(),
      debugShowCheckedModeBanner: false,
      initialRoute: SplashView.routeName,
      routes: {
        SplashView.routeName: (context) => SplashView(),
        AllOnboarding.routeName: (context) => const AllOnboarding(),
        LayoutView.routeName: (context) => LayoutView(),
        QuranDetailsView.routeName: (context) => QuranDetailsView(),
      },
    );
  }
}