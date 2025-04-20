import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';

class ThemeHelperComponents {
  static BoxBorder border(
          {double width = 1.0,
          double opacity = 1,
          Color color = AppColors.white}) =>
      Border.all(width: width, color: color.withOpacity(opacity));

  static BoxBorder borderWithOpacity(
          {double width = 1.0,
          double opacity = 0.1,
          Color color = AppColors.white}) =>
      border(width: width, color: color, opacity: opacity);

  static whiteBorder() => border();
  static whiteBorder1A() => borderWithOpacity();

  static DecorationImage blendImage({
    double opacity = 0.25,
    Color color = AppColors.black,
    BlendMode blend = BlendMode.dstIn,
    required String assetImage,
  }) =>
      DecorationImage(
        image: AssetImage(assetImage),
        fit: BoxFit.fill,
        colorFilter: ColorFilter.mode(color.withOpacity(opacity), blend),
      );

  static textFieldBoxShadow() => const BoxShadow(
        color: Color(0x08000000),
        offset: Offset(-7.960204409454693e-16, 13),
        blurRadius: 13,
      );

  static containerBoxShadow() => const BoxShadow(
        color: Color(0x01000000),
        offset: Offset(-1.3471114584343458e-15, 22),
        blurRadius: 22,
      );

  static textFieldDecoration() => BoxDecoration(
          borderRadius: BorderRadius.circular(17.0),
          color: AppColors.appBarColor,
          border: borderWithOpacity(opacity: .2),
          boxShadow: [
            textFieldBoxShadow(),
          ]);

  static boxDecoration({DecorationImage? imageDecoration}) => BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        color: AppColors.darkBlue.withOpacity(.1),
        border: borderWithOpacity(opacity: .1),
        image: imageDecoration,
        boxShadow: [
          containerBoxShadow(),
        ],
      );
}
