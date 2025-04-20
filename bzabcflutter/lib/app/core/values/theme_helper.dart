import 'package:flutter/material.dart';

class ThemeHelper {
  // Horizontal Spacing

  static const tiniestSpace = 2.0;
  static const tinySpace = 5.0;
  static const smallestSpace = 6.0;
  static const smallerSpace = 8.0;
  static const smallSpace = 10.0;
  static const regularSpace = 16.0;
  static const mediumXSpace = 20.0;
  static const mediumSpace = 25.0;
  static const largeXSpace = 30.0;
  static const largeSpace = 50.0;
  static const extralargeSpace = 61.0;

  static const Widget horizontalSpaceTiniest = SizedBox(width: tiniestSpace);
  static const Widget horizontalSpaceTiny = SizedBox(width: tinySpace);
  static const Widget horizontalSpaceSmallest = SizedBox(width: smallestSpace);
  static const Widget horizontalSpaceSmaller = SizedBox(width: smallerSpace);
  static const Widget horizontalSpaceSmall = SizedBox(width: smallSpace);
  static const Widget horizontalSpaceRegular = SizedBox(width: regularSpace);
  static const Widget horizontalSpaceMediumX = SizedBox(width: mediumXSpace);
  static const Widget horizontalSpaceMedium = SizedBox(width: mediumSpace);
  static const Widget horizontalSpaceLargeX = SizedBox(width: largeXSpace);
  static const Widget horizontalSpaceLarge = SizedBox(width: largeSpace);
  static const Widget horizontalSpaceExtraLarge =
      SizedBox(width: extralargeSpace);
  static Widget horizontalSpaceCustom(double width) => SizedBox(width: width);

  static const Widget verticalSpaceTiniest = SizedBox(height: tiniestSpace);
  static const Widget verticalSpaceTiny = SizedBox(height: tinySpace);
  static const Widget verticalSpaceSmallest = SizedBox(height: smallestSpace);
  static const Widget verticalSpaceSmaller = SizedBox(height: smallerSpace);
  static const Widget verticalSpaceSmall = SizedBox(height: smallSpace);
  static const Widget verticalSpaceRegular = SizedBox(height: regularSpace);
  static const Widget verticalSpaceMediumX = SizedBox(height: mediumXSpace);
  static const Widget verticalSpaceMedium = SizedBox(height: mediumSpace);
  static const Widget verticalSpaceLargeX = SizedBox(height: largeXSpace);
  static const Widget verticalSpaceLarge = SizedBox(height: largeSpace);
  static const Widget verticalSpaceExtraLarge =
      SizedBox(height: extralargeSpace);
  static Widget verticalSpaceCustom(double height) => SizedBox(height: height);

  static const Widget sizedBoxTiniest =
      SizedBox(width: tiniestSpace, height: tiniestSpace);
  static const Widget sizedBoxTiny =
      SizedBox(width: tinySpace, height: tinySpace);
  static const Widget sizedBoxSmallest =
      SizedBox(width: smallestSpace, height: smallestSpace);
  static const Widget sizedBoxSmaller =
      SizedBox(width: smallerSpace, height: smallerSpace);
  static const Widget sizedBoxSmall =
      SizedBox(width: smallSpace, height: smallSpace);
  static const Widget sizedBoxRegular =
      SizedBox(width: regularSpace, height: regularSpace);
  static const Widget sizedBoxMediumX =
      SizedBox(width: mediumXSpace, height: mediumXSpace);
  static const Widget sizedBoxMedium =
      SizedBox(width: mediumSpace, height: mediumSpace);
  static const Widget sizedBoxLargeX =
      SizedBox(width: largeXSpace, height: largeXSpace);
  static const Widget sizedBoxLarge =
      SizedBox(width: largeSpace, height: largeSpace);
  static Widget sizedBoxCustom(double dimension) =>
      SizedBox(width: dimension, height: dimension);

  // static const double borderRadiustiny = 3.0;
  // static const double borderRadiusSmall = 5.0;
  // static const double borderRadiusRegular = 10.0;
  // static const double borderRadiusMedium = 16.0;
  // static const double borderRadiuslarge = 21.0;

  static const double padding = 16;
  static const double paddingZero = 0;
  static const double halfPadding = 8;
  static const double smallPadding = 10;
  static const double extraSmallPadding = 6;
  static const double largePadding = 24;
  static const double extraLargePadding = 32;
  static const double buttonVerticalPadding = 12;

  static const double margin = 16;
  static const double marginZero = 0;
  static const double smallMargin = 8;
  static const double extraSmallMargin = 6;
  static const double largeMargin = 24;
  static const double extraLargeMargin = 36;
  static const double marginBelowVerticalLine = 64;
  static const double extraLargeSpacing = 96;

  static const double radius = 16;
  static const double radiusZero = 0;
  static const double smallRadius = 8;
  static const double tinyRadius = 4;
  static const double largeRadius = 24;

  static const double iconDefaultSize = 24;
  static const double emoticonDefaultSize = 22;
  static const double iconSize_20 = 20;
  static const double iconSize_22 = 22;
  static const double iconSize_18 = 18;
  static const double iconSmallSize = 16;
  static const double iconSmallerSize = 12;
  static const double iconSize_14 = 14;
  static const double iconSize_28 = 28;
  static const double iconLargeSize = 36;
  static const double iconExtraLargerSize = 96;
  static const double appBarIconSize = 32;

  static Widget emptyExpanded({int flex = 1}) => Expanded(
        flex: flex,
        child: Container(),
      );

  static EdgeInsetsGeometry getDeviceMargin(
      BuildContext context, Position position, double margin) {
    switch (position) {
      case Position.left:
        return EdgeInsets.only(
            left: getDeviceMarginValue(context, position, margin));
      case Position.right:
        return EdgeInsets.only(
            right: getDeviceMarginValue(context, position, margin));
      case Position.top:
        return EdgeInsets.only(
            top: getDeviceMarginValue(context, position, margin));
      case Position.bottom:
        return EdgeInsets.only(
            bottom: getDeviceMarginValue(context, position, margin));
    }
  }

  static double getDeviceMarginValue(
      BuildContext context, Position position, double margin) {
    switch (position) {
      case Position.left:
        return MediaQuery.of(context).padding.left > 0
            ? MediaQuery.of(context).padding.left
            : margin;
      case Position.right:
        return MediaQuery.of(context).padding.right > 0
            ? MediaQuery.of(context).padding.right
            : margin;
      case Position.top:
        return MediaQuery.of(context).padding.top > 0
            ? MediaQuery.of(context).padding.top
            : margin;
      case Position.bottom:
        return MediaQuery.of(context).padding.bottom > 0
            ? MediaQuery.of(context).padding.bottom
            : margin;
    }
  }
}

enum Position {
  bottom,
  top,
  left,
  right,
}
