import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';

class CircularGradientButton extends StatelessWidget {
  const CircularGradientButton(
      {super.key,
      this.gradient = const LinearGradient(
        colors: [AppColors.colorPrimarySwatch, AppColors.colorPrimarySwatch],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      this.dimension = 36,
      required this.icon,
      required this.onPressed,
      this.backgroundColor});

  final Gradient gradient;
  final double dimension;
  final Widget icon;
  final Function onPressed;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        splashFactory: InkRipple.splashFactory,
        backgroundColor: backgroundColor,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(0),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Ink(
          height: dimension,
          width: dimension,
          decoration: BoxDecoration(
            gradient: backgroundColor == null ? gradient : null,
            borderRadius: BorderRadius.circular(dimension),
          ),
          child: icon),
      onPressed: () {
        onPressed();
      },
    );
  }
}
