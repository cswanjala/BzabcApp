import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class CourseProgressView extends StatelessWidget {
  const CourseProgressView(
<<<<<<< HEAD
      {Key? key, required this.maxWidth, required this.courseStatus})
      : super(key: key);
=======
      {super.key, required this.maxWidth, required this.courseStatus});
>>>>>>> review

  final CourseStatus courseStatus;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: maxWidth,
      child: reportIconProgress(
        borderColor: AppColors.greenDark,
        backgroundColor: AppColors.white,
        onTaps: () {},
        iconHeight: ScreenHelpers.isMobile ? 5.797.h : 3.1993.h,
        iconWidth: ScreenHelpers.isMobile ? 5.797.h : 3.1993.h,
        icon: RiveAnimation.asset(
          'assets/rive/icons/reports_icon_admin.riv',
          fit: BoxFit.fill,
          onInit: (Artboard artboard) {
            final reportsCtrl = StateMachineController.fromArtboard(
                artboard, 'state_machine_Dashreports');
            artboard.addController(reportsCtrl!);
            // Get a reference to the "bump" state machine input
            final reportTrigger =
                reportsCtrl.findInput<bool>('trigger_icon') as SMITrigger;
            reportTrigger.fire();
          },
        ),
        widgetRadius: ScreenHelpers.isMobile ? 7.6.hMob : 8.hTab,
        content: _reportDataBody(courseStatus),
      ),
    );
  }

  Widget reportIconProgress(
      {Widget? icon,
      Widget? content,
      VoidCallback? onTaps,
      Color? backgroundColor,
      Color? borderColor,
      double? iconHeight,
      double? iconWidth,
      double? widgetRadius}) {
    return GestureDetector(
      onTap: onTaps,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          border: Border.all(
              color: borderColor ?? backgroundColor ?? Colors.transparent,
              width: 1),
          borderRadius: BorderRadius.all(
            Radius.circular(
              widgetRadius ?? (ScreenHelpers.isMobile ? 5.hMob : 8.hTab),
            ),
          ),
        ),
        width: 20.h,
        height: iconHeight ?? 5.5.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            SizedBox(
              height: iconHeight ?? 5.h,
              width: iconWidth ?? 5.h,
              child: icon!,
            ),
            // SizedBox(width: _riveIconHeight /6),
            Expanded(child: content!)
          ],
        ),
      ),
    );
  }

  Widget _reportDataBody(CourseStatus status) {
    double completedProgress = 0.0;
    double inProgress = 0.0;
    double notStarted = 0.0;
    int averageGrade = 0;

    if (status.progress.isNotEmpty) {
      completedProgress = status.progress[0];
    }
    if (status.progress.length > 1) {
      inProgress = status.progress[1];
    }
    if (status.progress.length > 2) {
      notStarted = status.progress[2];
    }
    averageGrade = status.avgPerformance;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: ScreenHelpers.isMobile ? 5.h / 5 : 5.h / 10,
        horizontal: 5.h / 5,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          bodyStepProgressIndicatorWidget(
            completedProgress,
            inProgress,
            notStarted,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.progressOrange,
          ),
          bodyStepProgressIndicatorWidget(
            averageGrade,
            averageGrade == 0 ? 0 : (100 - averageGrade),
            averageGrade == 0 ? 100 : 0,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.errorColor,
          ),
        ],
      ),
    );
  }

  Widget bodyStepProgressIndicatorWidget(value1, value2, value3,
      {Color color1 = AppColors.greenProgressBarColor,
      Color color2 = AppColors.yellowProgressBarColor,
      Color color3 = AppColors.greyProgressBarColor}) {
    if (value1 == null || value2 == null || value3 == null) {
      return Container();
    }
    return Container(
      width: ScreenHelpers.isMobile ? 45 : 80,
      height: ScreenHelpers.isMobile ? 1.0.h : 5.0.h / 10,
      decoration: BoxDecoration(
        color: color3,
      ),
      child: ClipRRect(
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
}

class FCourseProgressView extends StatelessWidget {
  const FCourseProgressView(
<<<<<<< HEAD
      {Key? key, required this.maxSize, required this.courseStatus})
      : super(key: key);
=======
      {super.key, required this.maxSize, required this.courseStatus});
>>>>>>> review

  final CourseStatus courseStatus;
  final Size maxSize;

  @override
  Widget build(BuildContext context) {
    const double borderWidth = 1.0;
    final progressWidth = maxSize.width - maxSize.height - 2 * borderWidth;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.greenDark, width: borderWidth),
        borderRadius: BorderRadius.all(
          Radius.circular(maxSize.height * 0.3),
        ),
      ),
      width: maxSize.width,
      height: maxSize.height,
      child: Row(
        children: [
          reportIcon(maxSize.height),
          _reportDataBody(Size(progressWidth, maxSize.height), courseStatus)
        ],
      ),
    );
  }

  Widget reportIcon(double height) {
    return SizedBox(
      width: height,
      height: height,
      child: RiveAnimation.asset(
        'assets/rive/icons/reports_icon_admin.riv',
        fit: BoxFit.fill,
        onInit: (Artboard artboard) {
          final reportsCtrl = StateMachineController.fromArtboard(
              artboard, 'state_machine_Dashreports');
          artboard.addController(reportsCtrl!);
          // Get a reference to the "bump" state machine input
          final reportTrigger =
              reportsCtrl.findInput<bool>('trigger_icon') as SMITrigger;
          reportTrigger.fire();
        },
      ),
    );
  }

  Widget _reportDataBody(Size maxSize, CourseStatus status) {
    double completedProgress = 0.0;
    double inProgress = 0.0;
    double notStarted = 0.0;
    int averageGrade = 0;

    if (status.progress.isNotEmpty) {
      completedProgress = status.progress[0];
    }
    if (status.progress.length > 1) {
      inProgress = status.progress[1];
    }
    if (status.progress.length > 2) {
      notStarted = status.progress[2];
    }
    averageGrade = status.avgPerformance;

    final progressBarHeight = maxSize.height * 0.17;

    return Container(
      height: maxSize.height,
      width: maxSize.width,
      padding: EdgeInsets.symmetric(
        vertical: maxSize.height * 0.2,
        horizontal: maxSize.height * 0.3,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          bodyStepProgressIndicatorWidget(
            Size(maxSize.width, progressBarHeight),
            completedProgress,
            inProgress,
            notStarted,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.progressOrange,
          ),
          bodyStepProgressIndicatorWidget(
            Size(maxSize.width, progressBarHeight),
            averageGrade,
            averageGrade == 0 ? 0 : (100 - averageGrade),
            averageGrade == 0 ? 100 : 0,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.errorColor,
          ),
        ],
      ),
    );
  }

  Widget bodyStepProgressIndicatorWidget(Size maxSize, value1, value2, value3,
      {Color color1 = AppColors.greenProgressBarColor,
      Color color2 = AppColors.yellowProgressBarColor,
      Color color3 = AppColors.greyProgressBarColor}) {
    if (value1 == null || value2 == null || value3 == null) {
      return Container();
    }

    return Container(
      width: maxSize.width,
      height: maxSize.height,
      decoration: BoxDecoration(
        color: color3,
      ),
      child: ClipRRect(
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
}
