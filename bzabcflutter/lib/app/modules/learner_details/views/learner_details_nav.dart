import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/user_profile_view.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_details_response.dart';
import 'package:bzabcflutter/app/modules/learner_details/controllers/learner_details_controller.dart';
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class LearnerDetailsNav extends BaseView<LearnerDetailsController> {
  final List<int> fit = [14, 3, 4, 4, 10];
  final scrollControllerForBar = ScrollController();

  final border = Border(
    right:
        BorderSide(width: 0.6, color: AppColors.lightGreyColor.withOpacity(.5)),
    bottom:
        BorderSide(width: 0.6, color: AppColors.lightGreyColor.withOpacity(.5)),
  );

  LearnerDetailsNav({super.key});

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);
    return ScreenHelpers.isMobile
        ? Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 4.1.w,
            ),
            child: mobileWidget(context),
          )
        : tabletWidget(context);
  }

  Widget mobileWidget(BuildContext context) {
    double topRowsHeight = 45.h;
    final nameTextStyle = FontSizer.arialBold18?.copyWith(
      color: Colors.white,
      fontSize: 14.5.sp,
    );

    final infoTextStyle = FontSizer.arialNarrow14?.copyWith(
      color: Colors.white,
      fontSize: 12.0.sp,
    );

    return Container(
      color: AppColors.pageBackground,
      height: double.infinity,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 8, right: 8, top: 15),
      child: ListView(
        children: [
<<<<<<< HEAD
          SizedBox(
=======
          // ignore: sized_box_for_whitespace
          Container(
>>>>>>> review
            height: topRowsHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserProfileView(
                  userId: controller.studentId,
                  avatarUrl: controller.studentAvatar,
                  name: controller.studentName,
                  info: controller.profileInfo,
                  nameTextStyle: nameTextStyle,
                  infoTextStyle: infoTextStyle,
                  bgColor: _profileBgColor(),
                ),
                SizedBox(width: 1.5.w),
                buildMyCourseTableWidget(),
              ],
            ),
          ),
          const SizedBox(height: 8),
          buildCourseReportsDetailedData(context),
        ],
      ),
    );
  }

  Widget tabletWidget(BuildContext context) {
    double topRowsHeight = 300;
    final nameTextStyle = FontSizer.arialBold22?.copyWith(
      color: Colors.white,
      fontSize: 14.5.sp,
    );

    final infoTextStyle = FontSizer.arialNarrow16?.copyWith(
      color: Colors.white,
      fontSize: 12.0.sp,
    );

    return Container(
      color: AppColors.pageBackground,
      height: double.infinity,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            SizedBox(
              height: topRowsHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UserProfileView(
                    userId: controller.studentId,
                    avatarUrl: controller.studentAvatar,
                    name: controller.studentName,
                    info: controller.profileInfo,
                    nameTextStyle: nameTextStyle,
                    infoTextStyle: infoTextStyle,
                    bgColor: _profileBgColor(),
                  ),
                  SizedBox(width: 2.5.w),
                  buildMyCourseTableWidget(),
                ],
              ),
            ),
            const SizedBox(height: 20),
            buildCourseReportsDetailedData(context),
          ],
        ),
      ),
    );
  }

  Color _profileBgColor() {
    return controller.isParentCreated
        ? AppColors.imageBorderColorPurpleIcon
        : AppColors.imageBorderColorYellow;
  }

  Widget buildCourseReportsDetailedData(BuildContext context) {
    return Container(
      height: 100.h - (isMobile ? 60 : 50) - MediaQuery.of(context).padding.top,
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        color: Colors.white,
      ),
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Obx(
          () => controller.dataLog.value
              ? Container(
                  alignment: Alignment.topCenter,
                  child: controller.dataLogUIState.value ==
                          DataLogUIStates.loading
                      ? Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: loadingBars(isMobile, 8, Colors.grey[200]!),
                        )
                      : (controller.dataLogUIState.value ==
                              DataLogUIStates.error)
                          ? Padding(
                              padding: const EdgeInsets.all(20.0),
                              child:
                                  ThemeText.headingThree("Error Loading Data"),
                            )
                          : controller.allDetailedData.isEmpty
                              ? Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child:
                                      ThemeText.headingThree("No Data Found"),
                                )
                              : SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  physics: const BouncingScrollPhysics(),
                                  child: DataTable(
                                    onSelectAll: (b) {},
                                    sortAscending: true,
                                    showCheckboxColumn: false,
                                    dataRowHeight: 33.sp,
                                    columnSpacing: ScreenHelpers.isMobile
                                        ? Get.width < 768
                                            ? 30.0
                                            : 10.0
                                        : 15,
                                    columns: <DataColumn>[
                                      dataColumnWidget("#"),
                                      dataColumnWidget(AppStrings.date.tr),
                                      dataColumnWidget(AppStrings.cLass.tr),
                                      dataColumnWidget(AppStrings.course.tr),
                                      dataColumnWidget(
                                          AppStrings.unityLesson.tr),
                                      dataColumnWidget(AppStrings.score.tr),
                                      dataColumnWidget(AppStrings.percent.tr),
                                      dataColumnWidget(("Pass/Fail").tr),
                                    ],
<<<<<<< HEAD
                                    rows: controller.allDetailedData
                                        .map((item) {
=======
                                    rows:
                                        controller.allDetailedData.map((item) {
>>>>>>> review
                                      controller.index++;

                                      String unityLesson =
                                          '${item.unit.toString()} / ${item.lesson.toString()}';
                                      var percent = ((item.scoredPoints /
                                              item.lessonPoints) *
                                          100);
                                      return DataRow(
                                        onSelectChanged: (b) {},
                                        cells: [
                                          dataCellWidget(
                                            "${controller.index}",
                                          ),
                                          dataCellWidget(
                                              item.attDate.split(" ")[0]),
                                          dataCellWidget(item.classroomName),
                                          dataCellWidget(
                                            item.courseName,
                                          ),
                                          dataCellWidget(
                                              unityLesson.length <= (50)
                                                  ? unityLesson
                                                  : unityLesson.substring(
                                                        0,
                                                        min<int>(
<<<<<<< HEAD
                                                            unityLesson
                                                                .length,
=======
                                                            unityLesson.length,
>>>>>>> review
                                                            47),
                                                      ) +
                                                      "...",
                                              isLesson: true),
                                          dataCellWidget(
                                              '${item.scoredPoints.toString()} / ${item.lessonPoints.toString()}'),
                                          dataCellWidget(
                                              percent.toStringAsFixed(1)),
                                          dataCellWidget(item.pass.toString(),
                                              isResult: true),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                )
              : Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      Container(
                        height: 52,
                        width: double.infinity,
                        color: AppColors.lightGreyColor.withOpacity(.5),
                        child: Row(
                          children: _getTitleWidget(),
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          height: double.infinity,
                          width: double.infinity,
                          child: InteractiveViewer(
                            // Interactive viewer can be removed
                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,
                              child: (controller.courseReportUIState.value ==
                                      CourseReportUIStates.ready)
                                  ? Column(
                                      children: List.generate(
                                          controller.myCourseReportData[0]
                                              .attempts.length,
                                          (indexX) => IntrinsicHeight(
                                                child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .stretch,
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        flex: 2,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                .colorPrimarySwatch,
                                                            border: border,
                                                          ),
                                                          child: RotatedBox(
                                                            quarterTurns: -1,
                                                            child: Container(
                                                              height: 80.0,
                                                              width: double
                                                                  .infinity,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: ThemeText
                                                                  .headingThree(
                                                                "Unit ${indexX + 1}",
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        flex: 35,
                                                        child: SizedBox(
                                                          width:
                                                              double.infinity,
                                                          child: Column(
                                                            children:
                                                                List.generate(
                                                                    controller
                                                                        .myCourseReportData[
                                                                            0]
                                                                        .attempts[
                                                                            indexX]
                                                                        .lessons
                                                                        .length,
                                                                    (indexY) =>
                                                                        IntrinsicHeight(
                                                                          child: Row(
                                                                              crossAxisAlignment: CrossAxisAlignment.stretch,
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              children: List.generate(5, (indexZ) => cell(indexX, indexY, indexZ, controller.myCourseReportData[0]))),
                                                                        )),
                                                          ),
                                                        ),
                                                      )
                                                    ]),
                                              )),
                                    )
                                  : (controller.courseReportUIState.value ==
                                          CourseReportUIStates.loading)
                                      ? loadingBars(
                                          isMobile, 8, Colors.grey[200]!)
                                      : const Text('Error'),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget buildMyCourseTableWidget() {
    return Expanded(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.only(
          top: ScreenHelpers.isMobile ? 5 : 10,
          bottom: ScreenHelpers.isMobile ? 8 : 8,
          left: ScreenHelpers.isMobile ? 5 : 10,
          right: ScreenHelpers.isMobile ? 5 : 10,
        ),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: Colors.white,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Builder(
                builder: (context) => MediaQuery.removePadding(
                  removeRight: true,
                  context: context,
                  child: Scrollbar(
                    controller: scrollControllerForBar,
                    thumbVisibility: true,
                    thickness: 5.0,
                    scrollbarOrientation: ScrollbarOrientation.right,
                    radius: const Radius.circular(5.0),
                    child: SingleChildScrollView(
                      controller: scrollControllerForBar,
                      scrollDirection: Axis.vertical,
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: Obx(
                              (() => (controller.courseUIState.value ==
                                      CourseUIStates.loading)
                                  ? loadingBars(isMobile, 6, Colors.grey[200]!)
                                  : (controller.courseUIState.value ==
                                          CourseUIStates.ready)
                                      ? DataTable(
                                          onSelectAll: (b) {},
                                          sortAscending: true,
                                          showCheckboxColumn: false,
                                          dataRowHeight:
                                              ScreenHelpers.isMobile ? 35 : 55,
                                          headingRowHeight:
                                              ScreenHelpers.isMobile ? 30 : 40,
                                          columnSpacing: ScreenHelpers.isMobile
                                              ? 3.0
                                              : 8.0,
                                          horizontalMargin:
                                              ScreenHelpers.isMobile
                                                  ? 5.0
                                                  : 10.0,
                                          headingTextStyle: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                          showBottomBorder: false,
                                          dividerThickness: 0.01,
                                          columns: <DataColumn>[
                                            dataColumnMyCoursesWidget(""),
                                            dataColumnMyCoursesWidget(
                                                AppStrings.course.tr),
                                            dataColumnMyCoursesWidget(
                                                AppStrings.progress.tr),
                                            dataColumnMyCoursesWidget(
                                                AppStrings.performance.tr),
                                          ],
                                          rows: [
                                            DataRow(
                                              onSelectChanged: (b) {},
                                              cells: [
                                                DataCell(
                                                  Container(
                                                    alignment: Alignment.center,
                                                    child: Icon(
                                                      Icons.remove_red_eye,
                                                      color: controller
                                                              .dataLog.value
<<<<<<< HEAD
                                                          ? const Color(0xFF3BB8FB)
=======
                                                          ? const Color(
                                                              0xFF3BB8FB)
>>>>>>> review
                                                          : AppColors
                                                              .tableBlackColor,
                                                      size:
                                                          ScreenHelpers.isMobile
                                                              ? 15
                                                              : 20,
                                                    ),
                                                  ),
                                                  onTap: () {
                                                    controller.dataLog.value =
                                                        true;
                                                    controller
                                                        .selectedClassroomId
                                                        .value = 0;
                                                  },
                                                ),
                                                DataCell(
                                                  Text(
                                                    "Data Log",
<<<<<<< HEAD
                                                    style:
                                                        ScreenHelpers.isMobile
                                                            ? FontSizer
                                                                .arialBold12
                                                                ?.copyWith(
                                                                color: AppColors
                                                                    .tableBlackColor,
                                                              )
                                                            : FontSizer
                                                                .arialBold14
                                                                ?.copyWith(
                                                                color: AppColors
                                                                    .tableBlackColor,
                                                              ),
=======
                                                    style: ScreenHelpers
                                                            .isMobile
                                                        ? fontSizer.arialBold12
                                                            ?.copyWith(
                                                            color: AppColors
                                                                .tableBlackColor,
                                                          )
                                                        : fontSizer.arialBold14
                                                            ?.copyWith(
                                                            color: AppColors
                                                                .tableBlackColor,
                                                          ),
>>>>>>> review
                                                  ),
                                                  onTap: () {
                                                    controller.dataLog.value =
                                                        true;
                                                    controller
                                                        .selectedClassroomId
                                                        .value = 0;
                                                  },
                                                ),
                                                DataCell(
                                                  buildStepProgressIndicatorWidget(
                                                    controller
                                                        .completedProgress,
                                                    controller.inProgress,
                                                    (100 -
                                                        (controller
                                                                .completedProgress +
                                                            controller
                                                                .inProgress)),
                                                    color1: AppColors
                                                        .colorPrimaryGreen,
                                                    color2: AppColors
                                                        .progressOrange,
                                                  ),
                                                ),
                                                DataCell(
                                                  buildStepProgressIndicatorWidget(
                                                    controller.averageGrade,
                                                    controller.averageGrade == 0
                                                        ? 0
                                                        : (100 -
                                                            controller
                                                                .averageGrade),
                                                    controller.averageGrade == 0
                                                        ? 100
                                                        : 0,
                                                    color1: AppColors
                                                        .colorPrimaryGreen,
                                                    color2:
                                                        AppColors.errorColor,
                                                    color3:
                                                        AppColors.errorColor,
                                                  ),
                                                ),
                                              ],
<<<<<<< HEAD
                                            ), ...controller.myCoursesData
=======
                                            ),
                                            ...controller.myCoursesData
>>>>>>> review
                                                .map((course) {
                                              return DataRow(
                                                onSelectChanged: (b) {},
                                                cells: [
                                                  DataCell(
                                                    Container(
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(
                                                        Icons.remove_red_eye,
                                                        color: (controller
                                                                    .selectedClassroomId
                                                                    .value ==
                                                                course
                                                                    .classroomId)
<<<<<<< HEAD
                                                            ? const Color(0xFF3BB8FB)
=======
                                                            ? const Color(
                                                                0xFF3BB8FB)
>>>>>>> review
                                                            : AppColors
                                                                .tableBlackColor,
                                                        size: ScreenHelpers
                                                                .isMobile
                                                            ? 15
                                                            : 20,
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      controller
                                                          .getMyCourseReport(
                                                              course
                                                                  .classroomId);
                                                    },
                                                  ),
                                                  DataCell(
                                                    InkWell(
                                                      onTap: () {
                                                        controller
                                                            .getMyCourseReport(
                                                                course
                                                                    .classroomId);
                                                      },
                                                      child: Text(
                                                        course.courseName,
                                                        style: ScreenHelpers
                                                                .isMobile
                                                            ? FontSizer
                                                                .arialBold12
                                                                ?.copyWith(
                                                                color: AppColors
                                                                    .tableBlackColor,
                                                              )
                                                            : FontSizer
                                                                .arialBold14
                                                                ?.copyWith(
                                                                color: AppColors
                                                                    .tableBlackColor,
                                                              ),
                                                      ),
                                                    ),
                                                    showEditIcon: false,
                                                    placeholder: false,
                                                  ),
                                                  DataCell(
                                                    buildStepProgressIndicatorWidget(
                                                      course.progress
                                                          .completedProgress,
                                                      course.progress
                                                          .inprogressProgress,
                                                      course
                                                          .progress.notStarted,
                                                      color1: AppColors
                                                          .colorPrimaryGreen,
                                                      color2: AppColors
                                                          .progressOrange,
                                                    ),
                                                  ),
                                                  DataCell(
                                                    buildStepProgressIndicatorWidget(
                                                      course.averageGrade,
                                                      course.averageGrade == 0
                                                          ? 0
                                                          : (100 -
                                                              course
                                                                  .averageGrade),
                                                      course.averageGrade == 0
                                                          ? 100
                                                          : 0,
                                                      color1: AppColors
                                                          .colorPrimaryGreen,
                                                      color2:
                                                          AppColors.errorColor,
                                                    ),
                                                  ),
                                                ],
                                              );
<<<<<<< HEAD
                                            }).toList()
=======
                                            })
>>>>>>> review
                                          ],
                                        )
                                      : Container()),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ]),
      ),
    );
  }

  Widget loadingBars(bool isMobile, int? barNumbers, Color color) => Column(
        children: [
          for (int x = 1; x <= (barNumbers ?? 5); x++) ...[
            Column(
              children: [
                GestureDetector(
                  onTap: () => showToast('Loading..'),
                  child: Shimmer(
                    duration: const Duration(seconds: 3), //Default value
                    interval: const Duration(
                        seconds: 1), //Default value: Duration(seconds: 0)
                    color: Colors.white, //Default value
                    //Default value
                    enabled: true, //Default value
<<<<<<< HEAD
                    direction: const ShimmerDirection.fromLTRB(), //Default Value
=======
                    direction:
                        const ShimmerDirection.fromLTRB(), //Default Value
>>>>>>> review
                    child: Container(
                      color: color,
                      width: double.maxFinite,
                      height: 22.sp,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 3.0 : 5.0,
                      ),
                      margin: EdgeInsets.symmetric(
                        vertical: 4.0.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: isMobile ? 3.0 : 5.0,
                ),
              ],
            ),
          ]
        ],
      );

  Widget buildStepProgressIndicatorWidget(
    value1,
    value2,
    value3, {
    Color color1 = AppColors.greenProgressBarColor,
    Color color2 = AppColors.yellowProgressBarColor,
    Color color3 = AppColors.greyProgressBarColor,
  }) {
    return Container(
      width: ScreenHelpers.isMobile ? 60 : 120,
      height: 8,
      decoration: BoxDecoration(
        color: color3,
        borderRadius: const BorderRadius.all(
          Radius.circular(22),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(22)),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              flex: (value1 as num).toInt(),
              child: Container(
                color: color1,
              ),
            ),
            Expanded(
              flex: (value2 as num).toInt(),
              child: Container(
                color: color2,
              ),
            ),
            Expanded(
              flex: (value3 as num).toInt(),
              child: const SizedBox(),
            )
          ],
        ),
      ),
    );
  }

  Widget buildDetailedDataBox2() {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: isMobile
            ? const BorderRadius.all(Radius.circular(20))
            : const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Obx(
              () => controller.dataLog.value
                  ? Container(
                      width: double.infinity,
                      height: double.infinity,
                      alignment: Alignment.center,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: controller.allDetailedData.isEmpty
                            ? ThemeText.headingThree("No Data Found")
                            : Column(
                                children: [
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: DataTable(
                                      onSelectAll: (b) {},
                                      sortAscending: true,
                                      showCheckboxColumn: false,
                                      dataRowHeight: ScreenHelpers.isMobile
                                          ? 45.sp
                                          : 65.sp,
                                      columnSpacing: 25.sp,
                                      columns: <DataColumn>[
                                        dataColumnWidget("#"),
                                        dataColumnWidget(AppStrings.date.tr),
                                        dataColumnWidget(AppStrings.cLass.tr),
<<<<<<< HEAD
                                        dataColumnWidget(
                                            AppStrings.course.tr),
                                        dataColumnWidget(
                                            AppStrings.unityLesson.tr),
                                        dataColumnWidget(AppStrings.score.tr),
                                        dataColumnWidget(
                                            AppStrings.percent.tr),
=======
                                        dataColumnWidget(AppStrings.course.tr),
                                        dataColumnWidget(
                                            AppStrings.unityLesson.tr),
                                        dataColumnWidget(AppStrings.score.tr),
                                        dataColumnWidget(AppStrings.percent.tr),
>>>>>>> review
                                        dataColumnWidget(("Pass/Fail").tr),
                                      ],
                                      rows: controller.allDetailedData
                                          .map((item) {
                                        // if (controller.index >= 25) {
                                        //   controller.index = 1;
                                        // } else {
                                        controller.index++;
                                        // }
                                        var percent = ((item.scoredPoints /
                                                item.lessonPoints) *
                                            100);
                                        return DataRow(
                                          onSelectChanged: (b) {},
                                          cells: [
                                            dataCellWidget(
                                              "${controller.index}",
                                            ),
                                            dataCellWidget(item.attDate),
<<<<<<< HEAD
                                            dataCellWidget(
                                                item.classroomName),
=======
                                            dataCellWidget(item.classroomName),
>>>>>>> review
                                            dataCellWidget(item.courseName),
                                            dataCellWidget(
                                                '${item.unit.toString()} / ${item.lesson.toString()}'),
                                            dataCellWidget(
                                                '${item.scoredPoints.toString()} / ${item.lessonPoints.toString()}'),
                                            dataCellWidget(
                                                percent.toStringAsFixed(1)),
<<<<<<< HEAD
                                            dataCellWidget(
                                                item.pass.toString(),
=======
                                            dataCellWidget(item.pass.toString(),
>>>>>>> review
                                                isResult: true),
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    )
                  : Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          Container(
                            height: 52,
                            width: double.infinity,
                            color: AppColors.lightGreyColor.withOpacity(.5),
                            child: Row(
                              children: _getTitleWidget(),
                            ),
                          ),
                          Expanded(
                            child: SizedBox(
                              height: double.infinity,
                              width: double.infinity,
                              child: InteractiveViewer(
                                // Interactive viewer can be removed
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Column(
                                    children: List.generate(
                                        controller.myCourseReportData[0]
                                            .attempts.length,
                                        (indexX) => IntrinsicHeight(
                                              child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .stretch,
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Flexible(
                                                      flex: 2,
                                                      child: Container(
                                                        width: double.infinity,
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: AppColors
                                                              .colorPrimarySwatch,
                                                          border: border,
                                                        ),
                                                        child: RotatedBox(
                                                            quarterTurns: -1,
                                                            child: Container(
                                                              height: 80.0,
                                                              width: double
                                                                  .infinity,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: ThemeText
                                                                  .headingThree(
                                                                "Unit ${indexX + 1}",
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                            )),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      flex: 35,
                                                      child: SizedBox(
                                                        width: double.infinity,
                                                        child: Column(
                                                          children:
                                                              List.generate(
                                                                  controller
                                                                      .myCourseReportData[
                                                                          0]
                                                                      .attempts[
                                                                          indexX]
                                                                      .lessons
                                                                      .length,
                                                                  (indexY) =>
                                                                      IntrinsicHeight(
                                                                        child: Row(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.stretch,
                                                                            mainAxisSize: MainAxisSize.max,
                                                                            children: List.generate(5, (indexZ) => cell(indexX, indexY, indexZ, controller.myCourseReportData[0]))),
                                                                      )),
                                                        ),
                                                      ),
                                                    )
                                                  ]),
                                            )),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _getTitleWidget() {
    return [
      _getTitleItemWidget('Unit', 2),
      _getTitleItemWidget('Lesson Information', 14, fit: FlexFit.loose),
      _getTitleItemWidget('Lesson Attempt', 3),
      _getTitleItemWidget('Attempt Date', 4),
      _getTitleItemWidget('Score / Percent', 4),
      _getTitleItemWidget('Comments', 10, fit: FlexFit.loose),
    ];
  }

  Widget _getTitleItemWidget(String label, int flex,
      {FlexFit fit = FlexFit.tight}) {
    return Flexible(
      fit: fit,
      flex: flex,
      child: Container(
        width: double.infinity,
        height: 52,
        alignment: Alignment.center,
        child: Text(label,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: ScreenHelpers.isMobile ? 12 : 14)),
      ),
    );
  }

  Widget cell(int indexX, int indexY, int indexZ,
      StudentReportsDetailsResponse report) {
    var lessonData = report.attempts[indexX].lessons[indexY];
    var lessonQuizData =
        report.getCourseTemplate().courseUnits[indexX].lessons[indexY];
    var quizSectionsArray = report
        .getCourseTemplate()
        .courseUnits[indexX]
        .lessons[indexY]
        .quizzes?[0]
        .sections;
    var unitIdTest =
        int.parse(report.getCourseTemplate().courseUnits[indexX].unitId);
    var lessonIdTest = int.parse(report
        .getCourseTemplate()
        .courseUnits[indexX]
        .lessons[indexY]
        .lessonId);

    return Flexible(
      // flex: fit[indexZ],
      flex: indexZ == 4 ? 2 * fit[indexZ] : fit[indexZ],
      child: indexZ == 0
          ? Container(
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                border: border,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ThemeHelper.verticalSpaceRegular,
                  Container(
<<<<<<< HEAD
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
=======
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
>>>>>>> review
                    decoration: BoxDecoration(
                      color: lessonData.results[0].attDate == null
                          ? AppColors.lightGreyColor.withOpacity(.45)
                          : AppColors.colorAccent,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: ThemeText.caption(
                      "Unit ${indexX + 1}.Lesson ${indexY + 1}",
                      color: AppColors.colorDark,
                    ),
                  ),
                  ThemeHelper.verticalSpaceSmall,
                  ThemeText.caption(
                    lessonQuizData.lessonName,
                    color: AppColors.colorDark,
                  ),
                  ThemeHelper.verticalSpaceTiny,
                  FractionallySizedBox(
                    widthFactor: .9,
                    child: ThemeText.caption(
                      lessonQuizData.lessonDescription,
                      align: TextAlign.center,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ThemeHelper.verticalSpaceRegular,
                ],
              ))
          : Container(
              width: double.infinity,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(3, (index) {
                    String fillValue = "";
                    Color backColor = Colors.transparent;
                    var resultData = lessonData.results[index];
                    Color fontColor = AppColors.textColorGreyDark;
                    String? percentage;
                    if (indexZ == 1) {
                      fillValue = resultData.attemptNo.toString();
                    }
                    if (indexZ == 2) {
                      fillValue = resultData.attDate?.split(" ")[0] ?? "";
                    }
<<<<<<< HEAD
                    if (indexZ == 4) fillValue = "comment";
                    if (indexZ == 3 && resultData.attDate == null) {
                      fillValue = "-";
                    } else if (indexZ == 3) {
                      fillValue = "${resultData.scoredPoints}" "/${lessonQuizData.quizzes?[0].totalWeight ?? resultData.scoredPoints}";
=======
                    if (indexZ == 4) {
                      // Fetch or determine the unitId
                      // Fetch or determine the lessonId
                      var metaData = controller.getMetadataForUnitAndLesson(
                          unitIdTest, lessonIdTest, quizSectionsArray);
                      if (metaData != null && metaData.isNotEmpty) {
                        return Wrap(
                          spacing: 8.0,
                          runSpacing: 4.0,
                          direction: Axis.horizontal,
                          children: metaData.map<Widget>((comment) {
                            var question = comment["Question"];
                            var correctAnswer = comment["Correct Answer"];
                            var studentAnswer = comment["Student's Answer"];
                            return Wrap(
                              spacing: 8.0,
                              runSpacing: 4.0,
                              direction: Axis.horizontal,
                              children: <Widget>[
                                Text(
                                  "Q: $question",
                                  style: const TextStyle(
                                      color: Colors.black, fontSize: 10.5),
                                ),
                                Text(
                                  "A: $correctAnswer",
                                  style: const TextStyle(
                                      color: Colors.green, fontSize: 10.5),
                                ),
                                Text(
                                  "SA: $studentAnswer",
                                  style: const TextStyle(
                                      color: Colors.red, fontSize: 10.5),
                                ),
                              ],
                            );
                          }).toList(),
                        );
                      }
                    }
                    if (indexZ == 3 && resultData.attDate == null) {
                      fillValue = "-";
                    } else if (indexZ == 3) {
                      fillValue = "${resultData.scoredPoints}"
                          "/${lessonQuizData.quizzes?[0].totalWeight ?? resultData.scoredPoints}";
>>>>>>> review
                      percentage =
                          "${(resultData.scoredPoints / int.parse(lessonQuizData.quizzes?[0].totalWeight ?? resultData.scoredPoints.toString()) * 100).toStringAsFixed(2)}%";

                      backColor = (int.parse(
                                  lessonQuizData.quizzes?[0].passWeight ??
                                      "0")) <
                              resultData.scoredPoints
                          ? AppColors.colorPrimaryGreen
                          : AppColors.errorColor;
                      fontColor = AppColors.white.withOpacity(.7);
                    }

                    return Expanded(
                      flex: resultData.attDate != null ? 2 : 1,
                      child: Container(
                          width: double.infinity,
                          decoration:
                              BoxDecoration(border: border, color: backColor),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ThemeText.caption(
                                fillValue,
                                align: TextAlign.center,
                                color: fontColor,
                                fontWeight: FontWeight.w500,
                              ),
                              percentage != null
                                  ? Padding(
                                      padding: const EdgeInsets.only(top: 8.0),
                                      child: ThemeText.caption(
                                        percentage,
                                        align: TextAlign.center,
                                        color: fontColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    )
                                  : Container(),
                            ],
                          )),
                    );
                  }).toList()),
            ),
    );
  }

  DataColumn dataColumnMyCoursesWidget(String headingText) {
    return DataColumn(
      label: Align(
        alignment: Alignment.center,
        child: Text(
          headingText,
          style: ScreenHelpers.isMobile
              ? FontSizer.arialBold14
              : FontSizer.arialBold16,
        ),
      ),
    );
  }

  DataColumn dataColumnWidget(String headingText) {
    return DataColumn(
      label: Text(
        headingText,
        style: TextStyle(
          color: AppColors.tableBlackColor,
          fontWeight: FontWeight.w700,
          fontSize: ScreenHelpers.isMobile ? 15.0.sp : 16.0.sp,
        ),
      ),
    );
  }

  DataCell dataCellWidget(String text,
      {bool isResult = false, bool isLesson = false}) {
    return DataCell(
      isResult
          ? Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: text == '1'
                    ? AppColors.colorPrimaryGreen.withOpacity(0.7)
                    : AppColors.errorColor,
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: Text(
                text == '1' ? 'Pass' : 'Fail',
                style: TextStyle(
                  color:
                      text == '1' ? AppColors.tableBlackColor : AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
<<<<<<< HEAD
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: text == '1'
                    ? AppColors.colorPrimaryGreen.withOpacity(0.7)
                    : AppColors.errorColor,
                borderRadius: BorderRadius.circular(50.0),
              ),
=======
>>>>>>> review
            )
          : Text(
              text,
              style: TextStyle(
                color:
                    isLesson ? AppColors.darkBlue : AppColors.tableBlackColor,
                fontWeight: isLesson ? FontWeight.w700 : FontWeight.w500,
                fontSize: 13.sp,
              ),
            ),
      showEditIcon: false,
      placeholder: false,
    );
  }

  Widget buildDetails1Rows(
      String heading, String subHeading, int processValue, int courseValue) {
    return Padding(
      padding: EdgeInsets.only(bottom: ScreenHelpers.isMobile ? 2 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.remove_red_eye_outlined),
          Expanded(
            flex: ScreenHelpers.isMobile ? 2 : 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ThemeText.headingFour2(
                  heading,
                  color: AppColors.tableBlackColor,
                  fontSize: ScreenHelpers.isMobile ? 10 : 15,
                  fontWeight: FontWeight.w600,
                ),
                ThemeHelper.verticalSpaceTiniest,
                ThemeText.headingFour2(
                  subHeading,
                  color: AppColors.greySmallColor,
                  fontSize: ScreenHelpers.isMobile ? 8 : 13,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
          isMobile
              ? ThemeHelper.horizontalSpaceSmallest
              : ThemeHelper.horizontalSpaceMedium,
          Expanded(
            child: processValue == 0
                ? const Text('-')
                : StepProgressIndicator(
                    totalSteps: 100,
                    currentStep: processValue,
                    size: ScreenHelpers.isMobile ? 5 : 8,
                    padding: 0,
                    selectedColor: AppColors.yellowProgressBarColor,
                    unselectedColor: AppColors.greyProgressBarColor,
                    roundedEdges: const Radius.circular(7),
                  ),
          ),
          isMobile
              ? ThemeHelper.horizontalSpaceSmallest
              : ThemeHelper.horizontalSpaceMedium,
          Expanded(
            child: processValue == 0
                ? const Text('-')
                : StepProgressIndicator(
                    totalSteps: 100,
                    currentStep: courseValue,
                    size: ScreenHelpers.isMobile ? 5 : 8,
                    padding: 0,
                    selectedColor: AppColors.greenProgressBarColor,
                    unselectedColor: AppColors.redProgressBarColor,
                    roundedEdges: const Radius.circular(7),
                  ),
          ),
        ],
      ),
    );
  }

  @override
  String? appBarText() {
    return 'Report Card';
  }

  bool isAppBarWithProfileAndZone() => false;

  @override
  List<Widget>? appBarActions(BuildContext context) {
    return [
      IconButton(
<<<<<<< HEAD
          onPressed: () => controller.logout(context), icon: const Icon(Icons.logout))
=======
          onPressed: () => controller.logout(context),
          icon: const Icon(Icons.logout))
>>>>>>> review
    ];
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
