import 'package:flutter/material.dart';

class ColoredContainer extends StatelessWidget {
  const ColoredContainer({
    super.key,
    this.padding,
    this.height,
    this.width,
    this.color = const Color(0xFFDD954D),
    this.borderRadius = 0,
    this.borderWidth = 0,
    this.borderColor = Colors.transparent,
    required this.child,
  });
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? width;
  final Color color;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.all(
            Radius.circular(borderRadius),
          ),
          border: Border.all(width: borderWidth, color: borderColor)),
      child: child,
    );
  }
}
