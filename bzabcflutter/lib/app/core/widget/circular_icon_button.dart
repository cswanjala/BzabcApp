import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:flutter/material.dart';

class CircularIconButton extends StatelessWidget {
  const CircularIconButton(
      {super.key,
      this.buttonDimension = 109,
      this.icon = Icons.add,
      this.iconSize = 30,
      this.iconColor = ThemeColor.whiteColor,
      this.buttonColor = ThemeColor.purple4BColor,
      required this.onTap});

  final double buttonDimension;
  final IconData icon;
  final double iconSize;
  final Color iconColor;
  final Color buttonColor;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        height: buttonDimension,
        width: buttonDimension,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(buttonDimension),
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: iconSize,
          color: iconColor,
        ),
      ),
    );
  }
}
