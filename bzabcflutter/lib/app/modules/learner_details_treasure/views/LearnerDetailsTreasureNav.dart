// ignore_for_file: file_names

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/user_profile_view.dart';
import 'package:bzabcflutter/app/modules/learner_details_treasure/controllers/learner_details_treasure_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class LearnerDetailsTreasureNav
    extends BaseView<LearnerDetailsTreasureController> {
  LearnerDetailsTreasureNav({super.key});

  TextStyle get _bodyTextStyle =>
      const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600);

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);

    return Padding(
      padding: EdgeInsets.only(
        left: 4.1.w,
        right: 4.1.w,
      ),
      child: _mobileWidget(context),
    );
  }

  Widget _mobileWidget(BuildContext context) {
    double topRowsHeight = ScreenHelpers.isMobile ? 35.h : 45.h;
    final nameTextStyle = ScreenHelpers.isMobile
        ? FontSizer.arialBold18?.copyWith(
            color: Colors.white,
            fontSize: 14.5.sp,
          )
        : FontSizer.arialBold22?.copyWith(
            color: Colors.white,
            fontSize: 14.5.sp,
          );

    final infoTextStyle = ScreenHelpers.isMobile
        ? FontSizer.arialNarrow14?.copyWith(
            color: Colors.white,
            fontSize: 12.0.sp,
          )
        : FontSizer.arialNarrow16?.copyWith(
            color: Colors.white,
            fontSize: 12.0.sp,
          );

    final profileBgColor = controller.isParentCreated
        ? AppColors.imageBorderColorPurpleIcon
        : AppColors.imageBorderColorYellow;

    return Container(
      color: AppColors.pageBackground,
      height: double.infinity,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 8, right: 8, top: 15),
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
                  bgColor: profileBgColor,
                ),
                SizedBox(width: 1.5.w),
                Expanded(
                  child: _nextBonusView(),
                ),
                SizedBox(
                  height: topRowsHeight,
                  width: topRowsHeight,
                  child: RiveAnimation.asset(
                    'assets/rive/icons/treaure_icon_admin.riv',
                    fit: BoxFit.contain,
                    onInit: (Artboard artboard) {
                      final treasureCtrl = StateMachineController.fromArtboard(
                          artboard, 'SM_treasure_Treasure');
                      artboard.addController(treasureCtrl!);
                      treasureCtrl.isActive = true;
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Center(
              child: _rewardsView(),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _nextBonusView() {
    const double spacing = 40;
    return Obx(() => controller.nearestBonus != null
        ? Container(
            margin: const EdgeInsets.only(top: 30),
            width: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Bonus', style: _bodyTextStyle),
                const SizedBox(width: spacing),
                Text('Next', style: _bodyTextStyle),
                const SizedBox(width: spacing),
                Text(controller.nearestBonus!.toString(),
                    style: _bodyTextStyle),
              ],
            ),
          )
        : Container());
  }

  Widget _rewardsView() {
    final double itemAspect = ScreenHelpers.isMobile ? 1.6 : 1.34;
    const double interspacing = 30;
    const double padding = 30;
    final double itemWidth =
        ((100.w - 8.2.w) - 2 * interspacing - 2 * padding) / 3;
    final double itemHeight = itemWidth / itemAspect;
    final Size itemSize = Size(itemWidth, itemHeight);
    return SizedBox(
      height: itemHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _rewarsItemView(itemSize, 0),
          const SizedBox(width: interspacing),
          _rewarsItemView(itemSize, 1),
          const SizedBox(width: interspacing),
          _rewarsItemView(itemSize, 2),
        ],
      ),
    );
  }

  Widget _rewarsItemView(Size size, int index) {
    var title = '';

    if (index == 0) {
      title = 'Lifetime Points';
    } else if (index == 1) {
      title = 'BZ Points';
    } else {
      title = 'Wallet';
    }

    // double _buttonIconSize = ScreenHelpers.isMobile ? 24 : 35;
    double _buttonIconSize = ScreenHelpers.isSmallMobile ? 17 : ScreenHelpers.isMobile ? 24 : 35;

    return Stack(
      children: [
        Container(
          width: size.width,
          decoration: BoxDecoration(
            color: AppColors.colorLightBlue,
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
          child: Column(
            children: [
              SizedBox(height: size.height * 0.1),
              Text(title, style: _bodyTextStyle),
              SizedBox(height: ScreenHelpers.isMobile ? 8 : size.height * 0.15),
              Obx(
                () => Text(
                  _rewardValueForIndex(index),
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        Obx(
          () => Positioned(
            bottom: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                controller.userReward.isEmpty
                    ? Container()
                    : SizedBox(
                        height: _buttonIconSize,
                        width: _buttonIconSize,
                        child: InkWell(
                          onTap: () {
                            Get.toNamed(Routes.walletHistory,
                                arguments: controller.studentId);
                          },
                          child: SvgPicture.asset('assets/svgs/history.svg',
                              fit: BoxFit.contain,
                              width: ScreenHelpers.isMobile ? 28 : 33),
                        ),
                      ),
                index == 2
                    ? Container(
<<<<<<< HEAD
                        margin: const EdgeInsets.only(left: 20),
=======
                        margin: const EdgeInsets.only(left: 1),
>>>>>>> review
                        height: _buttonIconSize,
                        width: _buttonIconSize,
                        child: InkWell(
                          onTap: () {
                            Get.toNamed(Routes.newTransaction, arguments: {
                              'student_id': controller.studentId,
                              'user_reward': controller.userReward.isEmpty
                                  ? null
                                  : controller.userReward[0],
                              'on_done_action': controller.onRewardChangedAction
                            });
                          },
                          child: Image.asset(
                            "assets/images/icons_swap.png",
                            fit: BoxFit.contain,
                            width: ScreenHelpers.isMobile ? 28 : 33,
                          ),
                        ),
                      )
                    : Container(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _rewardValueForIndex(int index) {
    if (controller.userReward.isEmpty) return '';

    if (index == 0) {
      return controller.userReward[0].lifetimePoints.toString();
    }
    if (index == 1) {
      return controller.userReward[0].bzPoints.toString();
    }

    return controller.userReward[0].walletPoints.toString();
  }

  @override
  String? appBarText() {
    return 'Treasure';
  }

  bool isAppBarWithProfileAndZone() => false;

  @override
  List<Widget>? appBarActions(BuildContext context) {
    return [
      IconButton(
          onPressed: () => controller.logout(context), icon: const Icon(Icons.logout))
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
