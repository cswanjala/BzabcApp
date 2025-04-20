import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterPictureLayout extends AppWidgetState {
  const RegisterPictureLayout({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return SizedBox(
      height:ScreenHelpers.isMobile ? 107 : 16.1.w,
      child: Stack(
        children: [
          Container(
            height:ScreenHelpers.isMobile ? 100 : 15.4.w,
            width:ScreenHelpers.isMobile ? 100 : 15.4.w,
            decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.all(Radius.circular(isMobile ? 60 : 15.4.w)),
                border: Border.all(
                  color: const Color(0xFF1CBA62),
                  width:ScreenHelpers.isMobile ? 3 : 0.5.w,
                ),
                color: Colors.white),
            padding: EdgeInsets.all(isMobile ? 3.45.w : 3.6.w),
            child: Image.asset(
              Images.plusIcon,
              color: const Color(0xFF7B7B7B),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              height:ScreenHelpers.isMobile ? 20 : 2.8.w,
              margin: EdgeInsets.only(
                left:ScreenHelpers.isMobile ? 10 : 1.8.w,
                right:ScreenHelpers.isMobile ? 10 : 1.8.w,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF1CBA62),
                borderRadius: BorderRadius.all(
                  Radius.circular(isMobile ? 10 : 0.7.w),
                ),
              ),
              child: Center(
                child: ThemeText.captionItalic(
                  AppStrings.pictureTime.tr,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // @override
  // Widget buildTabletPortraitLayout(
  //     BuildContext context, DeviceUtils deviceUtils) {
  //   return SizedBox(
  //     height: 16.1.w,
  //     child: Stack(
  //       children: [
  //         Container(
  //           height: 15.4.w,
  //           width: 15.4.w,
  //           decoration: BoxDecoration(
  //               borderRadius: BorderRadius.all(Radius.circular(15.4.w)),
  //               border: Border.all(
  //                 color: Color(0xFF1CBA62),
  //                 width: 0.5.w,
  //               )),
  //           padding: EdgeInsets.all(3.6.w),
  //           child: Image.asset(
  //             Images.plusIcon,
  //             color: Color(0xFF7B7B7B),
  //           ),
  //         ),
  //         Positioned(
  //           bottom: 0,
  //           right: 0,
  //           left: 0,
  //           child: Container(
  //             height: 2.8.w,
  //             margin: EdgeInsets.only(
  //               left: 1.8.w,
  //               right: 1.8.w,
  //             ),
  //             decoration: BoxDecoration(
  //                 color: Color(0xFF1CBA62),
  //                 borderRadius: BorderRadius.all(Radius.circular(0.7.w))),
  //             child: Center(
  //               child: ThemeText.captionItalic(
  //                 'picture_time'.tr,
  //                 color: Colors.white,
  //                 fontWeight: FontWeight.w600,
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
