import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:screen_layout/screen_layout.dart';

class FontSizer {
  static TextStyle? arialBold10;
  static TextStyle? arialBold10White;
  static TextStyle? arialBold20White;
  static TextStyle? arialBold22White;
  static TextStyle? arialBold18White;
  static TextStyle? arialBold16White;
  static TextStyle? arialBold15White;
  static TextStyle? arialBold14White;
  static TextStyle? arialBold26White;
  static TextStyle? arialBold22;
  static TextStyle? arialBold16;
  static TextStyle? arialBold18;
  static TextStyle? arialBold14;
  static TextStyle? arialBold12;
  static TextStyle? arialBold12White;
  static TextStyle? arialBold8White;
  static TextStyle? arialNarrow14;
  static TextStyle? arialNarrow22;
  static TextStyle? arialNarrow16;
  static TextStyle? arialNarrow16White;
  static TextStyle? arialNarrow12;
  static TextStyle? arialNarrow12White;
  static TextStyle? arialNarrow11;
  static TextStyle? luckiestGuy20;
  static TextStyle? luckiestGuy14;
  init(BuildContext? context) {
    // MediaQueryData queryData = MediaQuery.of(context);
<<<<<<< HEAD
=======
    // double devicePixelRatio = Get.pixelRatio;
>>>>>>> review

    final _arialNarrow14 = TextStyle(
        inherit: true,
        fontSize: 14.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.black,
        fontWeight: FontWeight.w400);
    final _arialNarrow11 = TextStyle(
        inherit: true,
        fontSize: 11.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.black,
        fontWeight: FontWeight.w400);
    final _arialNarrow22 = TextStyle(
        inherit: true,
        fontSize: 22.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.black,
        fontWeight: FontWeight.w400);
    final _arialBold10 = TextStyle(
        inherit: true,
        fontSize: 10.0.fontR,
        fontFamily: 'Arial',
        color: Colors.black,
        fontWeight: FontWeight.w700);
    final _arialBold10White = TextStyle(
        inherit: true,
        fontSize: 10.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold22 = TextStyle(
        inherit: true,
        fontSize: 22.0.fontR,
        fontFamily: 'Arial',
        color: Colors.black,
        fontWeight: FontWeight.w700);
    final _arialBold20White = TextStyle(
        inherit: true,
        fontSize: 20.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold15White = TextStyle(
        inherit: true,
        fontSize: 15.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold22White = TextStyle(
        inherit: true,
        fontSize: 22.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold16White = TextStyle(
        inherit: true,
        fontSize: 16.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold18White = TextStyle(
        inherit: true,
        fontSize: 18.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold26White = TextStyle(
        inherit: true,
        fontSize: 26.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold12 = TextStyle(
        inherit: true,
        fontSize: 12.0.fontR,
        fontFamily: 'Arial',
        color: Colors.black,
        fontWeight: FontWeight.w700);
    final _arialBold12White = TextStyle(
        inherit: true,
        fontSize: 12.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold8White = TextStyle(
        inherit: true,
        fontSize: 8.0.fontR,
        fontFamily: 'Arial',
        color: Colors.white,
        fontWeight: FontWeight.w700);
    final _arialBold14 = TextStyle(
        inherit: true,
        fontSize: 14.0.fontR,
        fontFamily: 'Arial',
        color: Colors.black,
        fontWeight: FontWeight.w700);
    final _arialNarrow12 = TextStyle(
        inherit: true,
        fontSize: 12.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.black,
        fontWeight: FontWeight.w400);
    final _arialNarrow12White = TextStyle(
        inherit: true,
        fontSize: 12.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.white,
        fontWeight: FontWeight.w400);
    final _arialNarrow16 = TextStyle(
        inherit: true,
        fontSize: 16.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.black,
        fontWeight: FontWeight.w400);
    final _arialNarrow16White = TextStyle(
        inherit: true,
        fontSize: 16.0.fontR,
        fontFamily: 'ArialNarrow',
        color: Colors.white,
        fontWeight: FontWeight.w400);
    final _arialBold16 = TextStyle(
        inherit: true,
        fontSize: 16.0.fontR,
        fontFamily: 'Arial',
        color: Colors.black,
        fontWeight: FontWeight.w700);
    final _arialBold18 = TextStyle(
        inherit: true,
        fontSize: 18.fontR,
        fontFamily: 'Arial',
        color: Colors.black,
        fontWeight: FontWeight.w700);
    const _luckiestGuy20 = TextStyle(
        fontFamily: 'LuckiestGuy',
        fontWeight: FontWeightManager.regular,
        inherit: true,
        fontSize: 20,
        color: Colors.white);
    const _luckiestGuy14 = TextStyle(
        fontFamily: 'LuckiestGuy',
        fontWeight: FontWeightManager.regular,
        inherit: true,
        fontSize: 14,
        color: Colors.white);
    luckiestGuy14 = _luckiestGuy14;
    luckiestGuy20 = _luckiestGuy20;
    arialBold14 = _arialBold14;
    arialBold12 = _arialBold12;
    arialBold12White = _arialBold12White;
    arialBold8White = _arialBold8White;
    arialBold10 = _arialBold10;
    arialBold10White = _arialBold10White;
    arialNarrow14 = _arialNarrow14;
    arialNarrow12 = _arialNarrow12;
    arialNarrow12White = _arialNarrow12White;
    arialNarrow16 = _arialNarrow16;
    arialNarrow16White = _arialNarrow16White;
    arialNarrow22 = _arialNarrow22;
    arialNarrow11 = _arialNarrow11;
    arialBold20White = _arialBold20White;
    arialBold26White = _arialBold26White;
    arialBold22 = _arialBold22;
    arialBold22White = _arialBold22White;
    arialBold18White = _arialBold18White;
    arialBold16White = _arialBold16White;
    arialBold16 = _arialBold16;
    arialBold18 = _arialBold18;
    arialBold15White = _arialBold15White;
  }
}

const luckiestGuy20 = TextStyle(
    fontFamily: 'LuckiestGuy',
    fontWeight: FontWeightManager.regular,
    inherit: true,
    fontSize: 20,
    color: Colors.white);

final titleText1White = TextStyle(
    fontFamily: 'Arial',
    fontWeight: FontWeightManager.bold,
    fontSize: Dimensions.fontSizeLarge,
    color: Colors.white);
final titleText1Black = TextStyle(
  fontFamily: 'Arial',
  fontWeight: FontWeightManager.bold,
  fontSize: Dimensions.fontSizeLarge,
  color: Colors.black,
);
final subTitleText1White = TextStyle(
    fontFamily: 'Arial',
    fontWeight: FontWeightManager.bold,
    fontSize: Dimensions.fontSizeSmall,
    color: Colors.white);
final subTitleText1Black = TextStyle(
    fontFamily: 'Arial',
    fontWeight: FontWeightManager.bold,
    fontSize: Dimensions.fontSizeSmall,
    color: Colors.black);
final subTitleText1Grey = TextStyle(
    fontFamily: 'Arial',
    fontWeight: FontWeightManager.regular,
    fontSize: Dimensions.fontSizeDefault,
    color: Colors.grey);
final titleText1Purple = TextStyle(
    fontFamily: 'Arial',
    fontWeight: FontWeightManager.bold,
    fontSize: Dimensions.fontSizeLarge,
    color: AppColors.purplePrimary);

final titleText2White = TextStyle(
    fontFamily: 'Arial',
    fontWeight: FontWeightManager.bold,
    fontSize: Dimensions.fontSizeDefault,
    color: Colors.white);

final titleText3White = TextStyle(
    fontFamily: 'LuckiestGuy',
    fontWeight: FontWeightManager.regular,
    fontSize: Dimensions.fontSizeLarge,
    color: Colors.white);
final titleText4White = TextStyle(
    fontFamily: 'LuckiestGuy',
    fontWeight: FontWeightManager.regular,
    fontSize: Dimensions.fontSizeExtraLarge,
    color: Colors.white);

class FontWeightManager {
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

class FontSize {
  static const double s12 = 11.0;
  static const double s14 = 13.0;
  static const double s16 = 14.0;
  static const double s17 = 16.0;
  static const double s18 = 17.0;
  static const double s20 = 20.0;
  static const double s24 = 24.0;
  static const double s25 = 25.0;
  static const double s28 = 28.0;
  static const double s32 = 32.0;
  static const double s40 = 40.0;
}

class Dimensions {
  static double fontSizeTest = 3.h;

  static double fontSizeExtraSmall = ScreenHelpers.isMobile ? 10 : 14;
  static double fontSizeSmall = ScreenHelpers.isMobile ? 2.h : 2.h;
  static double fontSizeDefault = ScreenHelpers.isMobile ? 3.h : 2.5.h;
  static double fontSizeLarge = 3.h;

  static double fontSizeExtraLarge = ScreenHelpers.isMobile ? 4.h : 4.h;
  static double fontSizeOverLarge = ScreenHelpers.isMobile ? 24 : 28;

  static const double paddingSizeExtraSmall = 5.0;
  static const double paddingSizeSmall = 10.0;
  static const double paddingSizeDefault = 15.0;
  static const double paddingSizeLarge = 20.0;
  static const double paddingSizeExtraLarge = 25.0;

  static const double radiusSmall = 5.0;
  static const double radiusDefault = 10.0;
  static const double radiusLarge = 15.0;
  static const double radiusExtraLarge = 20.0;

  static const double webMaxWidth = 1170;

  static const double fontSizeExtraSmallConst = 10.0;
  static const double fontSizeSmallConst = 12.0;
  static const double fontSizeDefaultConst = 14.0;
  static const double fontSizeLargeConst = 16.0;
  static const double fontSizeExtraLargeConst = 18.0;
  static const double fontSizeOverLargeonstConst = 24.0;
}
