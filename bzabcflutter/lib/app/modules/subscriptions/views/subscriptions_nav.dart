import 'package:bzabcflutter/app/constants/app_constants.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/circle_neumorphic_button.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/core/widget/neumorphic_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/modules/subscriptions/controllers/subscriptions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:screen_layout/screen_layout.dart';

class SubscriptionsView extends BaseView<SubscriptionsController> {
  SubscriptionsView({super.key});

  @override
  Widget body(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.only(
              left: ScreenHelpers.isMobile ? 15.0 : 25.0,
              right: 15.0,
            ),
            decoration: BoxDecoration(
              color: const Color(0xb8ffffff).withOpacity(0.8),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 4.1.w,
              ),
              child: subscriptionSelectView(),
            ),
          ),
        ),
      ],
    );
  }

  @override
  dynamic appBarText() {
    return AppStrings.subscriptions.tr;
  }

  @override
  bool safeArea() {
    return false;
  }

  Widget subscriptionSelectView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(height: ScreenHelpers.isMobile ? 6.h : 8.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(17.0)),
                  ),
                  padding: EdgeInsets.only(
                      left: ScreenHelpers.isMobile ? 0.1.w : 25,
                      right: ScreenHelpers.isMobile ? 20 : 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        child: Row(
                          children: [
                            Image.asset(
                              Images.bzabcLogo,
                              height: ScreenHelpers.isMobile ? 40.0 : 60,
                              alignment: Alignment.center,
                              fit: BoxFit.cover,
                            ),
                            isMobile
                                ? ThemeHelper.horizontalSpaceTiny
                                : ThemeHelper.horizontalSpaceSmaller,
                            Column(
                              children: [
                                CustomTextStyles(
                                  text: AppStrings.familyPlanBzabc.tr,
                                  textColor: Colors.black,
                                  fontSize:
                                      ScreenHelpers.isMobile ? 19.9.sp : 24,
                                ),
                                CustomTextStyles(
                                  text: AppStrings.fiveLearnersMax.tr,
                                  textColor: Colors.black,
                                  fontSize:
                                      ScreenHelpers.isMobile ? 14.9.sp : 19,
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceRegular
                          : ThemeHelper.verticalSpaceMedium,
                      buildSubscriptionText(
                          text:
<<<<<<< HEAD
                          AppStrings.aUniqueAccountForEachLeaner.tr),
                      SizedBox(height: ScreenHelpers.isMobile ? 3.h : 20),
=======
                              AppStrings.a_unique_account_for_each_learner.tr),
                      SizedBox(
                          height: ScreenHelpers.isSmallMobile
                              ? 2.5.h
                              : ScreenHelpers.isMobile
                                  ? 3.h
                                  : 20),
>>>>>>> review
                      buildSubscriptionText(
                          text: AppStrings.accessToAllBZabcCourses.tr),
                      SizedBox(
                          height: ScreenHelpers.isSmallMobile
                              ? 2.5.h
                              : ScreenHelpers.isMobile
                                  ? 3.h
                                  : 20),
                      buildSubscriptionText(
                          text: AppStrings.sixSimultaneousLearners.tr),
                      SizedBox(
                          height: ScreenHelpers.isSmallMobile
                              ? 2.5.h
                              : ScreenHelpers.isMobile
                                  ? 3.h
                                  : 20),
                      buildSubscriptionText(
                          text: AppStrings.freedomToSwitchCoursesAnytime.tr),
                      SizedBox(
                          height: ScreenHelpers.isSmallMobile
                              ? 2.5.h
                              : ScreenHelpers.isMobile
                                  ? 3.h
                                  : 20),
                      buildSubscriptionText(
                          text: AppStrings.parentalAdminToolsAndReports.tr),
                      SizedBox(
                        height: ScreenHelpers.isSmallMobile
                            ? 10.5.h
                            : ScreenHelpers.isMobile
                                ? 5.h
                                : 23.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            right: ScreenHelpers.isSmallMobile
                                ? 20
                                : ScreenHelpers.isMobile
                                    ? 20
                                    : 23.h),
                        child: _privacyPolicy(),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
<<<<<<< HEAD
                flex: 3,
=======
                flex: 2,
>>>>>>> review
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        Images.onboardingBackNew,
                        height: Get.height * 0.5,
                        alignment: Alignment.center,
                        fit: BoxFit.cover,
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceMediumX
                          : ThemeHelper.verticalSpaceMediumX,
                      Obx(() {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
<<<<<<< HEAD
                            BorderedButton(
                              height: ScreenHelpers.isMobile ? 70 : 85,
                              width: 150,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4.0, horizontal: 15),
                                child: Column(
                                  children: [
                                    ThemeText.subheading(
                                      controller.currentProductInfo(
                                          SubscriptionPeriod.month),
                                      // 'MONTHLY',
                                      align: TextAlign.center,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize:
                                      ScreenHelpers.isMobile ? 15.9.sp : 21,
                                    ),
                                  ],
                                ),
                              ),
                              backgroundColor:
                              controller.isCurrentSubscriptionPurchased()
                                  ? AppColors.disabledButtonBgColor
                                  : AppColors.colorLightBlue,
                              borderWidth: 0,
                              onTap: () {
                                controller.setSelectedPeriod(
                                    SubscriptionPeriod.month);
                                controller.buyCurrentSubsctiption();
                              },
                            ),
                            BorderedButton(
                              height: ScreenHelpers.isMobile ? 70 : 85,
                              width: 150,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4.0, horizontal: 20),
                                child: Column(
                                  children: [
                                    ThemeText.subheading(
                                      controller.currentProductInfo(
                                          SubscriptionPeriod.year),
                                      align: TextAlign.center,
                                      // 'ANNUAL',
                                      color: Colors.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize:
                                      ScreenHelpers.isMobile ? 15.9.sp : 21,
                                    ),
                                  ],
                                ),
                              ),
                              backgroundColor:
                              controller.isCurrentSubscriptionPurchased()
                                  ? AppColors.disabledButtonBgColor
                                  : AppColors.colorPrimaryGreen,
                              borderWidth: 0,
                              onTap: () {
                                controller
                                    .setSelectedPeriod(SubscriptionPeriod.year);
                                controller.buyCurrentSubsctiption();
                              },
=======
                            Flexible(
                              child: BorderedButton(
                                height: ScreenHelpers.isSmallMobile
                                    ? 50
                                    : ScreenHelpers.isMobile
                                        ? 70
                                        : 85,
                                width: ScreenHelpers.isSmallMobile
                                    ? 120
                                    : ScreenHelpers.isMobile
                                        ? 250
                                        : 250,
                                backgroundColor:
                                    controller.isCurrentSubscriptionPurchased()
                                        ? AppColors.disabledButtonBgColor
                                        : AppColors.colorLightBlue,
                                borderWidth: 0,
                                onTap: () {
                                  controller.setSelectedPeriod(
                                      SubscriptionPeriod.MONTH);
                                  controller.buyCurrentSubsctiption();
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 20),
                                  child: Column(
                                    children: [
                                      ThemeText.subheading(
                                        controller.currentProductInfo(
                                            SubscriptionPeriod.MONTH),
                                        align: TextAlign.center,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: ScreenHelpers.isSmallMobile
                                            ? 14.9.sp
                                            : ScreenHelpers.isMobile
                                                ? 16.9.sp
                                                : 21,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 2)),
                            Flexible(
                              child: BorderedButton(
                                height: ScreenHelpers.isSmallMobile
                                    ? 50
                                    : ScreenHelpers.isMobile
                                        ? 70
                                        : 85,
                                width: ScreenHelpers.isSmallMobile
                                    ? 120
                                    : ScreenHelpers.isMobile
                                        ? 190
                                        : 250,
                                backgroundColor:
                                    controller.isCurrentSubscriptionPurchased()
                                        ? AppColors.disabledButtonBgColor
                                        : AppColors.colorPrimaryGreen,
                                borderWidth: 0,
                                onTap: () {
                                  controller.setSelectedPeriod(
                                      SubscriptionPeriod.YEAR);
                                  controller.buyCurrentSubsctiption();
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 20),
                                  child: Column(
                                    children: [
                                      ThemeText.subheading(
                                        controller.currentProductInfo(
                                            SubscriptionPeriod.YEAR),
                                        align: TextAlign.center,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: ScreenHelpers.isSmallMobile
                                            ? 13.9.sp
                                            : ScreenHelpers.isMobile
                                                ? 16.9.sp
                                                : 21,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
>>>>>>> review
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _privacyPolicy() {
    double fontSize = ScreenHelpers.isMobile ? 12 : 17;
    final textStyle = TextStyle(
        color: Colors.black,
        fontFamily: 'Arial',
        fontWeight: FontWeight.w400,
        fontSize: fontSize);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () => controller.launchInBrowser(AppConstants.termsLink),
          child: Text(
<<<<<<< HEAD
            'Term of Use',
=======
            AppStrings.termsOfUse.tr,
>>>>>>> review
            style: textStyle,
          ),
        ),
        const SizedBox(width: 20),
        InkWell(
          onTap: () => controller.launchInBrowser(AppConstants.privacyLink),
          child: Text(
<<<<<<< HEAD
            'Privacy policy',
=======
            AppStrings.privacyPolicy.tr,
>>>>>>> review
            style: textStyle,
          ),
        ),
      ],
    );
  }

  Widget buildCircleLearnerColumn(
      {required int number, bool isSelected = false}) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            controller.toChangeNumberOfLearners(number);
          },
          child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: ThemeColor.yellowF2Color,
                ),
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.5),
                    const Color(0xffE3E3E3),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 6.4],
                  tileMode: TileMode.clamp,
                ),
              ),
              height: ScreenHelpers.isMobile ? 35 : 50,
              width: ScreenHelpers.isMobile ? 35 : 50,
              child: Stack(
                fit: StackFit.expand,
                alignment: Alignment.center,
                children: [
                  isSelected
                      ? Padding(
<<<<<<< HEAD
                    padding: const EdgeInsets.all(2.0),
                    child: CircleNeumorphicButton(
                      backgroundColor: AppColors.colorPrimaryGreen,
                      padding: const EdgeInsets.all(0),
                      icon: const Icon(
                        Icons.ac_unit,
                        size: 0,
                      ),
                    ),
                  )
=======
                          padding: const EdgeInsets.all(2.0),
                          child: CircleNeumorphicButton(
                            backgroundColor: AppColors.colorPrimaryGreen,
                            padding: const EdgeInsets.all(0),
                            icon: const Icon(
                              Icons.ac_unit,
                              size: 0,
                            ),
                          ),
                        )
>>>>>>> review
                      : NeumorphicButton(),
                  Align(
                    alignment: Alignment.center,
                    child: ThemeText.headingThree(
                      (number + 1).toString(),
                      color: Colors.black,
                      fontSize: ScreenHelpers.isMobile ? 16.sp : 15.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              )),
        ),
      ],
    );
  }

  Widget buildSubscriptionBox(SubscriptionPeriod period) {
    // ignore: unrelated_type_equality_checks
    final isSelected = controller.selectedPeriod == period;
    final title = period == SubscriptionPeriod.month
        ? AppStrings.oneMonth.tr
        : AppStrings.oneYear.tr;
    return InkWell(
      onTap: () {
        controller.setSelectedPeriod(period);
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.white : const Color(0xff7AC1F3),
            width: ScreenHelpers.isMobile ? 3 : 5,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(17.0)),
<<<<<<< HEAD
          color: isSelected ? AppColors.colorLightBlue : const Color(0xff7AC1F3),
=======
          color:
              isSelected ? AppColors.colorLightBlue : const Color(0xff7AC1F3),
>>>>>>> review
        ),
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: ScreenHelpers.isMobile ? 5 : 20,
          horizontal: ScreenHelpers.isMobile ? 5 : 25,
        ),
        child: CustomTextStyles(
          text: title,
          textColor: Colors.white,
          fontSize: ScreenHelpers.isMobile ? 18.7.sp : 28,
        ),
      ),
    );
  }

  Widget buildSubscriptionText({required String text}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle,
          color: ThemeColor.greenColor,
          size: ScreenHelpers.isSmallMobile
              ? 15
              : ScreenHelpers.isMobile
                  ? 22
                  : 25,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: ThemeText.headingThree(
            text,
            color: const Color(0xFF1b3f5e),
<<<<<<< HEAD
            fontSize: ScreenHelpers.isMobile ? 16 : 22,
=======
            fontSize: ScreenHelpers.isSmallMobile
                ? 15
                : ScreenHelpers.isMobile
                    ? 16
                    : 22,
>>>>>>> review
            fontWeight: FontWeight.w400,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
