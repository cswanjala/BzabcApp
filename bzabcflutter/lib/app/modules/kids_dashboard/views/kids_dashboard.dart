import 'dart:math';

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class KidsDashboard extends BaseView<KidsDashboardController> {
  final fmtValue = NumberFormat("#,##0", "en_US");

  KidsDashboard({super.key});

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return false;
  }

  EdgeInsets get _safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);

    Future.delayed(
      const Duration(milliseconds: 300),
    ).then((value) {
      if (controller.isFirstTime.value) {
        showDialog<void>(
            context: context,
            barrierDismissible: true, // user must tap button!
            builder: (BuildContext context) {
              //POP UP HERE
              return AlertDialog(
                  title: Text('You will be taken to your first lesson',
                      style: ThemeStyle.heading3Style),
                  actions: <Widget>[
                    TextButton(
                      child: const Text('Okay'),
                      onPressed: () {
                        controller.kidOnBoardingCheckOff();
                        Future.delayed(
                          const Duration(milliseconds: 300),
                        ).then((value) {
                          controller.moveToLessonScreen();
                        });

                        Navigator.pop(context);
                      },
                    ),
                  ]);
            });
      }
    });

    return KidsDashboardContainer(
        user: controller.childProfile(),
        onAction: (action) => {controller.handleAction(action)},
        headerContainerWithMaxSize: (size) => _headerContainer(size),
        bodyContainerWithMaxSize: (size) => _bodyContainer(size));
  }

  Widget _headerContainer(Size maxSize) {
    final safeAreaRight = _safeAreaInsets.right;
    final minRightPadding = ScreenHelpers.isMobile ? 3.5.h : 3.9.h;
    final rightPadding = max(safeAreaRight, minRightPadding);

    final spaceBetween = ScreenHelpers.isMobile ? 3.9.h : 2.4.h;
    final leftPadding = ScreenHelpers.isMobile ? 2.8.h : spaceBetween;

    final contentPadding =
        EdgeInsets.only(left: leftPadding, right: rightPadding);
    final contentWidth = maxSize.width -
        contentPadding.left -
        contentPadding.right -
        2 * spaceBetween;

    final videoSectionWidth = ScreenHelpers.isMobile
        ? ScreenHelpers.isSmallMobile
            ? contentWidth * 0.22
            : contentWidth * 0.29
        : contentWidth * 0.29;

    return Container(
      width: maxSize.width,
      padding: contentPadding,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _videoSection(videoSectionWidth),
            _gamesSection(videoSectionWidth),
            _assignmentsSection(contentWidth - 2 * videoSectionWidth),
          ]),
    );
  }

  Widget _bodyContainer(Size maxSize) {
    final safeAreaRight = _safeAreaInsets.right;
    final minRightPadding = ScreenHelpers.isMobile ? 3.5.h : 4.0.h;
    final rightPadding = max(safeAreaRight, minRightPadding);
    final spaceBetween = ScreenHelpers.isMobile ? 2.8.h : 7.5.h;
    EdgeInsets contentPadding;
    if (ScreenHelpers.isMobile) {
      contentPadding = EdgeInsets.only(
          left: 2.8.h, top: 3.2.h, right: rightPadding, bottom: 3.7.h);
    } else {
      contentPadding = EdgeInsets.only(
          left: rightPadding,
          top: ScreenHelpers.isMobile ? 3.2.h : 1.3.h,
          right: rightPadding);
    }

    final contentWidth = maxSize.width -
        spaceBetween -
        contentPadding.left -
        contentPadding.right;
    final contentHeight =
        maxSize.height - contentPadding.top - contentPadding.bottom;
    final myCoursesWidth = contentWidth * (ScreenHelpers.isMobile ? 0.6 : 0.5);
    final myTreassureWidth = contentWidth - myCoursesWidth;
    final myCoursesSize = Size(myCoursesWidth, contentHeight);
    final myTreasureSize = Size(myTreassureWidth, contentHeight);

    return Container(
      width: maxSize.width,
      padding: contentPadding,
      color: AppColors.appBarColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [_myCourses(myCoursesSize), _myTreasure(myTreasureSize)],
      ),
    );
  }

  Widget _videoSection(double width) {
    return SizedBox(
      width: width,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(
              top: 3.899.h,
            ),
            padding: EdgeInsets.only(
              top: ScreenHelpers.isMobile ? 10.55.h : 6.45.h,
              left: ScreenHelpers.isMobile ? 4.0.h : 2.38.h,
              right: ScreenHelpers.isMobile ? 4.0.h : 2.38.h,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFCECDF0),
              borderRadius: BorderRadius.all(
                Radius.circular(3.45.h),
              ),
              border: Border.all(
                width: 0.805.h,
                style: BorderStyle.solid,
                color: const Color(0xFF3936F5),
              ),
            ),
            child: GestureDetector(
              onTap: () => {
                controller.showErrorMessage(
                    'You need to finish your home work, then you can watch videos!')
              },
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: ScreenHelpers.isSmallMobile ? 1 : 2,
                  crossAxisSpacing: ScreenHelpers.isMobile
                      ? ScreenHelpers.isSmallMobile
                          ? 0
                          : 10
                      : 0.8789.w,
                  mainAxisSpacing: ScreenHelpers.isMobile ? 10 : 0.8789.w,
                  childAspectRatio: 1.7575,
                ),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: controller.tvImages.length,
                itemBuilder: (_, index) {
                  return Image.asset(
                      'assets/images/learners_thumb/${controller.tvImages[index]}');
                },
              ),
            ),
          ),
          Container(
            height: 4.71.h,
            margin: EdgeInsets.only(top: 3.899.h),
            decoration: BoxDecoration(
              color: const Color(0xFF3936F5),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(3.45.h),
                topLeft: Radius.circular(3.45.h),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 0.88.h),
              child: ScreenHelpers.isSmallMobile
                  ? Container()
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'TV',
                          style: TextStyle(
                            fontSize: 15.5.sp,
                            fontFamily: 'ComicNeue',
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 2.49.h),
                          child: Image.asset('assets/icons/expand_icon.png'),
                        ),
                      ],
                    ),
            ),
          ),
          Positioned(
            height: ScreenHelpers.isMobile ? 16.8.h : 12.6.h,
            top: 0,
            left: 1.82.h,
            child: Container(
              width: ScreenHelpers.isMobile ? 20.82.h : 14.41.h,
              height: ScreenHelpers.isMobile ? 12.22.h : 7.17.h,
              alignment: Alignment.center,
              child: const RiveAnimation.asset(
                'assets/rive/icons/bzabc_tv.riv',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gamesSection(double width) {
    return SizedBox(
      width: width,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(
              top: 3.899.h,
            ),
            padding: EdgeInsets.only(
              top: ScreenHelpers.isMobile ? 10.55.h : 6.45.h,
              left: ScreenHelpers.isMobile ? 4.0.h : 2.38.h,
              right: ScreenHelpers.isMobile ? 4.0.h : 2.38.h,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE1DCC4),
              borderRadius: BorderRadius.all(
                Radius.circular(3.45.h),
              ),
              border: Border.all(
                width: 0.805.h,
                style: BorderStyle.solid,
                color: const Color(0xFFF5D336),
              ),
            ),
            child: GestureDetector(
              onTap: () => {
                controller.showErrorMessage(
                    'You need to finish your home work, then you can play games!')
              },
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: ScreenHelpers.isSmallMobile ? 1 : 2,
                  crossAxisSpacing: ScreenHelpers.isSmallMobile ? 0 : 10,
                  mainAxisSpacing: ScreenHelpers.isMobile ? 10 : 0.8789.w,
                  childAspectRatio: 1.7575,
                ),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: controller.tvImages.length,
                itemBuilder: (_, index) {
                  return Image.asset(
                      'assets/images/learners_thumb/${controller.gamesImages[index]}');
                },
              ),
            ),
          ),
          Container(
            height: 5.71.h,
            margin: EdgeInsets.only(top: 3.899.h),
            decoration: BoxDecoration(
              color: const Color(0xFFF5D336),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(3.45.h),
                topLeft: Radius.circular(3.45.h),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 0.88.h),
              child: ScreenHelpers.isSmallMobile
                  ? Container()
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Games',
                          style: TextStyle(
                            fontSize: 15.5.sp,
                            fontFamily: 'ComicNeue',
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 2.49.h),
                          child: Image.asset(
                            'assets/icons/expand_icon.png',
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          Positioned(
            height: ScreenHelpers.isMobile ? 16.8.h : 12.6.h,
            top: 0,
            left: 1.82.h,
            child: Transform.rotate(
              angle: 50,
              child: SizedBox(
                width: ScreenHelpers.isMobile ? 20.82.h : 14.41.h,
                height: ScreenHelpers.isMobile ? 12.22.h : 7.17.h,
                child: RiveAnimation.asset(
                  'assets/rive/icons/bzabc_game.riv',
                  fit: BoxFit.contain,
                  onInit: (Artboard artboard) {
                    final gameCtrl = StateMachineController.fromArtboard(
                        artboard, 'stateMachine_Game');
                    artboard.addController(gameCtrl!);
                    // Get a reference to the "bump" state machine input
                    final gameTrigger =
                        gameCtrl.findInput<bool>('trigger_icon') as SMITrigger;
                    gameTrigger.fire();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _assignmentsSection(double width) {
    return SizedBox(
      width: width,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(
              top: 3.899.h,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE6E6E6),
              borderRadius: BorderRadius.all(
                Radius.circular(3.45.h),
              ),
              border: Border.all(
                width: 0.805.h,
                style: BorderStyle.solid,
                color: const Color(0xFF31B566),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(5, 7.0.h, 5, 5),
              child: Obx(() => _assignmentsContent(controller.assignments)),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 3.899.h),
            height: 5.71.h,
            decoration: BoxDecoration(
              color: const Color(0xFF31B566),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(3.45.h),
                topLeft: Radius.circular(3.45.h),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 0.88.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2.49.h),
                    child: Text(
                      'Assignments',
                      style: TextStyle(
                        fontSize: 15.5.sp,
                        fontFamily: 'ComicNeue',
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            height: 10.66.h,
            top: 1.h,
            right: 2.22.h,
            child: Container(
              width: 12.05.h,
              padding: EdgeInsets.all(0.885.h),
              decoration: BoxDecoration(
                color: const Color(0xFF31B566),
                borderRadius: BorderRadius.all(
                  Radius.circular(1.h),
                ),
              ),
              child: RiveAnimation.asset(
                'assets/rive/icons/dashboard_assignments_icon.riv',
                fit: BoxFit.contain,
                onInit: (Artboard artboard) {
                  final assignmentCtrl = StateMachineController.fromArtboard(
                      artboard, 'stateMachine_Dashboard_assign');
                  artboard.addController(assignmentCtrl!);
                  // Get a reference to the "bump" state machine input
                  final assignMentTrigger = assignmentCtrl
                      .findInput<bool>('trigger_icon') as SMITrigger;
                  assignMentTrigger.fire();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _myCourses(Size size) {
    final screenAR = Get.width / Get.height;
    double myCoursesAR = ScreenHelpers.isMobile ? 1.9 : 0.56;
    double myCoursesCrossSpacing = ((8.2689.w * screenAR) / 1.333984375);
    double myCoursesMainSpacing = ((1.44.h * screenAR) / 1.333984375);

    return SizedBox(
      width: size.width,
      height: size.height,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: 2.h,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFA3D8BF),
                borderRadius: BorderRadius.all(
                  Radius.circular(4.83.h),
                ),
                border: Border.all(
                  width: 0.805.h,
                  style: BorderStyle.solid,
                  color: const Color(0xFF41686F),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    height: 9.35.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF41686F),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(3.45.h),
                        topLeft: Radius.circular(3.45.h),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        reportStepProgressHead(
                          borderColor: AppColors.greenDark,
                          backgroundColor: AppColors.white,
                          onTaps: () {},
                          widgetRadius:
                              ScreenHelpers.isMobile ? 7.hMob : 10.hTab,
                          content: Obx(
                            () => _reportData(),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            right: 3.22.h,
                          ),
                          child: Text(
                            'My Courses',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontFamily: 'ComicNeue',
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(4.45.h),
                        bottomLeft: Radius.circular(4.45.h),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: ScreenHelpers.isMobile ? 0.65.h : 2.477.w,
                          right: ScreenHelpers.isMobile ? 0 : 2.477.w,
                          top: ScreenHelpers.isMobile ? 0 : 1.44.h,
                          bottom: ScreenHelpers.isMobile ? 0 : 1.44.h,
                        ),
                        child: Obx(
                          () => GridView.count(
                            scrollDirection: ScreenHelpers.isMobile
                                ? Axis.horizontal
                                : Axis.vertical,
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            padding: ScreenHelpers.isMobile
                                ? EdgeInsets.symmetric(horizontal: 4.45.h)
                                : EdgeInsets.zero,
                            crossAxisCount: ScreenHelpers.isMobile ? 1 : 3,
                            childAspectRatio: myCoursesAR,
                            crossAxisSpacing: ScreenHelpers.isMobile
                                ? 1
                                : myCoursesCrossSpacing,
                            mainAxisSpacing: ScreenHelpers.isMobile
                                ? 4.07.h
                                : myCoursesMainSpacing,
                            children: List.generate(
                                controller.classrooms.isEmpty
                                    ? ScreenHelpers.isMobile
                                        ? 3
                                        : 6
                                    : controller.classrooms.length, (index) {
                              return _myCoursesItemView(index);
                            }),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            height: 13.75.h,
            top: 0,
            left: 0.22.h,
            child: Container(
              width: 13.75.h,
              height: 13.75.h,
              alignment: Alignment.center,
              child: const RiveAnimation.asset(
                'assets/rive/icons/reports_icon_kids.riv',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _myCoursesItemView(int index) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: ScreenHelpers.isMobile ? 0.56.h : 0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          controller.classrooms.isEmpty
              ? Shimmer(
                  duration: const Duration(seconds: 3),
                  interval: const Duration(seconds: 1),
                  color: Colors.grey[200]!,
                  colorOpacity: 0,
                  enabled: true,
                  direction: const ShimmerDirection.fromLTRB(),
                  child: Container(
                    width: double.maxFinite,
                    height: ScreenHelpers.isMobile ? 26.22.h : 13.5.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
                      ),
                      color: const Color(0xFF90CDAF),
                    ),
                  ),
                )
              : Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(
                      Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
                    ),
                    child: InkWell(
                      onTap: () {
                        Get.toNamed(Routes.courseDetails, arguments: {
                          'classroom': controller.classrooms[index]
                        });
                      },
                      child: CachedNetworkImage(
                        width: double.maxFinite,
                        imageUrl: controller.classrooms[index].courseImage,
                        placeholder: (context, url) => Shimmer(
                          duration: const Duration(seconds: 3),
                          interval: const Duration(seconds: 1),
                          color: Colors.grey[200]!,
                          colorOpacity: 0,
                          enabled: true,
                          direction: const ShimmerDirection.fromLTRB(),
                          child: Container(
                            color: const Color(0xFF90CDAF),
                          ),
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                    ),
                  ),
                ),
          controller.classrooms.isEmpty
              ? Shimmer(
                  duration: const Duration(seconds: 3),
                  interval: const Duration(seconds: 1),
                  color: Colors.grey[200]!,
                  colorOpacity: 0,
                  enabled: true,
                  direction: const ShimmerDirection.fromLTRB(),
                  child: Container(
                    width: double.maxFinite,
                    height: ScreenHelpers.isMobile ? 5.797.h : 3.1993.h,
                    margin: EdgeInsets.only(
                        top: ScreenHelpers.isMobile ? 0.54.h : 0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
                      ),
                      color: const Color(0xFF90CDAF),
                    ),
                  ),
                )
              : Container(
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
                        final reportTrigger = reportsCtrl
                            .findInput<bool>('trigger_icon') as SMITrigger;
                        reportTrigger.fire();
                      },
                    ),
                    widgetRadius: ScreenHelpers.isMobile ? 7.6.hMob : 8.hTab,
                    content: _reportDataBody(
                        controller.classrooms[index].courseStatus),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _myTreasure(Size size) {
    final topMargin = 1.8.h;

    return SizedBox(
      width: size.width,
      height: size.height,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: 2.h,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFCECDF0),
                borderRadius: BorderRadius.all(
                  Radius.circular(4.83.h),
                ),
                border: Border.all(
                  width: 0.805.h,
                  style: BorderStyle.solid,
                  color: const Color(0xFF514FF6),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 8.30.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF514FF6),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(3.45.h),
                        topLeft: Radius.circular(3.45.h),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: 4.22.h,
                          ),
                          child: Text(
                            'My Treasure',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontFamily: 'ComicNeue',
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 1.0.h,
                  ),
                  Obx(() => _myTreasureContent(
                      topMargin, controller.userRewardsData.value)),
                ],
              ),
            ),
          ),
          Positioned(
            height: 15.75.h,
            top: 0,
            right: 1.22.h,
            child: Container(
              width: 15.75.h,
              height: 15.75.h,
              alignment: Alignment.center,
              child: RiveAnimation.asset(
                'assets/rive/icons/treaure_icon_kids.riv',
                fit: BoxFit.cover,
                onInit: (Artboard artboard) {
                  final treasureCtrl = StateMachineController.fromArtboard(
                      artboard, 'SM_kidsTreasure_dash');
                  artboard.addController(treasureCtrl!);
                  final treasureTrigger = treasureCtrl
                      .findInput<bool>('trigger_icon') as SMITrigger;
                  treasureTrigger.fire();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _assignmentsContent(List<GetMessageResponse> assignments) {
    return ListView(
      children: assignments
          .map((e) => Text(
                '${e.user.name}: ${e.body}',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontFamily: 'ComicNeue',
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColorPrimary,
                ),
              ))
          .toList(),
    );
  }

  Widget _myTreasureContent(double topMargin, UserRewardsData? data) {
    if (data != null) {
      final userRewards = data.userReward;
      if (userRewards != null) {
        return Column(
          children: [
            treasureWidget(topMargin, 'lifetime-icon-sm.riv',
                fmtValue.format(userRewards.lifetimePoints)),
            treasureWidget(
              topMargin,
              'bzbank-icon-sm.riv',
              userRewards.bzPoints.toString(),
            ),
            treasureWidget(
              topMargin,
              'wallet-sm_icon.riv',
              userRewards.walletPoints.toString(),
            ),
          ],
        );
      }
      return Expanded(
          child: Center(
        child: Text(
          'not available',
          style: TextStyle(
            fontSize: 15.5.sp,
            fontFamily: 'ComicNeue',
            fontWeight: FontWeight.w700,
            color: AppColors.textColorPrimary,
          ),
        ),
      ));
    }

    return Container();
  }

  Widget _reportData() {
    var completedProgress = 0.0;
    var inProgress = 0.0;
    var notStarted = 0.0;
    var performanceValue = 0.0;
    var performanceNotNullCount = 0;

    for (final item in controller.classrooms) {
      if (item.courseStatus.avgPerformance > 0) {
        performanceNotNullCount += 1;
      }
<<<<<<< HEAD
      performanceValue += item.courseStatus.avgPerformance;
      if (item.courseStatus.progress.isNotEmpty) {
        completedProgress += item.courseStatus.progress[0];
=======
      performanceValue += item.course_status.avg_performance;
      if (item.course_status.progress.isNotEmpty) {
        completedProgress += item.course_status.progress[0];
>>>>>>> review
      }
      if (item.courseStatus.progress.length > 1) {
        inProgress += item.courseStatus.progress[1];
      }
      if (item.courseStatus.progress.length > 2) {
        notStarted += item.courseStatus.progress[2];
      }
    }
    if (performanceNotNullCount > 0) {
      performanceValue /= performanceNotNullCount;
    }

    return Container(
      padding: EdgeInsets.all(
        ScreenHelpers.isMobile ? 5.h / 4.0 : 5.h / 5,
      ),
      margin: EdgeInsets.only(left: 3.75.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          buildStepProgressIndicatorWidget(
            completedProgress,
            inProgress,
            notStarted,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.progressOrange,
          ),
          buildStepProgressIndicatorWidget(
            performanceValue,
            performanceValue == 0 ? 0 : (100 - performanceValue),
            performanceValue == 0 ? 100 : 0,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.errorColor,
          ),
        ],
      ),
    );
  }

  Widget buildStepProgressIndicatorWidget(value1, value2, value3,
      {Color color1 = AppColors.greenProgressBarColor,
      Color color2 = AppColors.yellowProgressBarColor,
      Color color3 = AppColors.greyProgressBarColor}) {
    if (value1 == null || value2 == null || value3 == null) {
      return Container();
    }
    return Container(
      width: ScreenHelpers.isMobile ? 75 : 120,
      height: ScreenHelpers.isMobile ? 1.5.h : 1.2.h,
      decoration: BoxDecoration(
        color: color3,
        // borderRadius: BorderRadius.all(
        //   Radius.circular(20),
        // ),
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
        // borderRadius: BorderRadius.all(
        //   Radius.circular(20),
        // ),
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

  Widget _reportDataBody(CourseStatus status
      // averageGrade,
      // completedProgress,
      // inProgress,
      // notStarted,
      ) {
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

  Widget reportStepProgressHead(
      {Widget? content,
      VoidCallback? onTaps,
      Color? backgroundColor,
      Color? borderColor,
      double? iconHeight,
      double? iconWidth,
      double? widgetRadius}) {
    return GestureDetector(
      onTap: onTaps,
      child: Container(
        margin: EdgeInsets.only(left: 9.0.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          border: Border.all(
              color: borderColor ?? backgroundColor ?? Colors.transparent,
              width: 1),
          borderRadius: BorderRadius.all(
            Radius.circular(
              widgetRadius ?? (ScreenHelpers.isMobile ? 12.hMob : 14.hTab),
            ),
          ),
        ),
        width: ScreenHelpers.isMobile ? 12.5.w : 14.15.w,
        height: iconHeight ?? (ScreenHelpers.isMobile ? 7.7.h : 5.8.h),
        child: content!,
      ),
    );
  }

  Widget treasureWidget(
    double topMargin,
    String riveIcon,
    String riveKuit,
  ) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.only(
        right: 3.05.h,
        left: 3.05.h,
        top: 4.0,
      ),
      margin: EdgeInsets.only(
        right: 4.3.h,
        left: 4.3.h,
        top: topMargin,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF8F87FF),
        borderRadius: BorderRadius.circular(8.5.h),
      ),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              height: ScreenHelpers.isMobile ? 73 * .5 : 9.85.h,
              width: ScreenHelpers.isMobile ? 118 * .3 : 10.20.h,
              margin: const EdgeInsets.only(top: 0),
              padding: const EdgeInsets.only(top: 0),
              alignment: Alignment.center,
              child: RiveAnimation.asset(
                'assets/rive/icons/$riveIcon',
                alignment: Alignment.topCenter,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding:
                  EdgeInsets.only(top: ScreenHelpers.isMobile ? 3.0 : 15.0),
              child: Center(
                child: Text(
                  riveKuit,
                  style: TextStyle(
                    fontFamily: 'LuckiestGuy',
                    fontSize: ScreenHelpers.isMobile ? 17.5.sp : 24.sp,
                    color: AppColors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ]),
    );
  }
}
