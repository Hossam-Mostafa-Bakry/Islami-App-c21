import 'package:islami_app/core/app_theme.dart';
import 'package:islami_app/modules/layout/pages/layout_view.dart';
import 'package:islami_app/modules/splash/pages/splash_view.dart';
import 'package:islami_app/modules/intro/intro_view.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami App',
      theme: AppTheme.getThemeData(),
      debugShowCheckedModeBanner: false,

      initialRoute: SplashView.routeName,

      routes: {
        SplashView.routeName: (context) => const SplashView(),

        IntroView.routeName: (context) => const IntroView(),

        LayoutView.routeName: (context) => const LayoutView(),
      },
    );
  }
}