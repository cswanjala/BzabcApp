import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/core/widget/lessons_tab.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class LessonsTabHeader extends AppWidgetState {
  const LessonsTabHeader({super.key, this.userResponse});
  final UserResponse? userResponse;
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      height: double.infinity,
      width: 13.w,
      color: AppColors.appBarColor,
      padding: const EdgeInsets.only(left: 13.0, right: 13.0, bottom: 10, top: 10),
      alignment: Alignment.center,
      child: Column(
        children: [
          Expanded(
              child: LessonsTab(
            true,
            'course-menu-icon.svg',
            true,
            () {
              Navigator.popUntil(
                  context, ModalRoute.withName(Routes.chooseCourse));
            },
          )),
          Expanded(
              child: LessonsTab(
            false,
            'autoguide.png',
            false,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            true,
            'play-icon.svg',
            false,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            true,
            'QRCode-icon.svg',
            false,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            true,
            'stop-icon.svg',
            false,
            () {
              Get.back();
            },
          )),
        ],
      ),
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      height: 100,
      width: double.infinity,
      color: AppColors.appBarColor,
      padding: const EdgeInsets.only(left: 30.0, right: 30.0, bottom: 13),
      alignment: Alignment.center,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            child: userResponse != null
                ? CachedNetworkImage(
                    imageUrl: userResponse!.avatarSmall,
                  )
                : Container(),
          ),
          const SizedBox(width: 11),
          CustomTextStyles(
            text: userResponse?.name ?? "",
            textColor: Colors.white,
            fontSize:ScreenHelpers.isMobile ? 20 : 24,
          ),
          const SizedBox(width: 11),
          Expanded(
              child: LessonsTab(
            true,
            'course-menu-icon.svg',
            true,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            false,
            'autoguide.png',
            false,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            true,
            'play-icon.svg',
            false,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            true,
            'QRCode-icon.svg',
            false,
            () {},
          )),
          Expanded(
              child: LessonsTab(
            true,
            'stop-icon.svg',
            false,
            () {
              Get.back();
            },
          )),
        ],
      ),
    );
  }
}
