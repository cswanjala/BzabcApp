// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/utils/functions.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/choose_courses_list_widget.dart';
import 'package:bzabcflutter/app/core/widget/flipping_transform_switch.dart';
import 'package:bzabcflutter/app/core/widget/show_dialog_course_details.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/course_sticker.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/modules/enrollments/controllers/enrollments_controller.dart';
import 'package:bzabcflutter/app/modules/enrollments/widget/book_image_with_green_circle_checkbox.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/modules/enrollments/widget/course_learner_info.dart';
import 'package:flutter/src/painting/gradient.dart' as paintingGradient;
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EnrollmentsView extends BaseView<EnrollmentsController> {
  EnrollmentsView({super.key});

  @override
  dynamic appBarText() {
    return AppStrings.enrollments.tr;
  }

  final double greyContainerHeight = ScreenHelpers.isMobile ? 50.h : 37.h;
  final double courseLearnerHeight = ScreenHelpers.isMobile ? 25.h : 20.h;
  double horizontalPadding = 2.w;
  final maxCoursesCount = 6;

  @override
  Widget body(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        buildLearnersWidget(context),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Container(
                  height: greyContainerHeight,
                  padding: EdgeInsets.only(
                    top: courseLearnerHeight / 6,
                    bottom: courseLearnerHeight / 6,
                    left: greyContainerHeight / 16,
                  ),
                  color: AppColors.lightGrey,
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: isHardWareMargins(context) ? 4.1.w : 3.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Obx(() {
                          return controller.selectedChild != null
                              ? CourseLearnerInfo(
                                  isWhiteBackground: true,
                                  child: controller.selectedChild!,
                                  height: courseLearnerHeight,
                                  icon: controller
                                          .isStudentAssignedOrManuallyChoosed(
                                              controller.selectedChild!.id)
                                      ? 'assets/icons/choose_on.png'
                                      : 'assets/icons/choose_off.png',
                                )
                              : Padding(
                                  padding:
                                      EdgeInsets.only(top: isMobile ? 20 : 5),
                                  child: ShimmerAnimationWidget(
                                    height: courseLearnerHeight,
                                    width: courseLearnerHeight,
                                    radius: 3.h,
                                    color: AppColors.greenDark,
                                  ),
                                );
                        }),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              FlippingTransformSwitch(
                                color: AppColors.lightGreyColor,
                                backgroundColor: AppColors.colorPrimaryGreen,
                                leftLabel: AppStrings.courses.tr,
                                rightLabel: AppStrings.exams.tr,
                                width: 30.w,
                                height: isMobile ? 5.h : 3.h,
                                borderWidth: courseLearnerHeight / 30,
                                workAsNavigator: false,
                                onChanged: (value) {
                                  controller.showCoursesTab.value = !value;
                                },
                              ),
                              SizedBox(
                                  height: ScreenHelpers.isMobile ? 3.h : 3.h),
                              Expanded(
                                child: Obx(
                                  () => controller.selectedChild != null
<<<<<<< HEAD
                                      ? _currentChildCoursesView(context,
                                          controller.selectedChild!)
=======
                                      ? _currentChildCoursesView(
                                          context, controller.selectedChild!)
>>>>>>> review
                                      : _currentChildShimmerAnimationView(
                                          context),
                                ),
                              ),
<<<<<<< HEAD
                              //    SizedBox(
                              //        height: ScreenHelpers.isMobile
                              //            ? 5.h
                              //            : (Platform.isIOS)
                              //                ? 5.h
                              //                : 2.h),
=======
>>>>>>> review
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Obx(
                  () => (controller.showCoursesTab.value &&
                          controller.selectedChild != null)
                      ? _chooseCoursesListView(
                          context: context, student: controller.selectedChild!)
                      : Container(),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget buildLearnersWidget(context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.appBarColorAlt,
      ),
      height: ScreenHelpers.isMobile ? 18.h : 17.h,
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Obx(
                () => ListView(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  children: [
                    if (controller.pageUIStateEnrolledStudents.value !=
                        UIStateEnrolledStudents.ready)
                      for (int i = 0; i < 5; i++)
                        displayLoadingShimmerAnimation(context),
                    if (controller.pageUIStateEnrolledStudents.value ==
                        UIStateEnrolledStudents.ready)
                      for (int i = 0;
                          i < controller.enrolledCourses.length;
                          i++)
                        _learnerWidget(context, i,
                            controller.pageUIStateEnrolledStudents.value),
                    if (controller.pageUIStateEnrolledStudents.value ==
                            UIStateEnrolledStudents.ready &&
                        controller.enrolledCourses.length < 5)
                      for (int i = 0;
                          i < (5 - controller.enrolledCourses.length);
                          i++)
                        _addLearnerWidget(context),
                    if (controller.pageUIStateEnrolledStudents.value ==
                            UIStateEnrolledStudents.ready &&
                        controller.enrolledCourses.length >= 5)
                      _addLearnerWidget(
                        context,
                        isLeanerMoreThanFive: true,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding displayLoadingShimmerAnimation(context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 600 ? 2 : 10,
      ),
      child: ShimmerAnimationWidget(
        color: AppColors.greenDark,
        height: 4.w,
        width: 7.w,
      ),
    );
  }

  Widget _learnerWidget(BuildContext context, int index,
      UIStateEnrolledStudents uiStateEnrolledStudents) {
    Assigned student = controller.enrolledCourses[index];
    bool isReady = (uiStateEnrolledStudents == UIStateEnrolledStudents.ready);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 600 ? 2 : 10,
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          controller.changeChildIndex(index);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: ScreenHelpers.isMobile ? 20 : 40,
                  backgroundColor: const Color(0xff04105A),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      ScreenHelpers.isMobile ? 7 : 15,
                    ),
                    child: isReady
                        ? CachedNetworkImage(
                            cacheManager:
                                cacheConfig('studentAvatar${student.id}', 30),
                            fit: BoxFit.cover,
                            imageUrl: student.avatar!,
                            placeholder: (context, url) =>
                                const ShimmerAnimationWidget(),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          )
                        : const ShimmerAnimationWidget(),
                  ),
                ),
                isReady
                    ? Positioned(
                        top: -2.0,
                        left: -2.0,
                        child: Obx(
                          () => Image.asset(
                            controller.isStudentAssignedOrManuallyChoosed(
                                    student.id)
                                ? 'assets/icons/choose_on.png'
                                : 'assets/icons/choose_off.png',
                            height: ScreenHelpers.isMobile ? 12 : 16,
                            alignment: Alignment.topCenter,
                            fit: BoxFit.contain,
                          ),
                        ),
                      )
                    : Container(),
              ],
            ),
            InkWell(
              onTap: () {
                Get.toNamed(Routes.chooseZone);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Text('${student.firstName}',
                    style: FontSizer.arialBold10White),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addLearnerWidget(BuildContext context,
      {bool isLeanerMoreThanFive = false}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 600 ? 2 : 10,
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          if (isLeanerMoreThanFive) {
<<<<<<< HEAD
            //
            controller.navigateToSubscription();
          } else {
            Future.delayed(const Duration(seconds: 1)).then(
                (value) => Get.offAndToNamed(Routes.addLearnerProfilePage));
=======
            //:check if account allow more learners
            controller.navigateToSubscription();
          } else {
            Future.delayed(const Duration(seconds: 1))
                .then((value) => Get.offAndToNamed(
                      Routes.AddLearnerProfilePage,
                      arguments: {
                        'students': controller.enrolledCourses.toList(),
                        'subscription': controller
                            .purchasedSubsriptionWithAwailableStudents(),
                        'assignedStudentsIds':
                            controller.assignedStudentsIds.toSet(),
                        'manuallyChoosedStudentsIds':
                            controller.manuallyChoosedStudentsIds.toSet(),
                      },
                    ));
>>>>>>> review
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              height: isMobile ? 42.hMob : 34.03.hTab,
              width: isMobile ? 42.wMob : 54.03.wTab,
              decoration: BoxDecoration(
                //color: Color(0xff04105A),
                borderRadius: BorderRadius.circular(7),
              ),
              child: RiveAnimation.asset(
                'assets/rive/icons/add_learner_icon.riv',
                fit: BoxFit.contain,
                onInit: (Artboard artboard) {
                  final addLearnerCtrl = StateMachineController.fromArtboard(
                      artboard, 'sm_add_learner_icon');
                  artboard.addController(addLearnerCtrl!);
                  // Get a reference to the "bump" state machine input
                  final addLearnerTrigger = addLearnerCtrl
                      .findInput<bool>('trigger_icon') as SMITrigger;
                  addLearnerTrigger.fire();
                },
              ),
            ),
            InkWell(
              onTap: () {
                Future.delayed(const Duration(seconds: 1))
<<<<<<< HEAD
                    .then((value) => Get.toNamed(Routes.addLearnerProfilePage));
=======
                    .then((value) => Get.toNamed(Routes.AddLearnerProfilePage));
>>>>>>> review
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h),
                child: Text(AppStrings.addLearner.tr,
                    style: FontSizer.arialBold10White),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _currentChildShimmerAnimationView(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        crossAxisSpacing: 5.0,
        mainAxisSpacing: greyContainerHeight /
            (ScreenHelpers.isMobile
                ? ScreenHelpers.isSmallMobile
                    ? 15
                    : 8
                : Platform.isIOS
                    ? 14
                    : 8),
        childAspectRatio: 1.425,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: maxCoursesCount,
      itemBuilder: (_, index) {
        return const AspectRatio(
          aspectRatio: 1.425,
          child: ShimmerAnimationWidget(),
        );
      },
    );
  }

  Widget _currentChildCoursesView(
      BuildContext context, Assigned assignedChild) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        crossAxisSpacing: 2.0,
        mainAxisSpacing: greyContainerHeight /
            (ScreenHelpers.isMobile
                ? ScreenHelpers.isSmallMobile
                    ? 15
                    : 8
                : Platform.isIOS
                    ? 14
                    : 8),
        childAspectRatio: 1.425,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: maxCoursesCount,
      itemBuilder: (_, index) {
        if (index < assignedChild.enrollments.length) {
          final Enrollments enrollmentsCourse =
              assignedChild.enrollments[index];
          return Stack(
            fit: StackFit.loose,
            alignment: Alignment.center,
            children: <Widget>[
              BookImageWithGreenCircleCheckbox<Enrollments>(
                padding: 0,
                imageName: enrollmentsCourse.courseAvatar!,
                radius: 2.h,
                course: enrollmentsCourse,
                onSelectedCourse: (course) {
                  showDialogAssignedCourse(context, course);
                },
                onUnAssignStudent: (value) {
                  showConfirmDialogCustom(
                    context,
                    title: "Are you sure want to cancel this course?",
                    dialogType: DialogType.DELETE,
                    onCancel: (p0) {},
                    onAccept: (p0) {
                      if (enrollmentsCourse.id != null) {
                        controller.unAssignStudent(enrollmentsCourse.id!);
                      }
                    },
                  );
                },
                isChooseCorse: false,
              ),
              enrollmentsCourse.isPremium != null &&
                      enrollmentsCourse.isPremium != 0
                  ? GestureDetector(
                      onTap: () {
                        controller.navigateToSubscription();
                      },
                      child: Container(
                        width: double.infinity,
                        color: AppColors.colorPrimaryGreen.withOpacity(0.9),
                        padding: const EdgeInsets.symmetric(
                          vertical: ThemeHelper.tiniestSpace,
                          horizontal: ThemeHelper.smallSpace,
                        ),
                        child: ThemeText.caption(
                          AppStrings.premium.tr,
                          color: Colors.white,
                          align: TextAlign.center,
                        ),
                      ),
                    )
                  : Container(),
            ],
          );
        } else {
          return GestureDetector(
            onTap: () {
              // controller.navigateToSubscription();
              _showChooseCourseDialog(context, controller.selectedChild!);
            },
            child: Stack(
              alignment: Alignment.topLeft,
              children: <Widget>[
                DottedBorder(
                  color: ThemeColor.greenColor,
                  strokeWidth: ScreenHelpers.isMobile ? 2 : 5,
                  dashPattern: const [6, 6],
                  strokeCap: StrokeCap.square,
                  borderType: BorderType.RRect,
                  child: Center(
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                          gradient: paintingGradient.LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: index == 0
                                ? [
                                    AppColors.colorAccent,
                                    AppColors.colorAccent,
                                  ]
                                : [
                                    ThemeColor.greyGradientColorThird,
                                    ThemeColor.greyGradientColorSecond
                                  ],
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50))),
                      child: const Center(
                        child: Text(
                          '+',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 25),
                        ),
                      ),
                    ),
                  ),
                ),
                CourseSticker(
                  backColor: ThemeColor.redColor,
                  text: AppStrings.premium.tr.toUpperCase(),
                  borderRadius: ScreenHelpers.isMobile ? 1.5 : 3,
                  bottomMargin: 40,
                  padding: 7,
                  showSticker: controller
                          .isStudentAssignedOrManuallyChoosed(assignedChild.id)
                      ? false
                      : index >= 1,
                ),
              ],
            ),
          );
        }
      },
    );
  }

  @override
  List<Widget>? appBarActions(BuildContext context) {
    if (Get.context == null) return null;

    List<Widget> result = super.appBarActions(Get.context!) ?? [];
    // result.insert(
    //     0,
    //     Obx(
    //       () => !controller.showApplyButton
    //           ? _applyOrSubButton(false)
    //           : const Padding(padding: EdgeInsets.zero),
    //     ));
    result.insert(
      0,
      Obx(
        () => controller.pageUIStateEnrolledStudents.value !=
                UIStateEnrolledStudents.ready
            ? const Padding(padding: EdgeInsets.zero)
            : !controller.showApplyButton
                ? _applyOrSubButton(false)
                : const Padding(padding: EdgeInsets.zero),
      ),
    );
    return result;
  }

  Widget _applyOrSubButton(bool apply) {
    final buttonHeight = ScreenHelpers.isMobile ? 32.hMob : 48.hTab;

    return Padding(
      padding: EdgeInsets.only(
          right: ScreenHelpers.isMobile ? 60.wTab * 926 / 1024 : 64.wTab),
      child: BorderedButton(
        height: buttonHeight,
        padding: const EdgeInsets.only(left: 15, right: 22),
<<<<<<< HEAD
        child: Row(
          children: [
            subscriptionRiveIcon(buttonHeight),
            applySubscribeButton(apply),
          ],
        ),
=======
>>>>>>> review
        backgroundColor: AppColors.colorPrimaryGreen,
        borderColor: Colors.transparent,
        borderWidth: 0,
        onTap: () => (apply)
            ? controller.navigateToChooseStudents()
            : controller.navigateToSubscription(),
        borderRadius: ScreenHelpers.isMobile ? 7.hMob : 10.hTab,
        child: Row(
          children: [
            subscriptionRiveIcon(buttonHeight),
            applySubscribeButton(apply),
          ],
        ),
      ),
    );
  }

  Text applySubscribeButton(bool apply) {
    return Text(
      (apply) ? AppStrings.apply.tr : AppStrings.subscribe.tr,
      style: (ScreenHelpers.isMobile
              ? FontSizer.arialBold16White
              : FontSizer.arialBold20White)
          ?.copyWith(
              fontSize: ScreenHelpers.isMobile
                  ? FontSizer.arialBold16White?.fontSize
                  : FontSizer.arialBold20White?.fontSize),
    );
  }

  Widget subscriptionRiveIcon(double height) {
    return SizedBox(
      width: height,
      height: height,
      child: RiveAnimation.asset(
        'assets/rive/icons/subscriptions-icon-admin.riv',
        fit: BoxFit.contain,
        onInit: (Artboard artboard) {
          final controller = StateMachineController.fromArtboard(
              artboard, 'state_machine_sub_admin');
          artboard.addController(controller!);
          SMITrigger editTriggger =
              controller.findInput<bool>('trigger_icon') as SMITrigger;
          editTriggger.fire();
        },
      ),
    );
  }

  Widget _chooseCoursesListView(
      {required BuildContext context, required Assigned student}) {
    return ChooseCoursesListWidget(
      showCoursesTab: controller.showCoursesTab.value,
      allCourses: controller.allCourses,
      enrolledCourses: controller.enrolledCourses,
      riveAnimationControllers: [
        controller.courseFilterLoadController,
        controller.courseFilterHideController,
        controller.courseFilterRevealController,
      ],
      selectedChildIndex: controller.selectedChildIndex.value,
      onSelectedAssignCourse: (course, isPremium) {
        int? purchasedSubscriptionId;

        if (controller.isStudentAssignedOrManuallyChoosed(student.id)) {
          purchasedSubscriptionId =
              controller.purchasedSubsriptionWithAwailableStudents()?.id;
        }

        bool shouldPurcasePremium = purchasedSubscriptionId == null;
        if (shouldPurcasePremium) {
          if (student.enrollments.isEmpty && (course.isPremium ?? 0) == 0) {
            shouldPurcasePremium = false;
          }
        }

        showChooseCourseDialog(
          context,
          item: course,
          isPremium: shouldPurcasePremium ? 1 : 0,
          onTapAssignStudent: () {
            controller.assignCourse(
                courseId: course.courseId!,
                studentId: student.id,
                purchasedSubscriptionId: purchasedSubscriptionId);
            Get.back();
          },
          viewOptionNavigateIndex: 2,
        );
      },
    );
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }

  @override
  bool safeArea() {
    return false;
  }

  void _showChooseCourseDialog(BuildContext context, Assigned student) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height * 0.8,
            child: _chooseCoursesListView(context: context, student: student),
          ),
        );
      },
    );
  }
}
