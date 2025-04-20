// ignore_for_file: unused_element

import 'dart:math';
import 'dart:ui' as ui;
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/model/user_role.dart';
import 'package:bzabcflutter/app/core/utils/functions.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/modules/kid_score_screen/controllers/kid_score_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/src/painting/gradient.dart' as grad;

class KidScoreScreen extends BaseView<KidScoreController> {
  final _dashboardController = KidsDashboardController();
<<<<<<< HEAD
  static const _topPadding = 15.0;
  static const _myScoreHeaderHeight = 50.0;
  static const _myTreasureHeaderHeight = 50.0;

  KidScoreScreen({super.key});
  static get _myTreasureExpandedHeight =>
      100.h - _topPadding * 3 - _myScoreHeaderHeight;
  static const _aniationDuration = 150;
=======

  KidScoreScreen({super.key});
>>>>>>> review

  @override
  dynamic bottomNavigationBar(BuildContext context) {
    _dashboardController.setGlobalStopClicked(
      onGlobalStop: () {
        var isParent = false;
        if (controller.userResponse.isNotEmpty) {
          UserResponse user = controller.userResponse[0];
          if (user.roles.isNotEmpty) {
            Roles roles = user.roles[0];
            if (userRoleNames[roles.name] == UserRole.parents) {
              isParent = true;
            }
          }
        }
        if (isParent) {
          _dashboardController.goToStudentsScreen();
        } else {
          _dashboardController.logout(context);
        }
      },
    );

    return ScreenHelpers.isMobile
        ? null
        : _dashboardController.bottomNavBar(
            context,
          );
  }

  @override
  Widget body(BuildContext context) {
    //show where to widget after 10 secs
    Future.delayed(
      const Duration(seconds: 10),
    ).then((value) {
      _show(context);
    });

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        if (isMobile == true)
          Container(
            width: 21.06.w,
            margin:
                EdgeInsets.only(left: isHardWareMargins(context) ? 4.1.w : 0),
            padding: const EdgeInsets.only(
              top: 3.0,
            ),
            child: _dashboardController.sideNavBar(
              user: _dashboardController.childProfile()!,
              onStopClicked: () {
                _stopClickedFn(context);
              },
            ),
          ),
        Expanded(child: _scoreBoardView(context)),
      ],
    );
  }

  Widget _scoreBoardView(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 1, child: _scoreResults(context)),
        Expanded(flex: 1, child: _scoreEarnings(context)),
      ],
    );
  }

  Widget _scoreResults(BuildContext context) {
    final UserResponse profile = _dashboardController.childProfile()!;
    final myScoreListStyle = TextStyle(
      fontSize: 15.5.sp,
      fontFamily: 'ComicNeue',
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );

    return Expanded(
      child: Column(
        children: [
          Stack(children: [
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.only(
                  top: ScreenHelpers.isMobile ? 15.98.h : 32.h,
                  left: 6.3.w,
                  right: 6.3.w),
              decoration: const BoxDecoration(
                color: Color(0xFFAFA9FE),
              ),
              height: ScreenHelpers.isMobile ? 50.85.h : 56.75.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'My Score',
                        style: TextStyle(
                          fontSize: ScreenHelpers.isMobile ? 17.5.sp : 18.5.sp,
                          fontFamily: 'ComicNeue',
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      CircleAvatar(
                        radius: ScreenHelpers.isMobile ? 10 : 15,
                        backgroundColor: controller
                            .attemptColorForIndex(controller.resultCountInt),
                      ),

                      // Container(
                      //   height: 3.9.h,
                      //   width: 3.9.h,
                      //   decoration: BoxDecoration(
                      //     color: Color(0xFFF2A516),
                      //     borderRadius: BorderRadius.circular(2.0.h),
                      //   ),
                      // )
                    ],
                  ),
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(
                      vertical: 1.1.h,
                      horizontal: 1.3.h,
                    ),
                    margin: EdgeInsets.symmetric(
                      horizontal: ScreenHelpers.isMobile ? 1.5.w : 5.19.w,
                      vertical: 2.1.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF514FF6),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Column(children: [
                      _scoreListText(AppStrings.passing.tr,
                          controller.passingText, myScoreListStyle),
                      _scoreListText(AppStrings.score.tr, controller.scoreText,
                          myScoreListStyle),
                      _scoreListText(
                          AppStrings.attempt.tr + ' ' + controller.resultCount,
                          controller.attemptText,
                          myScoreListStyle),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text(
                      //       'Passing',
                      //       style: myScoreListStyle,
                      //     ),
                      //     Text('27/32', style: myScoreListStyle),
                      //   ],
                      // ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text('My Score', style: myScoreListStyle),
                      //     Text('5/32', style: myScoreListStyle),
                      //   ],
                      // ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text('Attempt 2', style: myScoreListStyle),
                      //     Text('redo', style: myScoreListStyle),
                      //   ],
                      // ),
                    ]),
                  ),
                ],
              ),
            ),
            Container(
              alignment:
                  ScreenHelpers.isMobile ? Alignment.center : Alignment.topLeft,
              padding: EdgeInsets.only(
                top: ScreenHelpers.isMobile ? 3.0.h : 5.86.h,
                left: ScreenHelpers.isMobile ? 0 : 23.888.w,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFF7270F8),
              ),
              height: ScreenHelpers.isMobile ? 14.00.h : 22.75.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quiz Results',
                    style: TextStyle(
                      fontSize: ScreenHelpers.isMobile ? 19.5.sp : 23.5.sp,
                      fontFamily: 'ComicNeue',
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            if (!ScreenHelpers.isMobile)
              Container(
                alignment: Alignment.center,
                width: 27.65.h,
                margin: EdgeInsets.only(
                  top: 4.199.h,
                  left: 2.37.w,
                ),
                child: Stack(
                  children: [
                    SizedBox(
                      width: 16.98.w,
                      height: 16.98.w,
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(
                          Radius.circular(1.2.w),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: profile.avatarSmall,
                          height: 16.98.w,
                          width: 16.98.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      width: 16.98.w,
                      bottom: 0,
                      // width: double.maxFinite,
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(1.2.w),
                          bottomRight: Radius.circular(1.2.w),
                        ),
                        child: Container(
                          width: double.maxFinite,
                          padding: EdgeInsets.symmetric(
                            vertical: 0.4.h,
                          ),
                          decoration: const BoxDecoration(
                            color: Color(0xFF514FF6),
                          ),
                          child: Text(
                            // ignore: unnecessary_null_comparison
                            profile.name == null
                                ? ""
                                : profile.name.length <=
                                        (ScreenHelpers.isMobile ? 13 : 15)
                                    ? profile.name
                                    : profile.name.substring(
                                          0,
                                          min(
                                            profile.name.length,
                                            ScreenHelpers.isMobile ? 10 : 12,
                                          ),
                                        ) +
                                        "...",
                            style: TextStyle(
                                color: AppColors.white,
                                fontSize: 12.5.sp,
                                fontWeight: FontWeight.w700,
                                overflow: TextOverflow.ellipsis),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ]),
          Flexible(
            child: Container(
              width: double.maxFinite,
              height: ScreenHelpers.isMobile ? double.maxFinite : 29.29.h,
              padding: EdgeInsets.only(top: 2.h, left: 6.3.w, right: 6.3.w),
              decoration: const BoxDecoration(
                color: Color(0xFF514FF6),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Quiz Earnings',
                        style: TextStyle(
                          fontSize: ScreenHelpers.isMobile ? 17.5.sp : 18.5.sp,
                          fontFamily: 'ComicNeue',
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      Text(
                        controller.quizEarnings,
                        style: TextStyle(
                          fontSize: ScreenHelpers.isMobile ? 17.5.sp : 18.5.sp,
                          fontFamily: 'ComicNeue',
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      )
                    ],
                  ),
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(
                      vertical: 1.1.h,
                      horizontal: 1.3.h,
                    ),
                    margin: EdgeInsets.symmetric(
                      horizontal: ScreenHelpers.isMobile ? 1.5.w : 3.12.w,
                      vertical: 2.1.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3FA9F5),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child:
                        Column(children: _treasureInfoLabels(myScoreListStyle)),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _scoreEarnings(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF5C59FF),
              ),
              child: _lessonInfoArea(context)),
        ),
        Flexible(
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFAFA9FE),
            ),
            height: 60.839.h,
            child: _treasureAreaView(),
          ),
        ),
      ],
    );
  }



  void _show(BuildContext context) {
    showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (BuildContext ctx) {
          return BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.only(left: 10),
              padding: const EdgeInsets.only(
                bottom: 4.0,
              ),
              child: ScreenHelpers.isMobile
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _dashboardController.popUpMobile(
                          context,
                          onStopClicked: () {
                            _stopClickedFn(context);
                          },
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 28.7.h),
                          child: Text(
                            'Where to?',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Arial',
                              decoration: TextDecoration.none,
                              fontSize: 22.8.sp,
                            ),
                          ),
                        ),
                        Container() //important for setting view margins
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Center(
                            child: Text(
                              'Where to?',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'Arial',
                                decoration: TextDecoration.none,
                                fontSize: 22.8.sp,
                              ),
                            ),
                          ),
                        ),
                        _dashboardController.popUpTablet(
                          context,
                          onStopClicked: () {
                            _stopClickedFn(context);
                          },
                        ),
                      ],
                    ),
            ),
          );
        });
  }



  Widget _attemptsStatusView() {
    final radius = ScreenHelpers.isMobile ? 10.0 : 15.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: controller.attemptColorForIndex(0),
        ),
        ThemeHelper.horizontalSpaceSmall,
        CircleAvatar(
          radius: radius,
          backgroundColor: controller.attemptColorForIndex(1),
        ),
        ThemeHelper.horizontalSpaceSmall,
        CircleAvatar(
          radius: radius,
          backgroundColor: controller.attemptColorForIndex(2),
        )
      ],
    );
  }



  Widget _treasureAreaView() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.27.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _treasureWalletLabels(),
      ),
    );
  }

  Widget _lessonInfoArea(BuildContext context) {
    final TextStyle _unitTextStyle = TextStyle(
        color: AppColors.white,
        fontFamily: 'LuckiestGuy',
        fontSize: ScreenHelpers.isMobile ? 16.5.sp : 18.5.sp,
        shadows: const [
          Shadow(
            color: Color(0xFF000000),
            offset: Offset(0.0, 4.0),
            blurRadius: 4.0,
          ),
          Shadow(
            color: Color(0xFF000000),
            offset: Offset(0.0, 4.0),
            blurRadius: 4.0,
          ),
          Shadow(
            color: Color(0xFF000000),
            offset: Offset(0.0, 4.0),
            blurRadius: 4.0,
          ),
          Shadow(
            color: Color(0xFF000000),
            offset: Offset(0.0, 4.0),
            blurRadius: 4.0,
          ),
        ]);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            vertical: 1.7.h,
            horizontal: ScreenHelpers.isMobile ? 1.03.w : 3.11.w,
          ),
          child: ScreenHelpers.isMobile
              ? Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _lessonImage(context),
                      SizedBox(
                        width: 2.5.w,
                      ),
                      _lessonUnit(context, _unitTextStyle),
                    ],
                  ),
                )
              : Center(
                  child: Column(
                    children: [
                      _lessonImage(context),
                      SizedBox(
                        height: 3.267.h,
                      ),
                      _lessonUnit(context, _unitTextStyle),
                    ],
                  ),
                ),
        ),
        Expanded(
          child: _lessonThumb(context, _unitTextStyle),
        )
      ],
    );
  }

  Widget _lessonImage(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenHelpers.isMobile ? 5 : 10),
      child: SizedBox(
        width: ScreenHelpers.isMobile ? 6.1.w : 9.517.w,
        child: CachedNetworkImage(
          imageUrl: controller.classroom.courseImage,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }

  Widget _lessonUnit(BuildContext context, _unitTextStyle) {
    return Container(
      width: ScreenHelpers.isMobile ? 38 : 6.3.w,
      height: ScreenHelpers.isMobile ? 38 : 6.3.w,
      // padding: EdgeInsets.symmetric(horizontal: 2.04.w, vertical: 2.85.h),
      decoration: BoxDecoration(
          gradient: const grad.LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF8EC),
              Color(0xFFF2A516),
            ],
          ),
          border: Border.all(
              color: const Color(0xFFF2A516),
              width: ScreenHelpers.isMobile ? 1.7 : 2),
          boxShadow: [
            BoxShadow(
                blurRadius: 4,
                spreadRadius: 1,
                color: Colors.white.withOpacity(0.8))
          ],
          borderRadius: const BorderRadius.all(Radius.circular(100))),
      child: Center(
        child: Text(controller.unitText, style: _unitTextStyle),
      ),
    );
    // Text(controller.unitAndLessonText),
  }

  Widget _lessonThumb(BuildContext context, _unitTextStyle) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 1.03.w,
        vertical: 1.42.h,
      ),
      child: Column(
        // mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(controller.lessonText, style: _unitTextStyle),
              _attemptsStatusView(),
            ],
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: 2.68.h,
                bottom: 4.49.h,
              ),
              child: SizedBox(
                width: 34.2.w,
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(15.0)),
                  child: CachedNetworkImage(
                    imageUrl: controller.lessonImageUrl != ""
                        ? controller.lessonImageUrl
                        : controller.classroom.courseImage,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
  Widget _actionsView(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 30),
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _infoButton(
              onTap: () => _showAlertDialog(context),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: _menuButton(context),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: _playButton(),
          )
        ],
      ),
    );
  }

  Widget _playButton() {
    return InkWell(
      onTap: () {
        controller.onPlayButtonAction();
      },
      child: Container(
        padding: const EdgeInsets.all(0),
        height: ScreenHelpers.isMobile ? 40 : 92,
        width: ScreenHelpers.isMobile ? 40 : 92,
        decoration: const BoxDecoration(
          color: Colors.green,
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
    );
  }
=======

>>>>>>> review


<<<<<<< HEAD
  Widget _infoIcon() {
    return Container(
      padding: const EdgeInsets.all(0),
      height: ScreenHelpers.isMobile ? 40 : 92,
      width: ScreenHelpers.isMobile ? 40 : 92,
      decoration: BoxDecoration(
        color: AppColors.sideMenu,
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
        Icons.info_outline,
        color: Colors.white,
        size: ScreenHelpers.isMobile ? 30 : 60,
      ),
    );
  }
=======
>>>>>>> review


<<<<<<< HEAD
  Widget _myTreasureView() {
    return GestureDetector(
      onTap: () {
        controller.isTreasureMode.toggle();
      },
      child: Obx(
        () => AnimatedSize(
          duration: const Duration(milliseconds: _aniationDuration),
          curve: Curves.linear,
          child: Container(
            height: controller.isTreasureMode.value
                ? _myTreasureExpandedHeight
                : _myTreasureHeaderHeight,
            decoration: BoxDecoration(
              color: AppColors.blueBg,
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(width: 1.0, color: const Color(0xffffffff)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0d000000),
                  offset: Offset(-1.3471114584343458e-15, 22),
                  blurRadius: 22,
                ),
              ],
            ),
            child: _myTreasureContentView(),
          ),
        ),
      ),
    );
  }

  Widget _myTreasureContentView() {
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              flex: 5,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 20, top: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'My Treasure',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 30,
                            ),
                          ),
                          controller.isTreasureMode.value
                              ? _bodyText('Quiz earnings')
                              : Container(),
                        ],
                      ),
                    ),
                  ),
                  // Expanded(
                  //   child: controller.isTreasureMode.value
                  //       ? Container(
                  //           margin: EdgeInsets.only(top: 10),
                  //           child: Column(
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: _treasureInfoLabels(),
                  //           ),
                  //         )
                  //       : Container(),
                  // ),
                ],
              ),
            ),
            controller.isTreasureMode.value
                ? Expanded(
                    flex: 5,
                    child: _myTreasureWalletView(),
                  )
                : Container(),
          ],
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: SizedBox(
            height: ScreenHelpers.isMobile ? 60 : 200,
            width: ScreenHelpers.isMobile ? 60 : 200,
            child: Image.asset(
              "assets/images/treasure_chest.png",
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
=======

>>>>>>> review

  Widget _scoreListText(String _label, dynamic _score, myScoreListStyle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          _label,
          style: myScoreListStyle,
        ),
        Text('$_score', style: myScoreListStyle),
      ],
    );
  }

  List<Widget> _treasureInfoLabels(myScoreListStyle) {
    final int _ca = controller.earned['point_ca']?.amount ?? 0;
    final int _cq = controller.earned['point_cq']?.amount ?? 0;
    final int _pass = controller.earned['point_pass']?.amount ?? 0;
    final int _perfect = controller.earned['point_perfect']?.amount ?? 0;
<<<<<<< HEAD
    // final int total = _ca + _cq + _pass + _perfect;
=======
>>>>>>> review
    return [
      _scoreListText('Completed Quiz', _cq, myScoreListStyle),
      _scoreListText('Correct Answers', _ca, myScoreListStyle),
      _scoreListText('Passed Quiz', _pass, myScoreListStyle),
      _scoreListText('Perfect Score', _perfect, myScoreListStyle),
    ];
  }

<<<<<<< HEAD
  Widget _myTreasureWalletView() {
    return Column(
      children: _treasureWalletLabels(),
    );
  }
=======
>>>>>>> review

  List<Widget> _treasureWalletLabels() {
    final points = controller.progressResponse.points;
    final addLifetime =
        (points.current?.lifetime ?? 0) - (points.previous?.lifetime ?? 0);
    final addBz = (points.current?.bz ?? 0) - (points.previous?.bz ?? 0);
    final addWallet =
        (points.current?.wallet ?? 0) - (points.previous?.wallet ?? 0);
    final totalLifetime = points.current?.lifetime ?? 0;
    final totalBz = points.current?.bz ?? 0;
    final totalWallet = points.current?.wallet ?? 0;

    final Map<String, String> treasureRives = {
      "treaure_icon_admin.riv": "SM_treasure_Treasure",
      "lifetime-icon-sm.riv": "",
      "bzbank-icon-sm.riv": "",
      "wallet-sm_icon.riv": "",
    };
    final _treasureStyle = TextStyle(
      fontSize: 15.5.sp,
      fontFamily: 'ComicNeue',
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );

    List<Widget> result = [
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: 7.15.w,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
              treasureRives.length,
              (index) => SizedBox(
                    width: index == 0 ? 8.96.w : null,
                    child: SizedBox(
                      width: index == 0
                          ? ScreenHelpers.isMobile
                              ? 15.10.h
                              : 9.7.h
                          : 5.76.h,
                      height: index == 0
                          ? ScreenHelpers.isMobile
                              ? 15.10.h
                              : 9.7.h
                          : 5.76.h,
                      child: RiveAnimation.asset(
                        'assets/rive/icons/${treasureRives.keys.toList()[index]}',
                        alignment: Alignment.topCenter,
                        fit: BoxFit.contain,
                        onInit: (Artboard artboard) {
                          if (index == 0) {
                            final treasureCtrl =
                                StateMachineController.fromArtboard(
                                    artboard, 'SM_treasure_Treasure');
                            artboard.addController(treasureCtrl!);
                            // final _treasure_listener =
                            treasureCtrl.isActive = true;
                          }
                        },
                      ),
                    ),
                  )),
        ),
      ),
      _walletRow(
        'Start',
        (points.previous?.lifetime != null
            ? points.previous!.lifetime.toString()
            : ''),
        (points.previous?.bz != null ? points.previous!.bz.toString() : ''),
        (points.previous?.wallet != null
            ? points.previous!.wallet.toString()
            : ''),
        bgColor: Colors.transparent,
        treasureStyle: _treasureStyle,
      ),
      _walletRow(
        'Earnings',
        addLifetime.toString(),
        addBz.toString(),
        addWallet.toString(),
        bgColor: const Color(0xFF7270F8),
        treasureStyle: _treasureStyle,
      ),
      _walletRow(
        'Total',
        totalLifetime.toString(),
        totalBz.toString(),
        totalWallet.toString(),
        bgColor: const Color(0xFF514FF6),
        treasureStyle: _treasureStyle,
      ),
    ];

    if (controller.bonus != null) {
      final bonusAmount = controller.bonus!.amount ?? 0;
      result += [
        _walletRow(
          'Bonus',
          bonusAmount.toString(),
          bonusAmount.toString(),
          bonusAmount.toString(),
          bgColor: Colors.orange,
          treasureStyle: _treasureStyle,
        ),
        _walletRow(
            'Total',
            (totalLifetime + bonusAmount).toString(),
            (totalBz + bonusAmount).toString(),
            (totalWallet + bonusAmount).toString(),
            bgColor: const Color(0xFF514FF6),
            treasureStyle: _treasureStyle),
      ];
    }

    return result;
  }

  Widget _walletRow(String title, String value1, String value2, String value3,
      {Color? bgColor, TextStyle? treasureStyle}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 7.15.w,
      ),
      decoration: BoxDecoration(
        color: bgColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 8.96.w,
            padding: const EdgeInsets.symmetric(
              vertical: 4.0,
            ),
            child: Text(
              title,
              style: treasureStyle,
            ),
          ),
          Text(
            value1,
            style: treasureStyle,
          ),
          Text(
            value2,
            style: treasureStyle,
          ),
          Text(
            value3,
            style: treasureStyle,
          )
        ],
      ),
    );

    // return Container(
    //     child: Row(
    //   mainAxisAlignment: MainAxisAlignment.center,
    //   children: [
    //     Container(
    //       width: 80,
    //       child: _bodyText(title, textColor: textColor),
    //     ),
    //     Container(
    //       width: 100,
    //       child: _bodyText(value1, textColor: textColor),
    //     ),
    //     Container(
    //       width: 100,
    //       child: _bodyText(value2, textColor: textColor),
    //     ),
    //     Container(
    //       width: 100,
    //       child: _bodyText(value3, textColor: textColor),
    //     ),
    //   ],
    // ));
  }



<<<<<<< HEAD
  void _showAlertDialog(BuildContext context) async {
    Get.dialog(
      GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _infoIcon(),
              const SizedBox(
                height: 15,
              ),
              Text(
                controller.lesson.lessonDescription,
                style: TextStyle(
                    fontSize: ScreenHelpers.isMobile ? 16 : 26,
                    color: const Color(0xff015ECC),
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
=======
>>>>>>> review

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }

  @override
  bool safeArea() {
    return false;
  }

  void _stopClickedFn(context) {
    var isParent = false;
    if (_dashboardController.userResponse.isNotEmpty) {
      UserResponse user = _dashboardController.userResponse[0];
      if (user.roles.isNotEmpty) {
        Roles roles = user.roles[0];
        if (userRoleNames[roles.name] == UserRole.parents) {
          isParent = true;
        }
      }
    }
    if (isParent) {
      _dashboardController.goToStudentsScreen();
    } else {
      _dashboardController.logout(context);
    }
  }
}
