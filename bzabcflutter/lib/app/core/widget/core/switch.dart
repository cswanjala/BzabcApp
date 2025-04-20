import 'dart:io' show Platform;

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class CustomSwitch extends StatelessWidget {
  const CustomSwitch(
      {super.key,
      required this.switchValue,
      required this.onChanged,
      this.activeColor = AppColors.colorPrimaryOpacity40,
      this.thumbColor = AppColors.colorPrimaryGreen,
      this.height});
  final bool switchValue;
  final Function(bool value) onChanged;
  final Color activeColor;
  final Color thumbColor;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? (Platform.isAndroid ? 4.5.h : 5.h),
      child: FittedBox(
        fit: BoxFit.contain,
        child: Platform.isIOS
            ? CupertinoSwitch(
                activeColor: activeColor,
                thumbColor: thumbColor,
                value: switchValue,
                onChanged: onChanged,
              )
            : Switch(
                activeColor: activeColor,
                thumbColor: MaterialStateProperty.all(thumbColor),
                value: switchValue,
                onChanged: onChanged,
              ),
      ),
    );
  }
}
