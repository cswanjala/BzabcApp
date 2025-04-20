// ignore_for_file: deprecated_member_use

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/core/switch.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_students_report_response.dart';
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/controller/teacher_learners_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/src/painting/gradient.dart' as Gradient;

class TeacherLearnersView extends BaseView<TeacherLearnersController> {
  TeacherLearnersView({super.key});

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return true;
  }

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);

    double width =
        ScreenHelpers.isMobile ? (16563 * 158.wTab / 18000) : 158.wTab;
    double height1 = ScreenHelpers.isMobile
        ? (ScreenHelpers.isSmallMobile ? 235.hMob : 265.hMob)
        : 395.hTab;

    final double smallPadding = isMobile ? 6.hMob : 8.hTab;

    double mainAxisSpacing = 3.h;

    double crossAxisSpacing = 3.h;
    int crossAxisCount = Get.width <= 768 ? 4 : 5;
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
                  AppStrings.myLearners.tr,
                  style: ScreenHelpers.isMobile
                      ? FontSizer.arialBold14!
                          .copyWith(color: AppColors.purplePrimary)
                      : FontSizer.arialBold20White!
                          .copyWith(color: AppColors.purplePrimary),
                ),
              ),
              const Spacer(),
              Obx(
                () => CustomSwitch(
                  switchValue: controller.studentIdAutoguideInfo.isNotEmpty,
                  onChanged: (value) {
                    controller.toggleAutguideForAll();
                  },
                ),
              ),
              SizedBox(
                width: ScreenHelpers.isMobile ? 15.wMob : 10.wTab,
              ),
            ],
          ),
          Divider(
            thickness: 0.7,
            color: const Color(0xff5d9dd4).withOpacity(0.5),
            height: 20,
            indent: 100,
            endIndent: 100,
          ),
          const SizedBox(height: 3),
          Expanded(
            child: Obx(
              () {
                return GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.allStudentsReports.isEmpty
                      ? 5
                      : controller.allStudentsReports.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    TeacherStudentsReportResponse? studentResponse =
                        controller.allStudentsReports.isEmpty
                            ? null
                            : controller.allStudentsReports[index];

                    return ChildImageNameContainer(
                      smallPadding: smallPadding,
                      width: width,
                      fullHeight: height1,
                      studentId: studentResponse?.id,
                      studentImageUrl: studentResponse?.avatar,
                      firstName: studentResponse?.firstName,
                      lastName: studentResponse?.lastName,
                      isParentCreated: (controller.allStudents.isEmpty ||
                              studentResponse == null)
                          ? null
                          : (studentResponse.isParentStudent == false)
                              ? true
                              : false,
                      autoGuide: studentResponse == null
                          ? null
                          : controller
                              .studentIdAutoguideInfo[studentResponse.id],
                      completedProgress: controller.allStudents.isEmpty
                          ? null
                          : studentResponse?.completed,
                      inProgress: controller.allStudents.isEmpty
                          ? null
                          : studentResponse?.inProgress,
                      notStarted: (controller.allStudents.isEmpty ||
                              studentResponse == null)
                          ? null
                          : (100 -
                              (studentResponse.inProgress +
                                  studentResponse.completed)),
                      averageGrade: controller.allStudents.isEmpty
                          ? null
                          : studentResponse?.averageGrade,
                      studentSchoolName: (controller.allStudents.isEmpty ||
                              studentResponse == null)
                          ? null
                          : studentResponse.schoolName.toString(),
                      userRewards: (controller.allStudents.isEmpty ||
                              controller.userRewards.isEmpty ||
                              studentResponse == null)
                          ? null
                          : controller.userRewards.firstWhereOrNull((element) =>
                              element.studentId == studentResponse.id),
                      onSwitchAutoGuide: (bool value) {
                        if (studentResponse != null) {
                          controller.toggleAutoguideStudent(studentResponse.id);
                        }
                      },
                      onTapReport: () {
                        Future.delayed(const Duration(seconds: 1)).then(
                          (value) =>
                              Get.toNamed(Routes.learnersDetailsNav, arguments: {
                            "id": studentResponse!.id,
                            "name": studentResponse.name,
                            "image": studentResponse.avatar,
                            "completedProgress": studentResponse.completed,
                            "inProgress": studentResponse.inProgress,
                            "averageGrade": studentResponse.averageGrade
                          }),
                        );
                      },
                      onTapTreasure: () {
                        final userReward = controller.userRewards
                            .firstWhereOrNull((element) =>
                                element.studentId == studentResponse!.id);

                        Future.delayed(const Duration(seconds: 1)).then(
                          (value) => Get.toNamed(
                            Routes.learnerDetailsTreasureNav,
                            arguments: {
                              "id": studentResponse!.id,
                              "name": studentResponse.name,
                              "image": studentResponse.avatar,
                              "user_rewards": userReward,
                              "on_data_changed": controller.onDataChangeAction,
                            },
                          ),
                        );
                      },
                      onTapEdit: () {
                        final studentResponseEdit = controller.allStudents
                            .firstWhereOrNull(
                                (element) => element.id == studentResponse!.id);

                        Future.delayed(const Duration(seconds: 1)).then(
<<<<<<< HEAD
                          (value) => Get.toNamed(Routes.editLearnerProfilePage,
=======
                          (value) => Get.toNamed(Routes.EditLearnerProfilePage,
>>>>>>> review
                              arguments: studentResponseEdit),
                        );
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
        ],
      ),
    );
  }
}
