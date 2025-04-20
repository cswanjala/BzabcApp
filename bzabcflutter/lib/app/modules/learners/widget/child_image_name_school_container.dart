// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/utils/rewards_ui_states.dart';

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';

import 'package:bzabcflutter/app/core/widget/core/circular_gradient_button.dart';
import 'package:bzabcflutter/app/core/widget/core/switch.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:nb_utils/nb_utils.dart';
import 'package:rive/rive.dart' as rive;
import 'package:screen_layout/screen_layout.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

void showToast(String toast) {
  Fluttertoast.showToast(msg: toast);
}

typedef BoolCallback = void Function(bool);

class ChildImageNameContainer extends StatelessWidget {
  final int? studentId;
  final String? studentImageUrl;
  final String? firstName;
  final String? lastName;
  final VoidCallback? onTapReport;
  final VoidCallback? onTapTreasure;
  final VoidCallback? onTapEdit;
  final BoolCallback? onSwitchAutoGuide;
  final String? studentSchoolName;
  final double? width;
  final double? fullHeight;
  final double? smallPadding;
  final dynamic completedProgress;
  final dynamic inProgress;
  final dynamic notStarted;
  final dynamic averageGrade;
  final UserReward? userRewards;
  final bool? isParentCreated;
  final bool? autoGuide;
  final int? index;

  final Rx<RewardsUIState>? rewardsUIState;
  final fmtValue = NumberFormat("#,##0", "en_US");

  ChildImageNameContainer({
    super.key,
    this.studentId,
    this.studentImageUrl,
    this.firstName,
    required this.lastName,
    this.completedProgress,
    this.inProgress,
    this.notStarted,
    this.averageGrade,
    this.isParentCreated,
    this.userRewards,
    this.onTapReport,
    this.onTapTreasure,
    this.onTapEdit,
    this.studentSchoolName,
    this.width,
    this.fullHeight,
    this.smallPadding,
    this.rewardsUIState,
    this.autoGuide,
    this.onSwitchAutoGuide,
    this.index,
  });

  final bool _isMobile = ScreenHelpers.isMobile;
  rive.SMITrigger? editTrigger;

  void _onRiveInit(rive.Artboard artboard) {
    final controller = rive.StateMachineController.fromArtboard(
        artboard, 'state_machine_edit_user');
    artboard.addController(controller!);
    // Get a reference to the "bump" state machine input
    editTrigger =
        controller.findInput<bool>('trigger_icon') as rive.SMITrigger;
    editTrigger?.fire();
  }

  @override
  Widget build(BuildContext context) {
    final BorderRadius radiuss =
        BorderRadius.all(Radius.circular(_isMobile ? 22.hMob : 15.hTab));
    final BorderRadius radiusBottom = BorderRadius.only(
      bottomLeft: Radius.circular(_isMobile ? 22.hMob : 15.hTab),
      bottomRight: Radius.circular(_isMobile ? 22.hMob : 15.hTab),
    );

    FontSizer().init(context);

    return SizedBox(
      width: (width! + (smallPadding! * 4)),
      height: fullHeight,
      child: Center(
        child: Column(
          children: <Widget>[
            SizedBox(
              width: (width! + (smallPadding! * 4)),
              child: Center(
                child: Stack(
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.symmetric(
                        vertical: smallPadding!,
                        horizontal: smallPadding!,
                      ),
                      width: width!,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: radiuss,
                            border: Border.all(
                              color: (studentImageUrl != null &&
                                      isParentCreated != null)
                                  ? isParentCreated!
                                      ? AppColors.imageBorderColorPurpleIcon
                                      : AppColors.imageBorderColorYellow
                                  : Colors.transparent,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.imageBoxshadowColor,
                                blurRadius: 22.0,
                                spreadRadius: 22.0,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: radiuss,
                            child: studentImageUrl != null
                                ? CachedNetworkImage(
                                    useOldImageOnUrlChange: false,
<<<<<<< HEAD
                                    cacheManager: cacheConfig(
=======
                                    cacheManager: CacheConfig(
>>>>>>> review
                                        'studentAvatar$studentId', 7),
                                    imageUrl: studentImageUrl!,
                                    placeholder: (context, url) =>
                                        const ShimmerAnimationWidget(
                                      color: AppColors.greenDark,
                                    ),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                    fit: BoxFit.cover,
                                  )
                                : const ShimmerAnimationWidget(),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: _topRightIcon(),
                    ),
                    if (firstName != null)
                      Positioned(
                        bottom: smallPadding!,
                        left: smallPadding!,
                        child: Container(
                          width: width!,
                          decoration: BoxDecoration(
                            color: isParentCreated != null
                                ? isParentCreated!
                                    ? AppColors.imageBorderColorPurpleIcon
                                    : AppColors.imageBorderColorYellow
                                : Colors.transparent,
                            borderRadius: radiusBottom,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                child: Text(
                                  '${firstName ?? ""} ${lastName ?? ""}',
                                  textAlign: TextAlign.center,
                                  style: FontSizer.arialBold10?.copyWith(
                                    fontSize: 12.5.sp,
                                    color: AppColors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Center(
                                child: Text(
                                  isParentCreated != null
                                      ? isParentCreated!
                                          ? AppStrings.homeStudy.tr
                                          : '$studentSchoolName'
                                      : '',
                                  textAlign: TextAlign.center,
                                  style: FontSizer.arialNarrow11?.copyWith(
                                      fontSize: 11.5.sp,
                                      color: AppColors.white),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (firstName != null)
              CustomSwitch(
                  switchValue: autoGuide ?? false,
                  activeColor: isParentCreated != null
                      ? isParentCreated!
                          ? AppColors.colorPrimaryOpacity40
                          : AppColors.imageBorderColorYellow.withOpacity(0.2)
                      : Colors.transparent,
                  thumbColor: isParentCreated != null
                      ? isParentCreated!
                          ? AppColors.colorPrimaryGreen
                          : AppColors.imageBorderColorYellow.withOpacity(0.3)
                      : Colors.transparent,
                  onChanged: (status) {
                    if (isParentCreated ?? false) {
                      onSwitchAutoGuide!(status);
                    }
                  }),
            if (Platform.isIOS) const SizedBox(height: 0.5),
<<<<<<< HEAD
            bottomButtons(
=======
            BottomButtons(
>>>>>>> review
              rewardsUIState: rewardsUIState!,
              context: context,
            )
          ],
        ),
      ),
    );
  }

  Widget _topRightIcon() {
    if (isParentCreated == null) {
      return Container();
    }

    final _isParentCreated = isParentCreated!;

    return CircularGradientButton(
      dimension: _isMobile ? 22.26.hMob : 32.hTab,
      backgroundColor: Colors.transparent,
      onPressed: _isParentCreated ? (onTapEdit ?? () {}) : () {},
      icon: _isParentCreated
          ? rive.RiveAnimation.asset(
              'assets/rive/icons/edit-user-round-sm.riv',
              fit: BoxFit.contain,
              onInit: _onRiveInit,
            )
          : const rive.RiveAnimation.asset(
              'assets/rive/icons/school-link-user.riv',
              fit: BoxFit.contain,
            ),
    );
  }

  Widget _treasureStatTile(
      {String? iconFile, String? value, BuildContext? context}) {
<<<<<<< HEAD
    FontSizer().init(context);
=======
    fontSizer().init(context);
>>>>>>> review
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        SizedBox(
          height: _treasureIconHeight() / 4,
          width: _treasureIconHeight() / 4,
          child: rive.RiveAnimation.asset(
            'assets/rive/icons/$iconFile',
            fit: BoxFit.contain,
          ),
        ),
        Text(
          '$value',
          style: _isMobile
<<<<<<< HEAD
              ? FontSizer.arialBold8White!
                  .copyWith(fontSize: _treasureIconHeight() / 5)
              : FontSizer.arialBold12White!
=======
              ? fontSizer.arialBold8White!
                  .copyWith(fontSize: _treasureIconHeight() / 5)
              : fontSizer.arialBold12White!
>>>>>>> review
                  .copyWith(fontSize: _treasureIconHeight() / 5),
        ),
      ],
    );
  }

  Widget _reportData() {
    if (averageGrade == null) {
      return Container();
    }
    return Container(
      padding: EdgeInsets.all(
        _reportIconHeight() / 5,
      ),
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
            averageGrade,
            averageGrade == 0 ? 0 : (100 - averageGrade),
            averageGrade == 0 ? 100 : 0,
            color1: AppColors.colorPrimaryGreen,
            color2: AppColors.errorColor,
            color3: AppColors.errorColor,
          ),
        ],
      ),
    );
  }

  Widget _treasureData(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: _reportIconHeight() / 12,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            _treasureStatTile(
              iconFile: 'lifetime-icon-sm.riv',
              value: (fmtValue.format(userRewards?.lifetimePoints ?? 0)),
              context: context,
            ),
            _treasureStatTile(
              iconFile: 'bzbank-icon-sm.riv',
              value: (fmtValue.format(userRewards?.bzPoints ?? 0)),
              context: context,
            ),
            _treasureStatTile(
              iconFile: 'wallet-sm_icon.riv',
              value: (fmtValue.format(userRewards?.walletPoints ?? 0)),
              context: context,
            ),
          ],
        ),
      ),
    );
  }


  double _reportIconHeight() => width! * .304;
  double _treasureIconHeight() => width! * .354;

  Widget stackedBorderedButton(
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
            borderRadius: BorderRadius.all(Radius.circular(
                widgetRadius ?? (_isMobile ? 12.hMob : 14.hTab)))),
        width: width! - 0.3.w,
        height: iconHeight ?? _reportIconHeight(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            SizedBox(
              height: iconHeight ?? _reportIconHeight(),
              width: iconWidth ?? _reportIconHeight(),
              child: icon!,
            ),
            Expanded(child: content!)
          ],
        ),
      ),
    );
  }

  Widget bottomButtons(
      {Rx<RewardsUIState>? rewardsUIState, BuildContext? context}) {
    switch (rewardsUIState!.value) {
      case RewardsUIState.rewardsReady:
        return Column(children: <Widget>[
          stackedBorderedButton(
            borderColor: AppColors.greenDark,
            backgroundColor: AppColors.white,
            onTaps: onTapReport!,
            icon: rive.RiveAnimation.asset(
              'assets/rive/icons/reports_icon_admin.riv',
              fit: BoxFit.fill,
              onInit: (rive.Artboard artboard) {
                final reportsCtrl = rive.StateMachineController.fromArtboard(
                    artboard, 'state_machine_Dashreports');
                artboard.addController(reportsCtrl!);
                // Get a reference to the "bump" state machine input
                final reportTrigger = reportsCtrl
                    .findInput<bool>('trigger_icon') as rive.SMITrigger;
                reportTrigger.fire();
              },
            ),
            widgetRadius: _isMobile ? 10.hMob : 14.hTab,
            content: _reportData(),
          ),
          SizedBox(height: _isMobile ? 3.hMob : 5.79.hTab),
          stackedBorderedButton(
              iconHeight: _treasureIconHeight(),
              backgroundColor: AppColors.bluePrimary,
              onTaps: onTapTreasure!,
              icon: rive.RiveAnimation.asset(
                'assets/rive/icons/treaure_icon_admin.riv',
                fit: BoxFit.cover,
                onInit: (rive.Artboard artboard) {
                  final treasureCtrl = rive.StateMachineController.fromArtboard(
                      artboard, 'SM_treasure_Dasboard');
                  artboard.addController(treasureCtrl!);
                  final treasureTrigger = treasureCtrl
                      .findInput<bool>('trigger_icon') as rive.SMITrigger;
                  treasureTrigger.fire();
                },
              ),
              widgetRadius: _isMobile ? 10.hMob : 14.hTab,
              content: Padding(
                padding: EdgeInsets.all(_reportIconHeight() / 12),
                child: _treasureData(context!),
              )),
        ]);
      case RewardsUIState.rewardsError:
        return const Text('Error');
      case RewardsUIState.rewardsLoading:
        return Column(
          children: [
            ShimmerAnimationWidget(
              color: AppColors.greenDark,
              child: stackedBorderedButton(
                  borderColor: AppColors.greenDark,
                  backgroundColor: AppColors.greenDark,
                  icon: SizedBox(
                    height: width,
                    width: width,
                  ),
                  onTaps: () {
                    showToast('Loading..');
                  },
                  content: Container()),
            ),
            const SizedBox(height: 5),
            ShimmerAnimationWidget(
              color: AppColors.greenDark,
              child: stackedBorderedButton(
                  borderColor: AppColors.greenDark,
                  backgroundColor: AppColors.greenDark,
                  icon: SizedBox(
                    height: width,
                    width: width,
                  ),
                  onTaps: () {
                    showToast('Loading..');
                  },
                  content: Container()),
            ),
          ],
        );
      default:
        return const Text('Loading....');
    }
  }

  Widget buildStepProgressIndicatorWidget(value1, value2, value3,
      {Color color1 = AppColors.greenProgressBarColor,
      Color color2 = AppColors.yellowProgressBarColor,
      Color color3 = AppColors.greyProgressBarColor}) {
    if (value1 == null || value2 == null || value3 == null) {
      return Container();
    }
    return Container(
      width: ScreenHelpers.isMobile ? 90 : 120,
      height: _reportIconHeight() / 6,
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

class ShimmerAnimationWidget extends StatelessWidget {
  final Widget? child;
  final Color? color;
  final double? radius;
  final double? height;
  final double? width;
<<<<<<< HEAD
  const ShimmerAnimationWidget({super.key,
=======
  const ShimmerAnimationWidget({super.key, 
>>>>>>> review
    this.child,
    this.color,
    this.radius,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      duration: const Duration(
        seconds: 1,
      ), //Default value
      interval: const Duration(
        seconds: 0,
      ), //Default value: Duration(seconds: 0)
      color: Colors.white, //Default value
      //Default value
      enabled: true, //Default value
      direction: const ShimmerDirection.fromLTRB(), //Default Value
      child: child ??
          Container(
            decoration: BoxDecoration(
              color: color ?? AppColors.greenDark,
              borderRadius: BorderRadius.all(
                Radius.circular(
                  radius ?? 2.h,
                ),
              ),
            ),
            height: height ?? 5.h,
            width: width ?? 5.h,
          ),
    );
  }
}
