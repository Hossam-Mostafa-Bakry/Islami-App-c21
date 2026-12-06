import 'package:flutter/material.dart';
import 'package:islami_app_c21/core/theme/app_colors.dart';

class CustomIndicator extends StatelessWidget {
  final bool active;

  const CustomIndicator({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    double indicatorWidth = active ? 20 : 10;
    Color indicatorColor = active ? AppColors.primary : AppColors.lightgray;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        width: indicatorWidth,
        height: 10,
        decoration: BoxDecoration(
          color: indicatorColor,
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}