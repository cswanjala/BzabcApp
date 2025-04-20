import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/widget/choose_courses_list_widget.dart';
import 'package:bzabcflutter/app/core/widget/show_dialog_course_details.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/controllers/register_choose_course_controller.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/widget/add_course_layout_builder.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/widget/course_learner_info.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/widgets/quickstart_steps_widget.dart';
import 'package:get/get.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/material.dart';

class RegisterChooseCourse extends BaseView<RegisterChooseCourseController> {
  RegisterChooseCourse({super.key});

  EdgeInsets get _safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget body(BuildContext context) {
    return Row(
      children: [
        isMobile
            ? SizedBox(
                width: max(10.0, _safeAreaInsets.left),
              )
            : Container(),
        isMobile
            ? Container(
                height: double.infinity,
                alignment: Alignment.center,
                child: const QuickStartStepsWidget(
                  isActiveIndex: 3,
                  isVerticalList: false,
                ),
              )
            : Container(),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                isMobile
                    ? Container()
                    : Container(
                        width: 65.w,
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        alignment: Alignment.center,
                        margin: const EdgeInsets.symmetric(
                          vertical: 20,
                        ),
                        child: const QuickStartStepsWidget(
                          isActiveIndex: 3,
                          isVerticalList: false,
                        ),
                      ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              Obx(() {
                                return controller.enrolledCourses.isNotEmpty
                                    ? CourseLearnerInfo(
                                        child: controller.enrolledCourses[0]
                                            as Assigned,
                                      )
                                    : Container();
                              }),
                              const Expanded(
                                child: AddCourseLayoutWidget(assigned: []),
                              ),
                            ],
                          ),
                        ),
                        // ThemeWidgetHelper.horizontalLine(padding: 1.w),
                        Expanded(
                          flex: 4,
                          child: Column(
                            children: [
                              // ThemeWidgetHelper.verticalLine(),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.only(right: 5),
                                child: Obx(
                                  () => controller.enrolledCourses.isNotEmpty
                                      ? ChooseCoursesListWidget(
                                          riveAnimationControllers: [
                                            controller
                                                .courseFilterLoadController,
                                            controller
                                                .courseFilterHideController,
                                            controller
                                                .courseFilterRevealController
                                          ],
                                          showCoursesTab:
                                              controller.showCoursesTab.value,
                                          allCourses: controller.allCourses,
                                          enrolledCourses:
                                              controller.enrolledCourses,
                                          isRegisterChooseScreen: true,
                                          onSelectedAssignCourse:
                                              (course, isPremium) {
                                            showChooseCourseDialog(
                                              context,
                                              item: course,
                                              isPremium: isPremium,
                                              onTapAssignStudent: () {
                                                controller.assignCourse(
                                                  course.courseId!,
                                                  controller.enrollmentResponse
                                                      .data[0].id!,
                                                  controller.enrollmentResponse
                                                      .data[0].assigned[0].id,
                                                );
                                                Get.back();
                                              },
                                              viewOptionNavigateIndex: 2,
                                            );
                                          },
                                        )
                                      : Container(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  @override
  bool resizeToAvoidBottomInset() {
    return false;
  }

  @override
  bool safeArea() {
    return false;
  }
}

class AlertListTileContainer extends StatelessWidget {
  const AlertListTileContainer(
      {super.key, required this.title, this.subtitle = ""});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
              color: AppColors.black,
              fontSize: ScreenHelpers.isMobile ? 13 : 20,
              fontWeight: FontWeight.w600),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            subtitle!,
            style: TextStyle(
                color: AppColors.black.withOpacity(0.9),
                fontSize: ScreenHelpers.isMobile ? 13 : 20),
          ),
        ),
        ScreenHelpers.isMobile
            ? ThemeHelper.verticalSpaceSmaller
            : ThemeHelper.verticalSpaceRegular,
      ],
    );
  }
}
