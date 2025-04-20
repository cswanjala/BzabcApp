import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class TopViewContainer extends AppWidgetState {
  const TopViewContainer({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width / 4.5,
      color: const Color(0xFF051458),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(
              left: 18.0,
              right: 18.0,
            ),
            child: Image.asset(
              'assets/images/logo.jpg',
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 2,
            ),
            margin: EdgeInsets.only(
              top: 15.h,
              left: 1.w,
              right: 1.w,
            ),
            decoration: const BoxDecoration(
                color: Color(0xFFDD954D),
                borderRadius: BorderRadius.all(Radius.circular(3))),
            child: Text(
              AppStrings.moreInfo.tr,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 1.9.w,
                  fontWeight: FontWeight.w600),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 8.0, right: 0.0, top: 12.h),
            child: Image.asset(
              'assets/images/ipad_icon.png',
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      height: 13.h,
      width: MediaQuery.of(context).size.width,
      color: const Color(0xFF051458),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(
              left: 4.w,
              right: 4.w,
            ),
            child: Image.asset(
              'assets/images/logo.jpg',
              height: 5.8.w,
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              top: 1.1.h,
              bottom: 1.1.h,
            ),
            child: Image.asset(
              'assets/images/mob_icon.png',
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 3.w,
              vertical: 1.h,
            ),
            margin: EdgeInsets.only(
              left: 4.w,
              right: 4.w,
            ),
            decoration: const BoxDecoration(
                color: Color(0xFFDD954D),
                borderRadius: BorderRadius.all(Radius.circular(5))),
            child: Text(
              AppStrings.moreInfo.tr,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
