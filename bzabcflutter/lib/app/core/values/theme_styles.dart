import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:screen_layout/screen_layout.dart';

// Text Styles

class ThemeStyle {
  static const String arialFontFamily = "Arial";
  static const String helveticaFontFamily = "Helvetica";
  static const String montserratFontFamily = "Montserrat";

  static const String luckiestGuyFontFamily = "LuckiestGuy";
  static const String futuraPTFontFamily = "FuturaPT";
  static const String bzabcFontFamily = "BZabc";
// To make it clear which weight we are using, we'll define the weight even for regular
// fonts
  static TextStyle heading1Style = const TextStyle(
    fontSize: 34,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w400,
  );

  static TextStyle heading2Style = const TextStyle(
      fontSize: 30,
      fontFamily: arialFontFamily,
      fontWeight: FontWeight.w400,
      color: AppColors.colorPrimaryGreen,
      height: 1.2);

  static TextStyle heading3Style = const TextStyle(
    fontSize: 24,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w400,
  );
  static TextStyle heading4Style = TextStyle(
    fontSize: ScreenHelpers.isMobile ? 20 : 28,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w500,
    color: AppColors.colorLightBlue,
    height: 1.2,
  );
  static TextStyle heading4StyleArial = const TextStyle(
    fontSize: 20,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w700,
    color: AppColors.colorLightBlue,
    height: 1.2,
  );

  static TextStyle headlineStyle = const TextStyle(
    fontSize: 30,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w700,
  );

  static TextStyle bodyStyle = const TextStyle(
    fontSize: 16,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w400,
    color: ThemeColor.green00Color,
    height: 1.3,
  );

  static TextStyle subheadingStyle = TextStyle(
    fontSize: 17.sp,
    fontFamily: arialFontFamily,
    color: ThemeColor.greyA4Color,
    fontWeight: FontWeight.w400,
   // height: 1.2,
  );

  static TextStyle body2Style = TextStyle(
    fontSize: 14.sp,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w400,
  );

  static TextStyle captionStyle = TextStyle(
      fontSize: 13.sp,
      fontFamily: arialFontFamily,
      fontWeight: FontWeight.w700,
      color: ThemeColor.greyA4Color);

  static TextStyle heading1Style_2 = const TextStyle(
    fontSize: 40,
    fontFamily: arialFontFamily,
    fontWeight: FontWeight.w700,
  );
}
