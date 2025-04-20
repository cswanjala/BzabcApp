// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color pageBackground = Color(0xff2e338e);
  static const Color statusBarColor = Color(0xFF04105A);
  //static Color appBarColor = Color(0xFF020659).withOpacity(.2);
  // static Color appBarColor = Color(0xFF020659);
  static Color appBarColor = const Color(0xFF2E338C);
  static const Color appBarColorAlt = Color(0xff6d66c6);
  static const Color appBarColorAlt2 = Color(0xff252a82);
  // static Color appBarColor = Colors.red;
  static const Color imageBorderColorPurple = Color(0xFF585CA3);
  static const Color imageBorderColorPurpleIcon = Color(0xFF524FFF);
  static const Color imageBorderColorYellow = Color(0xFFF7C011);

  static const Color imageBoxshadowColor = Color(0xff0000000d);
  static const Color appBarIconColor = Color(0xFFFFFFFF);
  static const Color appBarTextColor = Color(0xFFFFFFFF);

  static const Color bluePrimary = Color(0xFF00BBFF);
  static const Color blueDark = Color(0xff3463B6);
  static const Color greenPrimary = Color(0xFF00BC5E);
  static const Color greenDark = Color(0xff067038);
  static const Color pageBackgroundAlt2 = Color(0xffedf4ff);

  static const Color centerTextColor = Color(0XFFA4A3A1);
  static const Color colorPrimarySwatch = Color(0xFF3FA9F5);
  static const Color colorPrimaryGreen = Color(0xFF3FBF48);
  static const Color greenAlternate = Color(0xFF40bf47);
  static const Color colorPrimaryOpacity40 = Color(0x663FBF48);
  static Color colorPrimaryDark = const Color(0xFF00AB6E);
  static Color colorPrimaryLight = const Color(0xFF3FBF48).withOpacity(.7);
  static const Color colorAccent = Color(0xFFF2A71B);
  static const Color colorYellow = Color(0XFFFFFF00);

  static const Color colorLightBlue = Color(0xFF3FA9F5);
  static const Color colorLightPurple = Color(0xFFAEACFF);
  static const Color colorPurpleAlt = Color(0xFF252981);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color darkBlue = Color(0xFF020659);
  static const Color lightGreyColor = Color(0xFFc5c4c3);
  static Color greyShimmer = Colors.grey[400]!;
  static const Color lightGrey = Color(0xffd6d6e8);
  static const Color errorColor = Color(0xFFF2071B);
  static const Color colorRedPrimary = Color(0xFFbf1717);
  static const Color colorDark = Color(0xFF323232);

  static const Color buttonBgColor = colorPrimaryGreen;
  static const Color disabledButtonBgColor = Color(0xFFBFBFC0);
  static const Color defaultRippleColor = Color(0x0338686A);

  static const Color textColorPrimary = Color(0xFF707070);

  static const Color textColorSecondary = Color(0xFFA4A3A1);
  static const Color textColorTag = colorPrimaryGreen;
  static const Color textColorGreyLight = Color(0xFFC5C5C5);
  static const Color textColorGreyDark = Color(0xFF424242);
  static const Color textColorBlueGreyDark = Color(0xFF999999);
  static const Color textColorCyan = Color(0xFF3FBF48);
  static const Color textColorWhite = Color(0xFFFFFFFF);
  static Color searchFieldTextColor = const Color(0xFF323232).withOpacity(0.5);

  static const Color iconColorDefault = Color(0xFF4B409A);
  static const Color purplePrimary = Color(0xFF5c59ff);

  static Color barrierColor = const Color(0xFF000000).withOpacity(0.5);

  static Color timelineDividerColor = const Color(0x5438686A);

  static const Color gradientStartColor = Color(0xFFEFEFEF);
  static const Color gradientEndColor = Color(0xFF999999);
  static const Color silverAppBarOverlayColor = Color(0x80323232);

  static const Color switchActiveColor = colorPrimaryGreen;
  static const Color switchInactiveColor = Color(0xFFABABAB);
  static const Color tableBlackColor = Color(0xFF100303);
  static const Color yellowProgressBarColor = Color(0xFFF6DAAC);
  static const Color greyProgressBarColor = Color(0xFFBDCCD4);
  static const Color greenProgressBarColor = Color(0xFFBDDAB9);
  static const Color redProgressBarColor = Color(0xFFECB0B7);
  static const Color greySmallColor = Color(0xFF818181);
  static const Color greyprogressBar2Color = Color(0xFFEAEDEF);
  static const Color greenLinearGradientColor = Color(0xFFDDFFA9);
  static const Color greenBorderColor = Color(0xFF99F212);
  static const Color redBorderColor = Color(0xFFDC9494);

  static const Color purpleBgChatMain = Color(0xff3C34A4);
  static const Color offWhiteBgChatMain = Color(0xffE6E4FE);

  static Color headerBlue = const Color(0xff31309C);
  static Color headerBg = const Color(0xff6B6AD7);
  static Color upperBg = const Color(0xff8970E0);
  static Color lowerBg = const Color(0xff5B43B2);
  static Color keypadBg = const Color(0xff01105E);
  static Color starContainerBg = const Color(0xff8E68DD);
  static Color ansContainerBg = const Color(0xffBEAAFF);
  static Color starGreen = const Color(0xff038FCD);
  static Color starYellow = const Color(0xffFFCF03);
  static Color sideMenu = const Color(0xffA530EF);
  static Color progressOrange = const Color(0xffFF9903);
  static Color progressGrey = const Color(0xff6E6F71);
  static Color blueBg = const Color.fromRGBO(94, 167, 239, 1);
  static Color blueBg2 = const Color(0xFFEBF2FC);
  static Color purpleBorder = const Color.fromRGBO(107, 130, 244, 1);

  // static const Color pinkAlertColor = Color(0xffA712C9);
  // static const Color skyBlueAlertColor = Color(0xff35A9DB);
  // static const Color greenAlertColor = Color(0xff53CB00);
  // static const Color redAlertColor = Color(0xffE80008);
  // static const Color orangeAlertColor = Color(0xffFFAA00);

  // messages colors
  static Color messagingDarkPurpleColor = const Color(0xff842ABF);
  static Color messagingBlueColor = const Color(0xff0A80C9);
  static Color messagingDarkBlueColor = const Color(0xff323197);
  static Color messagingSkyBlueColor = const Color(0xffABCDE9);
  static Color messagingTextGreyColor = const Color(0xff656565);
  static Color messagingDarkGreyColor = const Color(0xff707070);
  static Color messagingBoxShadowColor = const Color(0x0D000000);
  static Color messagingRedColor = const Color(0xFFBF1717);
  static Color colorPrimaryYellow = const Color(0xFFF2A516);
  static Color messagingGreenColor = const Color(0xFF7ABF11);
  static Color messagingLightGreenColor = const Color(0xFF7ABF11);
  static Color attemptColorForStatus(int status) {
    if (status == 1) {
      return AppColors.messagingGreenColor;
    } else if (status == 2) {
      return AppColors.colorPrimaryYellow;
    }

    return const Color(0xFFC7C7C7);
  }
}

///100% — FF
///95% — F2
///90% — E6
///85% — D9
///80% — CC
///75% — BF
///70% — B3
///65% — A6
///60% — 99
///55% — 8C
///50% — 80
///45% — 73
///40% — 66
///35% — 59
///30% — 4D
///25% — 40
///20% — 33
///15% — 26
///10% — 1A
///5% — 0D
///0% — 00
