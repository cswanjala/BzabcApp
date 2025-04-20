// ignore_for_file: deprecated_member_use

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
//import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_response.dart';
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import './../controllers/learners_controller.dart';
import 'package:flutter/src/painting/gradient.dart' as Gradient;

class MyLearnersView extends BaseView<LearnersController> {
  MyLearnersView({super.key});

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return true;
  }

  // @override
  // dynamic appBarText() {
  //   return AppStrings.dashboard;
  // }

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);

    double width =
        ScreenHelpers.isMobile ? (16563 * 158.wTab / 18000) : 158.wTab;
    // double height1 = isMobile ? 259.31.hMob : 325.99.hTab;
    // double height1 = isMobile ? 400.31.hMob : 325.99.hTab;
    double height1 = ScreenHelpers.isMobile
        ? (ScreenHelpers.isSmallMobile ? 235.hMob : 265.hMob)
        : 395.hTab;

    final double smallPadding = isMobile ? 6.hMob : 8.hTab;

    double horizontalPadding = 2.w;
    double mainAxisSpacing = 3.h;

    double crossAxisSpacing = 3.h;
    int crossAxisCount = ScreenHelpers.isSmallMobile ? 4 : 5;
    double mainAxisExtent = height1;
    return Container(
      decoration: const BoxDecoration(
        gradient: Gradient.LinearGradient(
            colors: [
              Color(0xffe1e2fa),
              Color(0xffe1e2fa),
              Color(0xffe1e2fa),
              Color(0xffebf6ff),
            ],
            begin: Alignment.topLeft, //begin of the gradient color
            end: Alignment.bottomRight, //end of the gradient color
            stops: [0, 0.2, 0.5, 0.8] //stops for individual color
            //set the stops number equal to numbers of color
            ),
      ),
      height: double.infinity,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: 1.5.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              SvgPicture.asset('assets/documents/side_bar.svg',
                  color: AppColors.purplePrimary,
                  height: isMobile ? 41.hMob : 41.hTab,
                  width: isMobile ? 7.wMob : 7.wTab),
              SizedBox(
                width: isMobile ? 10.wMob : 10.wTab,
              ),
              SizedBox(
                height: isMobile ? 23.82.hMob : 23.82.hTab,
                width: isMobile ? 34.03.wMob : 34.03.wTab,
                child: RiveAnimation.asset(
                  'assets/rive/icons/mylearners.riv',
                  controllers: [
                    controller.mylearnersTouchController,
                    controller.mylearnersLoadController
                  ],
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                alignment: Alignment.center,
                child: Text(
                  '   ${AppStrings.myLearners.tr}',
                  style: ScreenHelpers.isMobile
                      ? FontSizer.arialBold14!
                          .copyWith(color: AppColors.purplePrimary)
                      : FontSizer.arialBold20White!
                          .copyWith(color: AppColors.purplePrimary),
                ),
              ),
              const Spacer(),
              Container(
                margin: EdgeInsets.only(
                    right: horizontalPadding * 1.4,
                    left: horizontalPadding * 4),
                height: isMobile ? 34.03.hMob : 34.03.hTab,
                width: isMobile ? 54.03.wMob : 54.03.wTab,
                child: GestureDetector(
                  onTap: () {
                    Future.delayed(const Duration(seconds: 1)).then(
<<<<<<< HEAD
                        (value) => Get.toNamed(Routes.addLearnerProfilePage));
=======
                        (value) => Get.toNamed(Routes.AddLearnerProfilePage));
>>>>>>> review
                  },
                  child: RiveAnimation.asset(
                    'assets/rive/icons/add_learner_icon.riv',
                    fit: BoxFit.contain,
                    onInit: (Artboard artboard) {
                      final addLearnerCtrl =
                          StateMachineController.fromArtboard(
                              artboard, 'sm_add_learner_icon');
                      artboard.addController(addLearnerCtrl!);
                      // Get a reference to the "bump" state machine input
                      final addLearnerTrigger = addLearnerCtrl
                          .findInput<bool>('trigger_icon') as SMITrigger;
                      addLearnerTrigger.fire();
                    },
                  ),
                  // Icon(
                  //   Icons.add,
                  //   color: Colors.white,
                  //   size: horizontalPadding * 1.2,
                  // ),
                ),
              )
            ],
          ),
          Divider(
            thickness: 0.7,
            color: const Color(0xff5d9dd4).withOpacity(0.5),
            height: 20,
            indent: 100,
            endIndent: 100,
          ),
          const SizedBox(height: 5),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Obx(
                () {
                  return GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller.allStudents.isEmpty
                        ? crossAxisCount
                        : controller.allStudents.length,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      StudentFromParentResponse? studentResponse =
                          controller.allStudents.isEmpty
                              ? null
                              : controller.allStudents[index];
                      final profileInfo =
                          (studentResponse?.student.isParentStudent ?? false)
                              ? AppStrings.homeStudy.tr
                              : studentResponse?.student.schoolName ?? '';
                      final isParentCreated =
                          studentResponse?.student.isParentStudent ?? false;
                      String profileFullName =
                          (studentResponse?.student.firstName ?? '');
                      if ((studentResponse?.student.lastName ?? '')
                          .isNotEmpty) {
                        profileFullName +=
                            ' ${studentResponse!.student.lastName}';
                      }

                      return ChildImageNameContainer(
                        index: index,
                        smallPadding: smallPadding,
                        width: width,
                        fullHeight: height1,
                        studentId: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.id,
                        studentImageUrl: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.avatar,
                        firstName: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.firstName,
                        lastName: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.lastName,
                        completedProgress: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.completed,
                        inProgress: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.inProgress,
                        notStarted: controller.allStudents.isEmpty
                            ? null
                            : (100 -
                                (studentResponse!.student.inProgress +
                                    studentResponse.student.completed)),
                        averageGrade: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.averageGrade,
                        studentSchoolName: controller.allStudents.isEmpty
                            ? null
                            : studentResponse!.student.schoolName.toString(),
                        isParentCreated:
                            studentResponse?.student.isParentStudent,
                        autoGuide: controller.allStudents.isEmpty
                            ? null
                            : (studentResponse!.autoguide is int)
                                ? (studentResponse.autoguide == 1)
                                    ? true
                                    : false
                                : studentResponse.autoguide,
                        userRewards: (controller.allStudents.isEmpty ||
                                controller.userRewards.isEmpty)
                            ? null
                            : controller.userRewards.firstWhereOrNull(
                                (element) =>
                                    element.studentId ==
                                    studentResponse!.student.id),
                        onSwitchAutoGuide: (bool value) {
                          controller.changeAutoGuide(value, index: index);
                        },
                        onTapReport: () {
                          Future.delayed(const Duration(seconds: 1)).then(
<<<<<<< HEAD
                            (value) => Get.toNamed(Routes.learnersDetailsNav,
=======
                            (value) => Get.toNamed(Routes.LearnerDetailsNav,
>>>>>>> review
                                arguments: {
                                  "id": studentResponse!.student.id,
                                  "name": profileFullName,
                                  "image": studentResponse.student.avatar,
                                  "completedProgress":
                                      studentResponse.student.completed,
                                  "inProgress":
                                      studentResponse.student.inProgress,
                                  "averageGrade":
                                      studentResponse.student.averageGrade,
                                  "isParentCreated": isParentCreated,
                                  "profileInfo": profileInfo,
                                }),
                          );
                        },
                        onTapTreasure: () {
                          final userReward = controller.userRewards
                              .firstWhereOrNull((element) =>
                                  element.studentId ==
                                  studentResponse!.student.id);
                          Future.delayed(const Duration(seconds: 1)).then(
                            (value) => Get.toNamed(
                              Routes.learnerDetailsTreasureNav,
                              arguments: {
                                "id": studentResponse!.student.id,
                                "name": profileFullName,
                                "image": studentResponse.student.avatar,
                                "user_rewards": userReward,
                                "on_data_changed":
                                    controller.onDataChangeAction,
                                "isParentCreated":
                                    studentResponse.student.isParentStudent,
                                "profileInfo": profileInfo,
                              },
                            ),
                          );
                        },
                        onTapEdit: () {
                          final studentResponseEdit = controller
                              .allStudentsPlain
                              .firstWhereOrNull((element) =>
                                  element.id == studentResponse!.student.id);
                          Future.delayed(const Duration(seconds: 1)).then((value) =>
<<<<<<< HEAD
                              Get.toNamed(Routes.editLearnerProfilePage,
=======
                              Get.toNamed(Routes.EditLearnerProfilePage,
>>>>>>> review
                                  arguments: studentResponseEdit));
                        },
                        rewardsUIState: controller.rewardsUIState,
                      );
                    },
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: crossAxisSpacing,
                      mainAxisSpacing: mainAxisSpacing,
                      mainAxisExtent: mainAxisExtent,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
