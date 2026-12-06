import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/gen/assets.gen.dart';
import 'package:islami_app_c21/core/utils/shared_pref_storge_utils.dart';
import 'package:islami_app_c21/modules/layout/pages/layout_view.dart';
import 'package:islami_app_c21/modules/on_boarding/all_onboarding.dart';

class SplashView extends StatefulWidget {
  static const String routeName = '/splash';

  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    /// 1- push
    /// 2- pushReplacement
    /// 3- pushAndRemoveUntil
    /// 4- pop

    await Future.delayed(const Duration(seconds: 2));

    final isFirstTime =
        await SharedPrefStorgeUtils.getbool("isFirstTime") ?? true;

    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      isFirstTime ? AllOnboarding.routeName : LayoutView.routeName,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Assets.images.splashLogo.svg()));
  }
}