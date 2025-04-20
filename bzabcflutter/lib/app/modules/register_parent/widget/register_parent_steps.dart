import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterParentSteps extends AppWidgetState {
<<<<<<< HEAD
  const RegisterParentSteps({Key? key}) : super(key: key);
=======
  const RegisterParentSteps({super.key});
>>>>>>> review

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      margin: isMobile
          ? const EdgeInsets.only(top: 15)
          : EdgeInsets.only(
              top: 1.8.w,
              left: 2.7.w,
              right: 2.7.w,
            ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              SizedBox(
                height:ScreenHelpers.isMobile ? 7.4.h : 5.5.h,
                child: Image.asset(
                  Images.stepOne,
                ),
              ),
              SizedBox(
                height:ScreenHelpers.isMobile ? 4 : 0.3.w,
              ),
              ThemeText.subheading(
                AppStrings.registerParent.tr,
                color: const Color(0xFF1CBA62),
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          Column(
            children: [
              SizedBox(
                height:ScreenHelpers.isMobile ? 7.4.h : 5.5.h,
                child: Image.asset(
                  Images.stepTwoGrey,
                ),
              ),
              SizedBox(
                height:ScreenHelpers.isMobile ? 4 : 0.3.w,
              ),
              ThemeText.subheading(
                AppStrings.registerChild.tr,
                color: const Color(0xFFA4A3A1),
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          Column(
            children: [
              SizedBox(
                height:ScreenHelpers.isMobile ? 7.4.h : 5.5.h,
                child: Image.asset(
                  Images.stepThreeGrey,
                ),
              ),
              SizedBox(
                height:ScreenHelpers.isMobile ? 4 : 0.3.w,
              ),
              ThemeText.subheading(
                AppStrings.chooseCourse.tr,
                color: const Color(0xFFA4A3A1),
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          Column(
            children: [
              SizedBox(
                height:ScreenHelpers.isMobile ? 7.4.h : 5.5.h,
                child: Image.asset(
                  Images.stepGoGrey,
                ),
              ),
              SizedBox(
                height:ScreenHelpers.isMobile ? 4 : 0.3.w,
              ),
              ThemeText.subheading(
                AppStrings.startLearning.tr,
                color: const Color(0xFFA4A3A1),
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // @override
  // Widget buildTabletPortraitLayout(
  //     BuildContext context, DeviceUtils deviceUtils) {
  //   return Container(
  //     margin: EdgeInsets.only(
  //       top: 1.8.w,
  //       left: 2.7.w,
  //       right: 2.7.w,
  //     ),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Column(
  //           children: [
  //             Container(
  //               height: 5.5.h,
  //               child: Image.asset(
  //                 Images.stepOne,
  //               ),
  //             ),
  //             SizedBox(
  //               height: 0.3.w,
  //             ),
  //             ThemeText.subheading(
  //               AppStrings.registerParent.tr,
  //               color: Color(0xFF1CBA62),
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ],
  //         ),
  //         Column(
  //           children: [
  //             Container(
  //               height: 5.5.h,
  //               child: Image.asset(
  //                 Images.stepTwoGrey,
  //               ),
  //             ),
  //             SizedBox(
  //               height: 0.3.w,
  //             ),
  //             ThemeText.subheading(
  //               'register_child'.tr,
  //               color: Color(0xFFA4A3A1),
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ],
  //         ),
  //         Column(
  //           children: [
  //             Container(
  //               height: 5.5.h,
  //               child: Image.asset(
  //                 Images.stepThreeGrey,
  //               ),
  //             ),
  //             SizedBox(
  //               height: 0.3.w,
  //             ),
  //             ThemeText.subheading(
  //               'choose_course'.tr,
  //               color: Color(0xFFA4A3A1),
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ],
  //         ),
  //         Column(
  //           children: [
  //             Container(
  //               height: 5.5.h,
  //               child: Image.asset(
  //                 Images.stepGoGrey,
  //               ),
  //             ),
  //             SizedBox(
  //               height: 0.3.w,
  //             ),
  //             ThemeText.subheading(
  //               'start_learning'.tr,
  //               color: Color(0xFFA4A3A1),
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
