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
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:screen_layout/screen_layout.dart';

import '../controllers/subscriptions_has_sub_controller.dart';

class SubscriptionsHasSubView extends BaseView<SubscriptionsHasSubController> {
  SubscriptionsHasSubView({super.key});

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
                                  text: 'Family Plan',
                                  textColor: Colors.black,
                                  fontSize:
                                      ScreenHelpers.isMobile ? 19.9.sp : 24,
                                ),
                                CustomTextStyles(
                                  text: '(5 Learners Maximum)',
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
                              AppStrings.aUniqueAccountForEachLeaner.tr),
                      SizedBox(height: ScreenHelpers.isMobile ? 3.h : 20),
                      buildSubscriptionText(
                          text: AppStrings.accessToAllBZabcCourses.tr),
                      SizedBox(height: ScreenHelpers.isMobile ? 3.h : 20),
                      buildSubscriptionText(
                          text: AppStrings.sixSimultaneousLearners.tr),
                      SizedBox(height: ScreenHelpers.isMobile ? 3.h : 20),
                      buildSubscriptionText(
                          text: AppStrings.freedomToSwitchCoursesAnytime.tr),
                      SizedBox(height: ScreenHelpers.isMobile ? 3.h : 20),
                      buildSubscriptionText(
                          text: AppStrings.parentalAdminToolsAndReports.tr),
                      SizedBox(
                        height: ScreenHelpers.isMobile ? 5.h : 23.h,
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            right: ScreenHelpers.isMobile ? 20 : 8.w),
                        child: _privacyPolicy(),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: ScreenHelpers.isMobile ? 0 : 6, bottom: 6),
                        child: CustomTextStyles(
                          text: AppStrings.mySubscriptions.tr,
                          textColor: Colors.black,
                          fontSize: ScreenHelpers.isMobile ? 25.85.sp : 36,
                        ),
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceTiny
                          : ThemeHelper.verticalSpaceMedium,
                      SizedBox(
                        height: ScreenHelpers.isMobile ? 10.h : 15.h,
                      ),
                      Obx(() {
                        return Padding(
                          padding: EdgeInsets.only(
                              top: ScreenHelpers.isMobile ? 0 : 6, bottom: 6),
                          child: CustomTextStyles(
                            text: (controller.purchasedSubscriptions.isNotEmpty)
                                ? "${controller.purchasedSubscriptions[0].allowedStudents} " +
                                    AppStrings.learnerPlan.tr +
                                    " " +
                                    "\$${controller.purchasedSubscriptions[0].price}/${controller.purchasedSubscriptions[0].period}."
                                : "",
                            textColor: Colors.black,
                            fontSize: ScreenHelpers.isMobile ? 19.9.sp : 24,
                          ),
                        );
                      }),
                      Obx(() {
                        if (controller.purchasedSubscriptions.length > 1) {
                          return Padding(
                            padding: EdgeInsets.only(
                                top: ScreenHelpers.isMobile ? 0 : 6, bottom: 6),
                            child: CustomTextStyles(
<<<<<<< HEAD
                              text: (controller.purchasedSubscriptions.isNotEmpty)
=======
                              text: (controller
                                      .purchasedSubscriptions.isNotEmpty)
>>>>>>> review
                                  ? "${controller.purchasedSubscriptions[0].allowedStudents} " +
                                      AppStrings.learnerPlan.tr +
                                      " " +
                                      "\$${controller.purchasedSubscriptions[0].price}/${controller.purchasedSubscriptions[1].period}."
                                  : "",
                              textColor: Colors.black,
                              fontSize: ScreenHelpers.isMobile ? 19.9.sp : 24,
                            ),
                          );
                        } else {
                          return Container();
                        }
                      }),
                      SizedBox(
                        height: ScreenHelpers.isMobile ? 10.h : 15.h,
                      ),
                      Divider(
                        thickness: 1,
                        indent: 0,
                        color: ThemeColor.skyBlueColor.withOpacity(0.25),
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceSmallest
                          : ThemeHelper.verticalSpaceMediumX,
                      Obx(() {
                        return BorderedButton(
                          height: ScreenHelpers.isMobile ? 50 : 65,
                          backgroundColor:
                              controller.isCurrentSubscriptionPurchased()
                                  ? AppColors.disabledButtonBgColor
                                  : AppColors.colorPrimaryGreen,
                          borderWidth: 0,
                          onTap: () {
                            controller.navigateToSubscription();
                          },
                          child: ThemeText.subheading(
                            AppStrings.change.tr,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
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
            AppStrings.termsOfUse.tr,
            style: textStyle,
          ),
        ),
        const SizedBox(width: 20),
        InkWell(
          onTap: () => controller.launchInBrowser(AppConstants.privacyLink),
          child: Text(
            AppStrings.privacyPolicy.tr,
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
          size: ScreenHelpers.isMobile ? 22 : 25,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: ThemeText.headingThree(
            text,
            color: const Color(0xFF1b3f5e),
            fontSize: ScreenHelpers.isMobile ? 16 : 22,
            fontWeight: FontWeight.w400,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
