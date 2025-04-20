/// config.dart
///
///  App configuration and settings.
///
library;

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_values.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';

class Config {}

class StaticAssets {
  // static const String bg_sunburst = "assets/static/bzabc_app_bg.jpg";
  static const String iconAUtoGuide = "assets/static/autoguide.png";
  static const String iconPlay = "assets/static/play_icon.png";
  static const String iconStop = "assets/static/stop.png";
  static const String iconCourse = "assets/static/course_menu_icon.png";

  static const String iconQr = "";
  static const String iconStats = "";

  static const List<String> soundsPositive = [
    "assets/sounds/right1.mp3",
    "assets/sounds/right2.mp3",
    "assets/sounds/right3.mp3",
    "assets/sounds/right4.mp3",
    "assets/sounds/right5.mp3",
    "assets/sounds/right6.mp3",
    "assets/sounds/right7.mp3",
    "assets/sounds/right8.mp3",
  ];
  static const List<String> soundsNegative = [
    "assets/sounds/TryAgain1.mp3",
    "assets/sounds/TryAgain2.mp3",
    "assets/sounds/TryAgain3.mp3",
    "assets/sounds/TryAgain4.mp3",
    "assets/sounds/TryAgain5.mp3",
    "assets/sounds/TryAgain6.mp3",
    "assets/sounds/TryAgain7.mp3",
    "assets/sounds/TryAgain8.mp3",
  ];

  static const List<String> soundsInitial = ["assets/sounds/BZabc_Theme.mp3"];
  static const cameraShutterClick = "assets/sounds/camera_shutter_clic.mp3";
}

class Themes {
  /// Set up the application's theme
  ///
  static ThemeData getTheme() {
    return ThemeData(
      // primary swatch controls the default colour of buttons
      primaryColor: AppColors.colorPrimaryGreen,
      primaryColorLight: AppColors.colorPrimaryLight,
      primaryColorDark: AppColors.colorPrimaryDark,
      disabledColor: AppColors.greySmallColor,

      // card theme
      cardTheme: const CardTheme(
        color: AppColors.white,
        shadowColor: AppColors.lightGreyColor,
        elevation: AppValues.smallElevation,
      ),
      splashColor: AppColors.colorPrimaryLight,

      // button theme
      buttonTheme: ButtonThemeData(
          shape: const StadiumBorder(),
          disabledColor: AppColors.lightGreyColor,
          buttonColor: AppColors.colorPrimaryGreen,
          splashColor: AppColors.colorPrimaryLight),

      // Font sizes and styles
      textTheme: _textTheme(),

      // Settings for ElevatedButton
      elevatedButtonTheme: _elevatedButtonThemeData(),

      // Dividers
      dividerTheme: _dividerThemeData(),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        actionsIconTheme:
            IconThemeData(color: ThemeColor.blue00Color, size: 32),
        iconTheme: IconThemeData(color: ThemeColor.blue00Color, size: 32),
      ),
      colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.purple)
          .copyWith(secondary: AppColors.darkBlue),

      // input decoration theme (text form field)
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.all(ThemeHelper.smallSpace),
        //hint style
        hintStyle: ThemeStyle.bodyStyle,
   

        // labelStyle
        labelStyle: ThemeStyle.subheadingStyle,

        // error
        errorStyle: ThemeStyle.bodyStyle.copyWith(color: AppColors.errorColor),

        // enabled border
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              color: AppColors.textColorGreyDark, width: ThemeHelper.tinySpace),
          borderRadius: BorderRadius.circular(ThemeHelper.smallRadius),
        ),

        // focused border
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              color: AppColors.colorPrimaryGreen, width: ThemeHelper.tinySpace),
          borderRadius: BorderRadius.circular(ThemeHelper.smallRadius),
        ),

        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              color: AppColors.errorColor, width: ThemeHelper.tinySpace),
          borderRadius: BorderRadius.circular(ThemeHelper.smallRadius),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              color: AppColors.colorPrimaryGreen, width: ThemeHelper.tinySpace),
          borderRadius: BorderRadius.circular(ThemeHelper.smallRadius),
        ),
      ),

      // page transitions
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      }),
    );
  }

  /// _dividerThemeData
  ///
  static DividerThemeData _dividerThemeData() {
    return const DividerThemeData(
      space: 20,
      thickness: 10,
      color: Colors.deepPurple,
      indent: 20,
      endIndent: 20,
    );
  } // End _dividerThemeData

  /// _elevatedButtonThemeData
  ///
  static ElevatedButtonThemeData _elevatedButtonThemeData() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ThemeHelper.smallRadius)),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
    );
  } // end _elevatedButtonThemeData

  /// _textTheme()
  ///
  static TextTheme _textTheme() {
    return const TextTheme(
      bodyLarge: TextStyle(fontSize: 20.0),
      bodyMedium: TextStyle(fontSize: 16.0),
      labelLarge: TextStyle(fontSize: 20.0),
      bodySmall: TextStyle(fontSize: 16.0),
      labelSmall: TextStyle(fontSize: 8.0),
      titleMedium: TextStyle(fontSize: 16.0),
      titleSmall: TextStyle(fontSize: 16.0),
      displayLarge: TextStyle(fontSize: 20.0),
      displayMedium: TextStyle(fontSize: 24.0),
      displaySmall: TextStyle(fontSize: 28.0),
      headlineMedium: TextStyle(fontSize: 36.0),
      headlineSmall: TextStyle(fontSize: 42.0),
      titleLarge: TextStyle(fontSize: 52.0),
    );
  } // End _textTheme()

} // End class Themes
