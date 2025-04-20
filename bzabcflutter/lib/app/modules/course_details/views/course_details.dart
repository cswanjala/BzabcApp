import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/course_details/controllers/course_details_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/course_cover_and_progress_view.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_container_horizontal_flow.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class CourseDetails extends BaseView<CourseDetailsController> {
  CourseDetails({super.key});

  @override
  Widget body(BuildContext context) {
    return KidsDashboardContainerHorizontalFlow(
        user: controller.user,
        onAction: (action) => {controller.handleAction(action)},
        bodyContainerWithMaxSize: (size) => _bodyContainer(context, size));
  }

  Widget _bodyContainer(BuildContext context, Size maxSize) {
    const topMargin = 0.0;
    final leftMargin = ScreenHelpers.isMobile ? 3.3.h : 0.0;
    final Size contentSize = Size(maxSize.width - leftMargin, maxSize.height);
    final topPadding = ScreenHelpers.isMobile ? 7.0.h : 1.5.h;
    final bottomPadding = ScreenHelpers.isMobile ? 8.0.h : 3.h;
    const hPadding = 0.0;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.blueDark,
      ),
      width: contentSize.width,
      height: contentSize.height,
      margin: EdgeInsets.only(top: topMargin, left: leftMargin),
      padding: EdgeInsets.only(
          top: topPadding, right: hPadding, bottom: bottomPadding),
      child: _courseDetails(),
    );
  }

  Widget _courseDetails() {
    return Row(
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.loose,
            alignment: Alignment.bottomRight,
            children: [
              Container(
                padding: EdgeInsets.only(
                    top: ScreenHelpers.isMobile ? 1.4.h : 13.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 10.h),
                    FCourseCoverAndProgressView(
                        maxSize: ScreenHelpers.isMobile
                            ? Size(44.h, 77.h)
                            : Size(30.h, 52.h),
                        barHeight: ScreenHelpers.isMobile ? 11.5.h : 7.0.h,
                        showCoverBorder: true,
                        classroom: controller.classroom),
                    SizedBox(width: 7.h),
                    Expanded(
                      child: Container(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ThemeText.headingOne(
                              controller.classroom
                                  .getCourseTemplate()
                                  .courseName,
                              color: Colors.white,
                              fontSize: ScreenHelpers.isMobile ? 19 : 26,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(
                                height: ScreenHelpers.isMobile ? 3 : 8),
                            ThemeText.body(
                              'Level 1',
                              color: Colors.white,
                              fontSize: ScreenHelpers.isMobile ? 17 : 19,
                              fontWeight: FontWeight.normal,
                            ),
                            SizedBox(
                                height: ScreenHelpers.isMobile ? 10 : 20),
                            Flexible(
                              child: Container(
                                margin: const EdgeInsets.only(right: 30),
                                child: Text(
                                  controller.classroom
                                      .getCourseTemplate()
                                      .courseDescription,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
<<<<<<< HEAD
                                        ScreenHelpers.isMobile ? 13 : 22,
=======
                                    ScreenHelpers.isMobile ? 13 : 22,
>>>>>>> review
                                    fontWeight: FontWeight.normal,
                                    height: 1.2,
                                    fontFamily: 'Arial',
                                  ),
                                  softWrap: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: ScreenHelpers.isMobile ? 19.h : 10.h,
                bottom: 6.h,
                child: InkWell(
                  onTap: () {
<<<<<<< HEAD
                    Get.toNamed(Routes.chooseUnit,
=======
                    Get.toNamed(Routes.ChooseUnit,
>>>>>>> review
                        arguments: {'classroom': controller.classroom});
                  },
                  child: Container(
                    padding: const EdgeInsets.all(0),
                    height: ScreenHelpers.isMobile ? 15.5.h : 92,
                    width: ScreenHelpers.isMobile ? 15.5.h : 92,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          ThemeColor.greenColor,
                          ThemeColor.yellowGradientColor
                        ],
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                      boxShadow: [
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
                      size: ScreenHelpers.isMobile ? 30 : 60,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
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
