import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class BorderedButton extends AppWidgetState {
  const BorderedButton(
      {super.key,
      required this.onTap,
      this.width,
      this.height,
      this.borderWidth,
      this.borderColor = const Color(0xFF40bf47),
      this.margin,
      this.borderRadius,
      this.padding,
      this.backgroundColor,
      required this.child});

  final Function onTap;
  final double? width;
  final double? height;
  final double? borderWidth;
  final double? borderRadius;
  final Color borderColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    var radius = Radius.circular(borderRadius != null
        ? borderRadius!
        : isMobile
            ? 8
            : 12);
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
          height: height,
          width: width,
          margin: margin,
          padding: padding,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: backgroundColor ?? Colors.white,
              borderRadius: BorderRadius.all(radius)
              // BorderRadius.circular(borderRadius != null
              //     ? borderRadius!
              //     : isMobile
              //         ? 12.0
              //         : 14.0),
              ),
          child: child),
    );
  }
}
