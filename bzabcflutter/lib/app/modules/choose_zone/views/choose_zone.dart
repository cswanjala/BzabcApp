import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/modules/choose_zone/controllers/choose_zone_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ChooseZone extends BaseView<ChooseZoneController> {
  ChooseZone({super.key});

  @override
  Widget body(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 8.26.h),
          Expanded(
            child: Obx(() {
              switch (controller.chooseZoneUIState.value) {
                case ChooseZoneUIStates.chooseLoading:
                  return chooseZoneLoading();
                case ChooseZoneUIStates.chooseReady:
                  return _buildChooseReadyUI();
                case ChooseZoneUIStates.chooseError:
                  return const Text('Error');
                default:
                  return Container();
              }
            }),
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
    double calcWidth = 13.39.w;
    return SizedBox(
      height: double.infinity,
      child: Center(
=======
  Widget _buildChooseReadyUI() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Text(
            AppStrings.whoIsLearning.tr,
            style: fontSizer.arialBold16?.copyWith(
              color: Colors.white,
              fontSize: 2.827.w,
            ),
          ),
          SizedBox(height: 9.99.h),
          Center(
            child: Wrap(
              runSpacing: 5.99.w,
              spacing: 5.99.w,
              alignment: WrapAlignment.center,
              children: List.generate(
                controller.allStudents.length,
                    (index) => _buildStudentAvatar(controller.allStudents[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentAvatar(StudentResponse student) {
    final calcWidth = 13.39.w;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        controller.studentLogin(username: student.username);
      },
      child: SizedBox(
        height: calcWidth,
        width: calcWidth,
>>>>>>> review
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
<<<<<<< HEAD
                child: SizedBox(
              height: double.infinity,
              width: 120.w,
              child: Obx(() {
                // determine UI States
                switch (controller.chooseZoneUIState.value) {
                  case ChooseZoneUIStates.chooseLoading:
                    return chooseZoneLoading(spacing, crossAxisWidth);
                  case ChooseZoneUIStates.chooseReady:
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          Text(
                            AppStrings.whoIsLearning.tr,
                            style: FontSizer.arialBold16?.copyWith(
                              color: Colors.white,
                              fontSize: 2.827.w,
                            ),
                          ),
                          SizedBox(
                            height: 9.99.h,
                          ),
                          Center(
                            child: Wrap(
                              runSpacing: spacing,
                              spacing: spacing,
                              alignment: WrapAlignment.center,
                              children: List.generate(
                                controller.allStudents.length,
                                (index) {
                                  StudentResponse student =
                                      controller.allStudents[index];

                                  return GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTap: () {
                                      controller.studentLogin(
                                        username: student.username,
                                      );
                                    },
                                    child: SizedBox(
                                      height: calcWidth,
                                      width: calcWidth,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Expanded(
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.only(
                                                topLeft:
                                                    Radius.circular(1.12.w),
                                                topRight:
                                                    Radius.circular(1.12.w),
                                                bottomLeft: Radius.zero,
                                                bottomRight: Radius.zero,
                                              ),
                                              child: CachedNetworkImage(
                                                // height: crossAxisWidth,
                                                width: calcWidth,
                                                cacheManager: cacheConfig(
                                                    'studentAvatar${student.id}',
                                                    30),
                                                fit: BoxFit.cover,
                                                imageUrl:
                                                    student.avatarSmall!,
                                                placeholder: (context, url) =>
                                                    Shimmer(
                                                  duration: const Duration(
                                                      seconds:
                                                          2), //Default value
                                                  interval: const Duration(
                                                      seconds:
                                                          1), //Default value: Duration(seconds: 0)
                                                  color: Colors
                                                      .white, //Default value
                                                  colorOpacity:
                                                      0, //Default value
                                                  enabled:
                                                      true, //Default value
                                                  direction: const ShimmerDirection
                                                      .fromLTRB(), //Default Value
                                                  child: Container(
                                                    color: AppColors
                                                        .colorPurpleAlt,
                                                  ),
                                                ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Icon(Icons.error),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            child: Center(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 0.335.w),
                                                child: Text(
                                                  student.firstName,
                                                  style: FontSizer.arialBold18
                                                      ?.copyWith(
                                                    fontSize: 1.78.w,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            decoration: BoxDecoration(
                                              color: student.isParentStudent
                                                  ? AppColors
                                                      .imageBorderColorPurpleIcon
                                                  : AppColors
                                                      .imageBorderColorYellow,
                                              borderRadius: BorderRadius.only(
                                                bottomLeft:
                                                    Radius.circular(1.12.w),
                                                bottomRight:
                                                    Radius.circular(1.12.w),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  case ChooseZoneUIStates.chooseError:
                    return const Text('Error');
                }
              }),
            ))
=======
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(1.12.w),
                  topRight: Radius.circular(1.12.w),
                  bottomLeft: Radius.zero,
                  bottomRight: Radius.zero,
                ),
                child: CachedNetworkImage(
                  width: calcWidth,
                  cacheManager: CacheConfig('studentAvatar${student.id}', 30),
                  fit: BoxFit.cover,
                  imageUrl: student.avatarSmall!,
                  placeholder: (context, url) => Shimmer(
                    duration: const Duration(seconds: 2),
                    interval: const Duration(seconds: 1),
                    color: Colors.white,
                    colorOpacity: 0,
                    enabled: true,
                    direction: const ShimmerDirection.fromLTRB(),
                    child: Container(color: AppColors.colorPurpleAlt),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: student.isParentStudent
                    ? AppColors.imageBorderColorPurpleIcon
                    : AppColors.imageBorderColorYellow,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(1.12.w),
                  bottomRight: Radius.circular(1.12.w),
                ),
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 0.335.w),
                  child: Text(
                    student.firstName,
                    style: fontSizer.arialBold18?.copyWith(
                      fontSize: 1.78.w,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
>>>>>>> review
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget chooseZoneLoading(spacing, crossAxisWidth) {
    return Center(
      child: SingleChildScrollView(
        child: Wrap(
          runSpacing: spacing,
          spacing: spacing,
          alignment: WrapAlignment.center,
          children: List.generate(8, (index) {
            return Padding(
              padding: EdgeInsets.all(
                ScreenHelpers.isMobile ? 2.0 : 5.0,
              ),
              child: SizedBox(
                height: crossAxisWidth,
                width: crossAxisWidth,
                child: Shimmer(
                  duration: const Duration(
                    seconds: 2,
                  ), //Default value
                  interval: const Duration(
                    seconds: 1,
                  ), //Default value: Duration(seconds: 0)
                  color: Colors.white, //Default value
                  colorOpacity: 0, //Default value
                  enabled: true, //Default value
                  direction: const ShimmerDirection.fromLTRB(),
                  child: Column(
                    children: [
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1 / 1,
                          child: ClipOval(
                            child: Shimmer(
                              duration: const Duration(
                                seconds: 2,
                              ), //Default value
                              interval: const Duration(
                                seconds: 1,
                              ), //Default value: Duration(seconds: 0)
                              color: Colors.white, //Default value
                              colorOpacity: 0, //Default value
                              enabled: true, //Default value
                              direction: const ShimmerDirection.fromLTRB(),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: AppColors.colorPurpleAlt,
                                ),
                                width: double.maxFinite,
                                height: double.maxFinite,
=======
  Widget chooseZoneLoading() {
    final crossAxisWidth =
        ((100.w - 8.2.w) - 5.99.w * (controller.allStudents.length - 1)) / 5;
    return SingleChildScrollView(
      child: Wrap(
        runSpacing: 5.99.w,
        spacing: 5.99.w,
        alignment: WrapAlignment.center,
        children: List.generate(
          8,
              (index) => Padding(
            padding: EdgeInsets.all(ScreenHelpers.isMobile ? 2.0 : 5.0),
            child: SizedBox(
              height: crossAxisWidth,
              width: crossAxisWidth,
              child: Shimmer(
                duration: const Duration(seconds: 2),
                interval: const Duration(seconds: 1),
                color: Colors.white,
                colorOpacity: 0,
                enabled: true,
                direction: const ShimmerDirection.fromLTRB(),
                child: Column(
                  children: [
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: ClipOval(
                          child: Shimmer(
                            duration: const Duration(seconds: 2),
                            interval: const Duration(seconds: 1),
                            color: Colors.white,
                            colorOpacity: 0,
                            enabled: true,
                            direction: const ShimmerDirection.fromLTRB(),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: AppColors.colorPurpleAlt,
>>>>>>> review
                              ),
                            ),
                          ),
                        ),
                      ),
<<<<<<< HEAD
                      ThemeHelper.verticalSpaceSmall,
                      Container(
                        decoration: const BoxDecoration(
                          color: AppColors.colorPurpleAlt,
                        ),
                        width: double.maxFinite,
                        height: 15,
=======
                    ),
                    ThemeHelper.verticalSpaceSmall,
                    Container(
                      decoration: const BoxDecoration(
                        color: AppColors.colorPurpleAlt,
>>>>>>> review
                      ),
                      height: 15,
                    ),
                    ThemeHelper.verticalSpaceSmall,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget? appBarText() {
    return Image.asset(
      Images.bzabcLogo,
      height: ScreenHelpers.isMobile ? 56.0 : 70,
      alignment: Alignment.center,
      fit: BoxFit.cover,
    );
  }

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
>>>>>>> review
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}

class AlignedGrid extends StatelessWidget {
  final double runSpacing = 4;
  final double spacing = 4;
  final int listSize = 15;
  final columns = 2;

  const AlignedGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final w = (MediaQuery.of(context).size.width - runSpacing * (columns - 1)) /
        columns;
    return SingleChildScrollView(
      child: Wrap(
        runSpacing: runSpacing,
        spacing: spacing,
        alignment: WrapAlignment.center,
        children: List.generate(
          listSize,
          (index) => Container(
            width: w,
            height: w,
            color: Colors.green[200],
          ),
        ),
      ),
    );
  }
}