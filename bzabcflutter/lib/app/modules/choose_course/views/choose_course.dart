import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/flipping_transform_switch.dart';
import 'package:bzabcflutter/app/modules/choose_course/controllers/choose_course_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/course_cover_and_progress_view.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class ChooseCourse extends BaseView<ChooseCourseController> {
  ChooseCourse({super.key});

  EdgeInsets get _safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget body(BuildContext context) {
    return KidsDashboardContainer(
      user: controller.user,
      onAction: controller.handleAction,
      headerContainerWithMaxSize: _buildHeaderContainer,
      bodyContainerWithMaxSize: (size) => _buildBodyContainer(context, size),
    );
  }

  Widget _buildHeaderContainer(Size maxSize) {
    return Container(
      height: maxSize.height,
      width: maxSize.width,
      alignment: Alignment.center,
      child: Container(
        height: ScreenHelpers.isMobile ? 10.h : 8.h,
        margin: EdgeInsets.only(top: ScreenHelpers.isMobile ? 0 : 8.h),
        child: _buildSwitch(),
      ),
    );
  }

  Widget _buildBodyContainer(BuildContext context, Size maxSize) {
    final topMargin = ScreenHelpers.isMobile ? 0.0 : 1.5.h;
    final leftMargin = ScreenHelpers.isMobile ? 3.3.h : 0.0;
    final collectionSize = Size(maxSize.width - leftMargin, maxSize.height);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.blueDark,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ScreenHelpers.isMobile ? 1.2.w : 0.0),
        ),
      ),
      margin: EdgeInsets.only(top: topMargin, left: leftMargin),
      width: collectionSize.width,
      height: collectionSize.height,
      alignment: Alignment.center,
      child: _buildCoursesCollection(collectionSize),
    );
  }

  Widget _buildCoursesCollection(Size maxSize) {
    final topPadding = maxSize.height * 0.05;
    final bottomPadding = maxSize.height * 0.1;
<<<<<<< HEAD
    const double itemAspect = 72 / 124;
=======
    const double itemAspectRatio = 72 / 124;
>>>>>>> review
    final itemHeight = maxSize.height - topPadding - bottomPadding;
    final itemWidth = itemHeight * itemAspectRatio;

    return Obx(
<<<<<<< HEAD
      () => controller.showCoursesTab.value
          ? GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 0,
                childAspectRatio: 1.25,
              ),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.only(
                left: 0,
                top: topPadding,
                right: _safeAreaInsets.right,
              ),
              itemCount: controller.classrooms.length,
              itemBuilder: (_, index) {
                final course = controller.classrooms[index];
                final maxSize = Size(itemWidth, itemHeight);
                return InkWell(
                  onTap: () {
                    Get.toNamed(Routes.courseDetails,
                        arguments: {'classroom': course});
                  },
                  child: FCourseCoverAndProgressView(
                      maxSize: maxSize,
                      barHeight: maxSize.height *
                          (ScreenHelpers.isMobile ? 0.15 : 0.125),
                      showCoverBorder: true,
                      classroom: course),
                );
              },
            )
          : Container(
              alignment: Alignment.center,
              child: ThemeText.subheading(
                "Courses Not Found...",
                color: ThemeColor.blackColor.withOpacity(.8),
                fontWeight: FontWeight.w700,
                fontSize: 15.sp,
              ),
            ),
=======
          () => controller.showCoursesTab.value
          ? GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          childAspectRatio: 1.25,
        ),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          top: topPadding,
          right: _safeAreaInsets.right,
        ),
        itemCount: controller.classrooms.length,
        itemBuilder: (_, index) {
          final course = controller.classrooms[index];
          return InkWell(
            onTap: () {
              Get.toNamed(
                Routes.CourseDetails,
                arguments: {'classroom': course},
              );
            },
            child: FCourseCoverAndProgressView(
              maxSize: Size(itemWidth, itemHeight),
              barHeight: itemHeight * (ScreenHelpers.isMobile ? 0.15 : 0.125),
              showCoverBorder: true,
              classroom: course,
            ),
          );
        },
      )
          : Center(
        child: ThemeText.subheading(
          "Courses Not Found...",
          color: ThemeColor.blackColor.withOpacity(.8),
          fontWeight: FontWeight.w700,
          fontSize: 15.sp,
        ),
      ),
>>>>>>> review
    );
  }

  Widget _buildSwitch() {
    return FlippingTransformSwitch(
      color: const Color(0xFF252A82),
      backgroundColor: AppColors.colorPrimaryGreen,
      activateTextColor: Colors.white,
      leftLabel: AppStrings.courses.tr,
      rightLabel: AppStrings.exams.tr,
      width: ScreenHelpers.isMobile ? 350 : 400,
      height: ScreenHelpers.isMobile ? 50 : 82,
      workAsNavigator: false,
      onChanged: (value) {
        controller.showCoursesTab.value = !value;
      },
    );
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }

  @override
  List<Widget>? appBarActions(BuildContext context) {
<<<<<<< HEAD
    // 
    return [
      IconButton(
          onPressed: () => controller.logout(context), icon: const Icon(Icons.logout))
=======
    return [
      IconButton(
        onPressed: () => controller.logout(context),
        icon: const Icon(Icons.logout),
      ),
>>>>>>> review
    ];
  }

  @override
  bool safeArea() {
    return false;
  }
}
