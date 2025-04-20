import 'package:auto_size_text/auto_size_text.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';


class ThemeWidgetHelper {
  bool isMobile = ScreenHelpers.isMobile;
  static Widget button(
          {required String text,
          TextStyle? textStyle,
          required Function onTap,
          Color backgroundColor = AppColors.colorPrimaryGreen,
          double? width,
          double? height,
          EdgeInsets? padding}) =>
      BorderedButton(
        width: width,
        height: height ?? (ScreenHelpers.isMobile
                ? 32.hMob
                : 48.hTab),
        padding: padding ??
            EdgeInsets.symmetric(
              horizontal: ScreenHelpers.isMobile
                  ? (Get.width < 600)
                      ? 13.wMob
                      : 13.wMob
                  : 20.wTab,
              // vertical: ScreenHelpers.isMobile ? 8.hMob : 10.hTab,
            ),
        backgroundColor: backgroundColor,
        borderColor: Colors.transparent,
        borderWidth: 0,
        onTap: () {
          onTap();
        },
        borderRadius: ScreenHelpers.isMobile ? 7.hMob : 10.hTab,
        child: AutoSizeText(
          text,
          style: textStyle ??
              TextStyle(
                fontSize: ScreenHelpers.isMobile ? 20 : 24,
                fontFamily: ThemeStyle.arialFontFamily,
                color: AppColors.white,
                fontWeight: FontWeight.w400,
              ),
        ),
      );

  static Widget greenButton(
          {required String text,
          TextStyle? textStyle,
          required Function onTap,
          double? width,
          double? height,
          EdgeInsets? padding,
          String? fontFamily,
          FontWeight? fontWeight,
          double? fontSize}) =>
      button(
        text: text,
        padding: padding,
        textStyle: textStyle ??
            TextStyle(
              fontSize: fontSize ?? (ScreenHelpers.isMobile
                      ? 1.6.w
                      : 3.w),
              fontFamily:
                  fontFamily ?? ThemeStyle.arialFontFamily,
              color: AppColors.white,
              fontWeight: fontWeight ?? FontWeight.w400,
            ),
        width: width,
        height: height,
        onTap: () {
          onTap();
        },
      );

  static Widget horizontalLine(
      {double? padding, Color? color, double lineWidth = 1}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: color ?? AppColors.colorPrimaryGreen.withOpacity(0.2),
            width: lineWidth,
          ),
        ),
      ),
      margin: EdgeInsets.symmetric(
          horizontal: padding ?? (ScreenHelpers.isMobile
                  ? 2.4.w
                  : 4.2.w)),
    );
  }

  static Widget verticalLine(
      {double? padding, Color? color, double lineWidth = 1}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: color ?? AppColors.colorPrimaryGreen.withOpacity(0.2),
            width: lineWidth,
          ),
        ),
      ),
      margin: EdgeInsets.symmetric(
          vertical: padding ?? (ScreenHelpers.isMobile
                  ? 2.4.h
                  : 4.2.h)),
    );
  }

  static Widget yellowButton(
          {required String text,
          TextStyle? textStyle,
          required Function onTap,
          double? width,
          double? height}) =>
      button(
        text: text,
        textStyle: textStyle ??
            TextStyle(
              fontSize: ScreenHelpers.isMobile ? 20 : 24,
              fontFamily: ThemeStyle.arialFontFamily,
              color: AppColors.textColorGreyDark,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
        //  width: width,
        // height: height,
        backgroundColor: AppColors.colorAccent,
        onTap: () {
          onTap();
        },
      );

  static Widget yellowTransparentButton(
          {required String text,
          TextStyle? textStyle,
          required Function onTap,
          double? width,
          double? height}) =>
      button(
        text: text,
        textStyle: textStyle ??
            TextStyle(
              fontSize: ScreenHelpers.isMobile ? 20 : 24,
              fontFamily: ThemeStyle.arialFontFamily,
              color: AppColors.colorAccent,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
        //  width: width,
        // height: height,
        backgroundColor: Colors.transparent,
        onTap: () {
          onTap();
        },
      );
}
