import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/core/widget/widgets/quickstart_steps_widget.dart';
import 'package:bzabcflutter/app/modules/register_parent/controllers/register_parent_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterParent extends BaseView<RegisterParentController> {
  RegisterParent({super.key});

  EdgeInsets get _safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget body(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        isMobile
            ? SizedBox(
                width: max(10.0, _safeAreaInsets.left),
              )
            : Container(),
        isMobile
            ? const QuickStartStepsWidget(
                isActiveIndex: 1,
                isVerticalList: false,
              )
            : Container(),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Scaffold(
              resizeToAvoidBottomInset: true,
              backgroundColor: Colors.transparent,
              body: SingleChildScrollView(
                child: SizedBox(
                  width: double.infinity,
                  height: ScreenHelpers.isMobile ? 100.h - 54 : 100.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      isMobile
                          ? ThemeHelper.verticalSpaceLarge
                          : Container(
                              width: ScreenHelpers.isSmallMobile ? 40.w : 65.w,
                              padding: EdgeInsets.symmetric(
                                  horizontal: ScreenHelpers.isSmallMobile
                                      ? 10.0
                                      : 20.0),
                              alignment: Alignment.center,
                              margin: const EdgeInsets.symmetric(
                                vertical: 50,
                              ),
                              child: const QuickStartStepsWidget(
                                isActiveIndex: 1,
                                isVerticalList: false,
                              ),
                            ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: ScreenHelpers.isSmallMobile ? 50.w : 45.w,
                              height: ScreenHelpers.isMobile ? 55 : 65,
                              child: FormInputFieldContainer(
                                focusNode: controller.emailFocusNode,
                                controller: controller.emailController,
                                borderColor: const Color(0x33ffffff),
                                borderWidth: 1,
                                borderRadius: 17,
                                underlineBorder: false,
                                hintText: AppStrings.parentsEmail.tr,
                                // hintTextStyle: ThemeStyle.subheadingStyle
                                //     .copyWith(color: Colors.white, fontSize: 12),
                                textAlign: TextAlign.center,
                                onFieldSubmitted: (value) {},
                                textInputAction: TextInputAction.next,
                                keyboardType: TextInputType.emailAddress,
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                        ScreenHelpers.isMobile ? 12.5.w : 15.w),
                                suffixIcon: Builder(builder: (c) {
                                  return Obx(
                                    () => controller
                                            .emailErrorText.value.isNotEmpty
                                        ? InkWell(
                                            key: controller.iconKey,
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                vertical: ScreenHelpers.isMobile
                                                    ? 15.0
                                                    : 25.0,
                                                horizontal: 10.0,
                                              ),
                                              child: const Icon(
                                                Icons.error,
                                                color: Colors.redAccent,
                                                size: 22,
                                              ),
                                            ),
                                            onTap: () {
                                              controller.showToolTip(
                                                c,
                                                controller.emailErrorText.value,
                                              );
                                            },
                                          )
                                        : SizedBox(
                                            width: 0,
                                            height: ScreenHelpers.isMobile
                                                ? 60
                                                : 80,
                                          ),
                                  );
                                }),
                              ),
                            ),
                            isMobile
                                ? ThemeHelper.verticalSpaceMedium
                                : ThemeHelper.verticalSpaceLarge,
                            SizedBox(
                              width: ScreenHelpers.isSmallMobile ? 50.w : 45.w,
                              height: ScreenHelpers.isMobile ? 55 : 65,
                              child: FormInputFieldContainer(
                                focusNode: controller.passwordFocusNode,
                                controller: controller.passwordController,
                                borderColor: const Color(0x33ffffff),
                                borderWidth: 1,
                                borderRadius: 17,
                                underlineBorder: false,
                                obscureText: true,
                                hintText: AppStrings.chooseAPassword.tr,
                                // hintTextStyle: ThemeStyle.subheadingStyle
                                //     .copyWith(color: Colors.white, fontSize: 13),
                                textAlign: TextAlign.center,
                                onFieldSubmitted: (value) {},
                                textInputAction: TextInputAction.done,
                                keyboardType: TextInputType.visiblePassword,
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                        ScreenHelpers.isMobile ? 12.5.w : 15.w),
                                suffixIcon: Builder(builder: (c) {
                                  return Obx(
                                    () => controller
                                            .passwordErrorText.value.isNotEmpty
                                        ? InkWell(
                                            key: controller.iconKey,
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                vertical: ScreenHelpers.isMobile
                                                    ? 15.0
                                                    : 25.0,
                                                horizontal: 10.0,
                                              ),
                                              child: const Icon(
                                                Icons.error,
                                                color: Colors.redAccent,
                                                size: 22,
                                              ),
                                            ),
                                            onTap: () {
                                              controller.showToolTip(
                                                c,
                                                controller
                                                    .passwordErrorText.value,
                                              );
                                            },
                                          )
                                        : SizedBox(
                                            width: 0,
                                            height: ScreenHelpers.isMobile
                                                ? 60
                                                : 80,
                                          ),
                                  );
                                }),
                              ),
                            ),
                            isMobile
                                ? ThemeHelper.verticalSpaceLargeX
                                : ThemeHelper.verticalSpaceLarge,
                            Obx(
                              () => BorderedButton(
                                width: 45.w,
                                height: ScreenHelpers.isMobile ? 45 : 65,
                                backgroundColor: controller.canPushNext.value
                                    ? ThemeColor.green00Color
                                    : ThemeColor.greyA4Color,
                                borderWidth: 0,
                                onTap: () {
                                  controller.canPushNext.value
                                      ? controller.signUpCheckDetails()
                                      : null;
                                  // Navigator.pushNamed(context, Routes.RegisterChild);
                                },
                                child: Text(
                                  controller.canPushNext.value
                                      ? AppStrings.next.tr
                                      : AppStrings.pleaseWait.tr,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: ScreenHelpers.isMobile ? 16 : 24,
                                    fontFamily: ThemeStyle.arialFontFamily,
                                  ),
                                ),
                              ),
                            ),
                            isMobile
                                ? ThemeHelper.verticalSpaceMediumX
                                : ThemeHelper.verticalSpaceExtraLarge,
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: ScreenHelpers.isMobile ? 14 : 24,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: ThemeStyle.arialFontFamily,
                                  color: Colors.white,
                                ),
                                text: AppStrings.alreadyHaveAnAccount.tr + " ",
                                children: [
                                  TextSpan(
                                    text: AppStrings.signIn.tr,
                                    style: const TextStyle(
                                      color: Color(0xFFFDA52A),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.toNamed(Routes.login);
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ScreenHelpers.isMobile ? 0 : 150,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return ScreenHelpers.isMobile ? false : true;
  }
}
