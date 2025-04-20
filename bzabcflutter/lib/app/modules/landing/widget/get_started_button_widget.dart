import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class GetStartedButtonWidget extends AppWidgetState {
  const GetStartedButtonWidget({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ThemeHelper.emptyExpanded(),
        Image.asset(
          Images.quickStart,
          height:ScreenHelpers.isMobile ? 3.35.w : 4.w,
        ),
        ThemeHelper.verticalSpaceRegular,
        ThemeText.headingFour(
          AppStrings.parentsKids.tr,
          color: const Color(0xFF0087D0),
          fontWeight: FontWeight.w600,
        ),
        ThemeHelper.emptyExpanded(),
        BorderedButton(
<<<<<<< HEAD
          child: ThemeText.body(
            AppStrings.getStarted.tr,
            color: const Color(0xFF1CBA62),
            fontWeight: FontWeight.w900,
            align: TextAlign.center,
          ),
=======
>>>>>>> review
          onTap: () {
            Get.toNamed(Routes.registerParent);
          },
          height:ScreenHelpers.isMobile ? 5.9.w : 7.0.w,
          width:ScreenHelpers.isMobile ? 20.0.w : 24.5.w,
          margin: EdgeInsets.only(
            top: 1.7.w,
          ),
          child: ThemeText.body(
            AppStrings.getStarted.tr,
            color: const Color(0xFF1CBA62),
            fontWeight: FontWeight.w900,
            align: TextAlign.center,
          ),
        ),
        ThemeHelper.emptyExpanded(),
      ],
    );
  }
}
