// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class CircleButton extends AppWidgetState {
  final bool isGreen;
  final double? buttonSize;
  final IconData icon;
  double? iconSize;
  CircleButton({
    super.key,
    this.isGreen = true,
    this.buttonSize,
    required this.icon,
    this.iconSize,
  });

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      padding: const EdgeInsets.all(0),
      height: buttonSize ?? (isMobile
              ? 50
              : 92),
      width: buttonSize ?? (isMobile
              ? 50
              : 92),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isGreen
              ? [ThemeColor.greenGradient3Color, ThemeColor.greenColor]
              : [ThemeColor.redGradientColor, ThemeColor.redColor],
        ),
        border: Border.all(
            color: isGreen
                ? AppColors.greenBorderColor
                : ThemeColor.redBorderColor),
        borderRadius: const BorderRadius.all(Radius.circular(50)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.imageBoxshadowColor,
            offset: Offset(0, 3),
            blurRadius: 6.0,
            spreadRadius: 6.0,
          ),
        ],
      ),
      child: Icon(
        icon, //Icons.play_arrow_rounded,
        color: Colors.white,
        size: iconSize ?? (isMobile
                ? 30
                : 60),
      ),
    );
  }
}
