// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';

class CircleNeumorphicButton extends StatelessWidget {
  Widget icon;
  Color backgroundColor;
  EdgeInsetsGeometry? padding;

  double? dimension;

  CircleNeumorphicButton({
    super.key,
    required this.icon,
    this.backgroundColor = AppColors.colorPrimaryGreen,
    this.padding,
    this.dimension,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: dimension,
      width: dimension,
      padding: padding ?? const EdgeInsets.all(14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor,
        boxShadow: [
          BoxShadow(
              color: const Color(0xFF434798).withOpacity(.2),
              offset: const Offset(4.0, 4.0),
              blurRadius: 15.0,
              spreadRadius: 1.0),
          BoxShadow(
              color: AppColors.lightGreyColor.withOpacity(.2),
              offset: const Offset(-4.0, -4.0),
              blurRadius: 15.0,
              spreadRadius: 1.0),
        ],
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFd5d6e8),
            Color(0xFFabadd1),
            Color(0xFF6d70af),
            Color(0xFF585ca3),
          ],
          stops: [0.1, 0.3, 0.8, 1],
        ),
      ),
      child: icon,
    );
  }
}
