import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterParentQuickStartHeading extends StatelessWidget {
  const RegisterParentQuickStartHeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: 4.0.w,
          child: Image.asset(Images.quickStart),
        ),
        ThemeText.headingFour(
          AppStrings.parentsKids.tr,
          color: const Color(0xFF0087D0),
          fontWeight: FontWeight.w800,
        ),
      ],
    );
  }
}
