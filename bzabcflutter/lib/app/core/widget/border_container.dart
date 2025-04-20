import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class BorderContainer extends AppWidgetState {
  const BorderContainer(
      {super.key,
      required this.child,
      this.horizontalPadding,
      this.borderWidth,
      this.borderColor = const Color(0xFF1CBA62),
      this.borderRadius = 20,
      this.boxBorderRadius,
      this.boxShadow = const BoxShadow(
        color: Color(0xFF051458),
        spreadRadius: 3,
        blurRadius: 7,
        offset: Offset(0, 0), // changes position of shadow
      ),
      this.backgroundColor = Colors.white,
      this.margin,
      this.padding});
  final Widget child;
  final double? horizontalPadding;
  final double? borderWidth;
  final Color borderColor;
  final double borderRadius;
  final BorderRadiusGeometry? boxBorderRadius;
  final BoxShadow boxShadow;
  final Color backgroundColor;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      margin: margin ??
          EdgeInsets.only(
            left: horizontalPadding ?? 0,
            right: MediaQuery.of(context).padding.right > 0
                ? MediaQuery.of(context).padding.right
                : horizontalPadding ?? 0.0,
          ),
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: boxBorderRadius ?? BorderRadius.circular(borderRadius),
        border: Border.all(
            width: borderWidth != null
                ? borderWidth!
                : isMobile
                    ? 4
                    : 6,
            color: borderColor),
        boxShadow: [boxShadow],
      ),
      child: child,
    );
  }
}
