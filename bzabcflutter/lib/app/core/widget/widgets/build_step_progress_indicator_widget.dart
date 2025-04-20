// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class BuildStepProgessIndicatorWidget extends AppWidgetState {
  BuildStepProgessIndicatorWidget(
      {super.key,
      this.value1,
      this.value2,
      this.value3,
      this.color1 = AppColors.greenProgressBarColor,
      this.color2 = AppColors.yellowProgressBarColor});
  dynamic value1;
  dynamic value2;
  dynamic value3;
  Color color1;
  Color color2;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      width: double.infinity,
      height: 6,
      decoration: const BoxDecoration(
        color: AppColors.greyProgressBarColor,
        borderRadius: BorderRadius.all(
          Radius.circular(22),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(22)),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              flex: (value1 as num).toInt(),
              child: Container(
                color: color1,
              ),
            ),
            Expanded(
              flex: (value2 as num).toInt(),
              child: Container(
                color: color2,
              ),
            ),
            Expanded(
              flex: (value3 as num).toInt(),
              child: const SizedBox(),
            )
          ],
        ),
      ),
    );
  }
}
