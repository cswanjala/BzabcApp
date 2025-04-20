import 'dart:math';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/lessons_tab.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/choose_unit/controllers/choose_unit_controller.dart';
import 'package:bzabcflutter/app/modules/choose_unit/widget/choose_unit_slider_top.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/course_cover_and_progress_view.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class ChooseUnit extends BaseView<ChooseUnitController> {
  ChooseUnit({super.key});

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
          Obx(
            () => _unitsContainer(Size(
                maxSize.width -
                    courseAndProgressWidth -
                    coverPaddingLeft -
                    paddingRight,
                maxSize.height)),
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
      child: Obx(() => _lessonsContainer()),
    );
  }

  Widget _unitsContainer(Size maxSize) {
    final unitIndex = controller.unitIndex.value;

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
            selectedIndex: unitIndex,
            unitChanged: (index) {
              controller.unitIndex.value = index;
            },
          ),
        ),
        _unitInfoView(
            controller.classroom.getCourseTemplate().courseUnits[unitIndex],
            unitIndex),
      ],
    );
  }

  Widget _lessonsContainer() {
    const double lessonAspect = 120 / 104;
    final unit = controller.classroom
        .getCourseTemplate()
        .courseUnits[controller.unitIndex.value];
    final greedPadding = ScreenHelpers.isMobile ? 2.5.h : 4.h;

    return GridView.count(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.only(
          left: greedPadding,
          top: greedPadding * 1.4,
          right: max(greedPadding, safeAreaInsets.right),
          bottom: max(greedPadding, safeAreaInsets.bottom)),
      crossAxisCount: 3,
      childAspectRatio: lessonAspect,
      crossAxisSpacing: ScreenHelpers.isMobile ? 0.8.h : 2.0.h,
      mainAxisSpacing: ScreenHelpers.isMobile ? 4.0.h : 4.07.h,
      children: List.generate(unit.lessons.length, (index) {
        return _lessonView(unit, index);
      }),
    );
  }

  Widget _lessonView(Unit unit, int index) {
    final lesson = unit.lessons[index];
    final imageUrl = lesson.lessonImage.isNotEmpty
        ? controller.classroom
            .getCourseTemplate()
            .urlForImage(lesson.lessonImage)
        : controller.classroom.courseImage;

    return LessonsTab(
      false,
      '',
      false,
      () {
        Get.toNamed(Routes.lessonScreen, arguments: {
          "classroom": controller.classroom,
          "unit": unit,
          "lesson": lesson
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 40,
            decoration: const BoxDecoration(
                color: ThemeColor.blueLotusColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 10),
              child: Row(
                children: [
                  ThemeText.headingOne(
                    '${index + 1}',
                    color: Colors.white,
                    fontSize: ScreenHelpers.isMobile ? 16 : 24,
                    fontWeight: FontWeight.w900,
                  ),
                  ThemeHelper.emptyExpanded(), ...List<Widget>.generate(
                    3,
                    (int index) => Obx(
                          () => Container(
                            height: 24,
                            width: 24,
                            margin: const EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: controller.attemptStatusColor(
                                    lesson.lessonId, index),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(.5),
                                    offset: const Offset(0, 0),
                                    blurRadius: 10,
                                  )
                                ]),
                          ),
<<<<<<< HEAD
                        )).toList()
=======
                        ))
>>>>>>> review
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20))),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _unitInfoView(Unit unit, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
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
                fontSize: ScreenHelpers.isMobile ? 9 : 16,
                fontWeight: FontWeight.normal,
                height: 1.2,
                fontFamily: 'Arial',
              ),
              maxLines: 15,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool resizeToAvoidBottomInset() {
<<<<<<< HEAD
    // 
=======
    // : implement resizeToAvoidBottomInset
>>>>>>> review
    return true;
  }

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return false;
  }
}
