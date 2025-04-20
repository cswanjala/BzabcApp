import 'dart:math';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/choose_unit/widget/choose_unit_slider_top.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/course_cover_and_progress_view.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_container.dart';
import 'package:bzabcflutter/app/modules/lesson_screen/controllers/lesson_screen_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LessonScreen extends BaseView<LessonScreenController> {
  LessonScreen({super.key});

  EdgeInsets get safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget body(BuildContext context) {
    return KidsDashboardContainer(
        user: controller.user,
        onAction: (action) => {controller.handleAction(action)},
        headerContainerWithMaxSize: (size) => _headerContainer(size),
        bodyContainerWithMaxSize: (size) => _bodyContainer(context, size));
  }

  Widget _headerContainer(Size maxSize) {
    const double courseAndProgressAspect = 53 / 100;
    final courseAndProgressWidth = maxSize.height * courseAndProgressAspect;
    final coverPaddingTop = maxSize.height * 0.07;
    final coverPaddingLeft = 3.3.h;
    const paddingRight = 10.0;

    return Container(
      height: maxSize.height,
      width: maxSize.width,
      padding: EdgeInsets.only(left: coverPaddingLeft, right: paddingRight),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(top: coverPaddingTop),
            child: FCourseCoverAndProgressView(
                maxSize: Size(
                    courseAndProgressWidth, maxSize.height - coverPaddingTop),
                barHeight: maxSize.height * 0.15,
                showCoverBorder: false,
                classroom: controller.classroom),
          ),
          _unitsContainer(
            Size(
                maxSize.width -
                    courseAndProgressWidth -
                    coverPaddingLeft -
                    paddingRight,
                maxSize.height),
          ),
        ],
      ),
    );
  }

  Widget _bodyContainer(BuildContext context, Size maxSize) {
    final topMargin = ScreenHelpers.isMobile ? 3.3.h : 1.5.h;
    final leftMargin = ScreenHelpers.isMobile ? 3.3.h : 0.0;

    final Size collectionSize =
        Size(maxSize.width - leftMargin, maxSize.height);

    return Container(
        decoration: BoxDecoration(
          color: AppColors.blueDark,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(ScreenHelpers.isMobile ? 1.2.w : 0.0)),
        ),
        margin: EdgeInsets.only(top: topMargin, left: leftMargin),
        width: collectionSize.width,
        height: collectionSize.height,
        alignment: Alignment.center,
        child: _lessonInfoView(
            Size(maxSize.width - leftMargin, maxSize.height - topMargin),
            controller.unit,
            controller.lesson));
  }

  Widget _unitsContainer(Size maxSize) {
    final unitIndex = controller.chooseUnitController.unitIndex.value;

    return Column(
      children: [
        SizedBox(
          height: maxSize.height * (ScreenHelpers.isMobile ? 0.25 : 0.15),
        ),
        SizedBox(
          width: maxSize.width,
          height: maxSize.height * 0.45,
          child: ChooseUnitSliderTop(
            classroom: controller.classroom,
            selectedIndex: controller.chooseUnitController.unitIndex.value,
            unitChanged: (index) {
              if (controller.chooseUnitController.unitIndex.value != index) {
                controller.chooseUnitController.unitIndex.value = index;
              }
              Get.back();
            },
          ),
        ),
        _unitInfoView(
            controller.classroom.getCourseTemplate().courseUnits[unitIndex],
            unitIndex),
      ],
    );
  }

  Widget _lessonInfoView(Size maxSize, Unit unit, Lesson lesson) {
    final rightPadding = max(safeAreaInsets.right, 20.0);
    final double rowItemWidth = (maxSize.width - rightPadding) / 2;
    final coverSectionSize =
        Size(rowItemWidth * (ScreenHelpers.isMobile ? 1.2 : 1), maxSize.height);
    final textsSectionSize =
        Size(rowItemWidth * (ScreenHelpers.isMobile ? 0.8 : 1), maxSize.height);

    return Container(
      padding: EdgeInsets.only(right: rightPadding),
      child: Row(
        children: [
          _lessonInfoCoverView(coverSectionSize, lesson),
          _lessonInfoTextsAndControlsView(textsSectionSize, unit, lesson),
        ],
      ),
    );
  }

  Widget _lessonInfoCoverView(Size maxSize, Lesson lesson) {
    final imageUrl = lesson.lessonImage != ""
        ? controller.classroom
            .getCourseTemplate()
            .urlForImage(lesson.lessonImage)
        : controller.classroom.courseImage;

    const imageAspect = 225 / 145;
    final topPadding = maxSize.height * (ScreenHelpers.isMobile ? 0.19 : 0.2);
    final bottomPadding =
        maxSize.height * (ScreenHelpers.isMobile ? 0.12 : 0.2);
    final imageHeight = maxSize.height - topPadding - bottomPadding;
    final imageWidth = imageHeight * imageAspect;
    final leftMargin = (maxSize.width - imageWidth) * 0.6;
    final rightMargin = maxSize.width - imageWidth - leftMargin;

    return Container(
      width: maxSize.width,
      height: maxSize.height,
      padding: EdgeInsets.only(
          left: leftMargin,
          top: topPadding,
          right: rightMargin,
          bottom: bottomPadding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2.h),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }

  Widget _lessonInfoTextsAndControlsView(
      Size maxSize, Unit unit, Lesson lesson) {
    final topPadding = maxSize.height * (ScreenHelpers.isMobile ? 0.19 : 0.2);
    final bottomPadding =
        maxSize.height * (ScreenHelpers.isMobile ? 0.12 : 0.2);
    return Container(
      width: maxSize.width,
      height: maxSize.height,
      margin: EdgeInsets.only(left: 0, top: topPadding, bottom: bottomPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              ThemeText.body(
                'Unit ${controller.classroom.getCourseTemplate().courseUnits.indexWhere((unitElement) => unitElement.unitId == unit.unitId) + 1} Lesson ${unit.lessons.indexWhere((lessonElement) => lessonElement.lessonId == lesson.lessonId) + 1}:',
                color: Colors.white,
                fontSize: ScreenHelpers.isMobile ? 12 : 18,
                fontWeight: FontWeight.w600,
              ),
              ScreenHelpers.isMobile
                  ? SizedBox(
                      height: 0.9.h,
                    )
                  : ThemeHelper.verticalSpaceRegular,
              ThemeText.headingOne(
                lesson.lessonName,
                color: Colors.white,
                fontSize: ScreenHelpers.isMobile ? 17 : 27,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          Text(
            lesson.lessonDescription,
            style: TextStyle(
              color: Colors.white,
              fontSize: ScreenHelpers.isMobile ? 10 : 14,
              fontWeight: FontWeight.w500,
              fontFamily: 'Arial',
            ),
            maxLines: ScreenHelpers.isMobile ? 7 : 10,
            overflow: TextOverflow.ellipsis,
          ),
          _lessonInfoButtons(maxSize.width, unit, lesson),
        ],
      ),
    );
  }

  Widget _lessonInfoButtons(double maxWidth, Unit unit, Lesson lesson) {
    return SizedBox(
      width: maxWidth * (ScreenHelpers.isMobile ? 0.75 : 0.6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              Get.back();
            },
            child: Container(
              height: ScreenHelpers.isMobile ? 40 : 65,
              width: ScreenHelpers.isMobile ? 40 : 65,
              decoration: BoxDecoration(
                border: Border.all(
                    width: ScreenHelpers.isMobile ? 2 : 3,
                    color: AppColors.redBorderColor),
                color: AppColors.messagingRedColor,
                borderRadius: const BorderRadius.all(Radius.circular(50)),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.imageBoxshadowColor,
                    offset: Offset(0, 3),
                    blurRadius: 6.0,
                    spreadRadius: 6.0,
                  ),
                ],
              ),
              child: Icon(
                Icons.stop,
                color: Colors.white,
                size: ScreenHelpers.isMobile ? 23 : 32,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              if (lesson.presentation != null) {
                Get.toNamed(Routes.movie, arguments: {
                  "presentation": lesson.presentation,
                  "classroom": controller.classroom,
                  "lesson": lesson,
                  "unit": unit,
                });
              } else {
                Get.toNamed(Routes.question, arguments: {
                  "lesson": lesson,
                  "unit": unit,
                  "classroom": controller.classroom
                });
              }
            },
            child: Container(
              height: ScreenHelpers.isMobile ? 40 : 65,
              width: ScreenHelpers.isMobile ? 40 : 65,
              decoration: BoxDecoration(
                border: Border.all(
                    width: ScreenHelpers.isMobile ? 2 : 3,
                    color: AppColors.greenBorderColor),
                color: ThemeColor.greenColor,
                borderRadius: const BorderRadius.all(Radius.circular(50)),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.imageBoxshadowColor,
                    offset: Offset(0, 3),
                    blurRadius: 6.0,
                    spreadRadius: 6.0,
                  ),
                ],
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: ScreenHelpers.isMobile ? 23 : 32,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _unitInfoView(Unit unit, int index) {
    return Container(
<<<<<<< HEAD
      padding: const EdgeInsets.symmetric(horizontal: 20),
=======
      padding: const EdgeInsets.symmetric(horizontal: 15),
>>>>>>> review
      child: Container(
        padding: const EdgeInsets.only(top: 4),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ThemeText.headingOne(
              'Unit ${index + 1}: ' + unit.unitName,
              color: Colors.white,
              fontSize: ScreenHelpers.isMobile ? 10 : 30,
              fontWeight: FontWeight.w700,
              maxLines: 2,
            ),
            SizedBox(height: ScreenHelpers.isMobile ? 6 : 12),
            Text(
              unit.unitDescription,
              style: TextStyle(
                color: Colors.white,
                fontSize: ScreenHelpers.isMobile ? 12 : 16,
                fontWeight: FontWeight.normal,
                height: 1.2,
                fontFamily: 'Arial',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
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
}
