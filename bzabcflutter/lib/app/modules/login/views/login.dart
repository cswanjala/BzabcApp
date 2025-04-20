import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/check_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/modules/login/controllers/login_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class LoginScreen extends BaseView<LoginController> {
  LoginScreen({super.key});

  @override
  Widget body(BuildContext context) {
<<<<<<< HEAD
    // double topPadding = ThemeHelper.tiniestSpace;
    // double dpiHeight = Get.height * (Get.context?.devicePixelRatio ?? 0);

    return SingleChildScrollView(
      reverse: true,
      child: Container(
        width: 100.w,
        margin:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        height: ScreenHelpers.isMobile ? null : 80.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(height: 3.h),
            SizedBox(
              width: 55.w,
              //   height: ScreenHelpers.isMobile ? 50 : 65,
              child: FormInputFieldContainer(
                contentPadding:
                    EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                focusNode: controller.emailFocusNode,
                controller: controller.emailController,
                borderColor: const Color(0x33ffffff),
                borderWidth: 1,
                borderRadius: 17,
                underlineBorder: false,
                textAlign: TextAlign.center,
                onFieldSubmitted: (value) {},
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                hintText: AppStrings.usernameEmailAddress.tr,
                suffixIcon: Builder(builder: (c) {
                  return Obx(
                    () => controller.emailErrorText.value.isNotEmpty
                        ? InkWell(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: ScreenHelpers.isMobile ? 15.0 : 25.0,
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
                        : Container(
                            width: 0,
                            //  height: ScreenHelpers.isMobile ? 60 : 80,
                          ),
                  );
                }),
              ),
            ),
            SizedBox(height: isMobile ? 3.h : 5.h),
            SizedBox(
              width: 55.w,
              //   height: ScreenHelpers.isMobile ? 50 : 75,
              child: FormInputFieldContainer(
                contentPadding:
                    EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                focusNode: controller.passwordFocusNode,
                controller: controller.passwordController,
                borderColor: const Color(0x33ffffff),
                borderWidth: 1,
                borderRadius: 17,
                underlineBorder: false,
                textAlign: TextAlign.center,
                onFieldSubmitted: (value) {},
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.text,
                hintText: AppStrings.password.tr,
                obscureText: true,
                suffixIcon: Builder(builder: (c) {
                  return Obx(
                    () => controller.passwordErrorText.value.isNotEmpty
                        ? InkWell(
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                //   vertical: ScreenHelpers.isMobile ? 15.0 : 25.0,
                                horizontal: 10.0,
                              ),
                              child: Icon(
                                Icons.error,
                                color: Colors.redAccent,
                                //   size: 22,
                              ),
                            ),
                            onTap: () {
                              controller.showToolTip(
                                c,
                                controller.passwordErrorText.value,
                              );
                            },
                          )
                        : Container(
                            width: 0,
                            //   height: ScreenHelpers.isMobile ? 60 : 80,
                          ),
                  );
                }),
              ),
            ),
            SizedBox(height: isMobile ? 2.h : 5.h),
            SizedBox(
              width: 55.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Obx(
                    () => CheckButton(
                      onPressed: (value) {
                        controller.onChecked();
                      },
                      isChecked: controller.rememberMe.value,
                      title: AppStrings.rememberMe.tr,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        top: ScreenHelpers.isMobile ? 12 : 15.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        controller.checkResetDetails();
                      },
                      child: ThemeText.headingFour2(
                        AppStrings.forgotPassword.tr.toLowerCase(),
                        color: AppColors.colorAccent,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                        fontSize: ScreenHelpers.isMobile ? 17 : 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            isMobile
                ? ThemeHelper.verticalSpaceRegular
                : ThemeHelper.verticalSpaceExtraLarge,
            SizedBox(
              width: ScreenHelpers.isMobile ? 55.w : 55.w,
              height: ScreenHelpers.isMobile ? 10.h : 8.h,
              child: Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => BorderedButton(
                        width: double.infinity,
                        // height: ScreenHelpers.isMobile ? 50 : 65,
                        child: ThemeText.subheading(
                          controller.canSignInPush.value
                              ? AppStrings.signIn.tr
                              : 'Signing In...',
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        backgroundColor: controller.canSignInPush.value
                            ? ThemeColor.green00Color
                            : ThemeColor.greyA4Color,
                        borderWidth: 0,
                        onTap: () {
                          controller.canSignInPush.value
                              ? controller.checkLoginDetails()
                              : null;
                        },
                      ),
                    ),
                  ),
                  ThemeHelper.horizontalSpaceRegular,
                  AspectRatio(
                    aspectRatio: 1,
                    child: InkWell(
                      onTap: () {
                        Get.toNamed(Routes.qrCodeGenerate);
                      },
                      child: SvgPicture.asset(
                        "assets/svgs/QRCode-icon.svg",
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                  )
                ],
              ),
            ),
            isMobile
                ? ThemeHelper.verticalSpaceRegular
                : ThemeHelper.verticalSpaceMedium,
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: ScreenHelpers.isMobile ? 16 : 24,
                  fontWeight: FontWeight.w500,
                  fontFamily: ThemeStyle.arialFontFamily,
                  color: Colors.white,
                ),
                text: AppStrings.dontHaveAnAccount.tr + " ",
                children: [
                  TextSpan(
                    text: AppStrings.signUp.tr,
                    style: const TextStyle(
                      color: Color(0xFFFDA52A),
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.toNamed(Routes.registerParent);
                      },
                  ),
                ],
              ),
            ),
          ],
=======
    final isMobile = ScreenHelpers.isMobile;
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      width: 100.w,
      height: isMobile ? null : 80.h,
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Align(
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 3.h),
              _buildEmailField(context, isMobile),
              SizedBox(height: isMobile ? 3.h : 5.h),
              _buildPasswordField(context, isMobile),
              SizedBox(height: isMobile ? 2.h : 5.h),
              _buildRememberMeRow(isMobile),
              SizedBox(height: isMobile ? 2.h : 5.h),
              _buildSignInRow(isMobile),
              SizedBox(height: isMobile ? 3.h : 5.h),
              _buildSignUpText(isMobile),
            ],
          ),
>>>>>>> review
        ),
      ),
    );
  }

  Widget _buildEmailField(BuildContext context, bool isMobile) {
    return SizedBox(
      width: 55.w,
      child: FormInputFieldContainer(
        contentPadding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        focusNode: controller.emailFocusNode,
        controller: controller.emailController,
        borderColor: const Color(0x33ffffff),
        borderWidth: 1,
        borderRadius: 17,
        underlineBorder: false,
        textAlign: TextAlign.center,
        textInputAction: TextInputAction.next,
        keyboardType: TextInputType.emailAddress,
        hintText: AppStrings.usernameEmailAddress.tr,
        suffixIcon: Builder(
          builder: (context) {
            return Obx(() {
              return controller.emailErrorText.value.isNotEmpty
                  ? InkWell(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: isMobile ? 15.0 : 25.0,
                    horizontal: 10.0,
                  ),
                  child: const Icon(
                    Icons.error,
                    color: Colors.redAccent,
                    size: 22,
                  ),
                ),
                onTap: () {
                  controller.showToolTip(context, controller.emailErrorText.value);
                },
              )
                  : Container(width: 0);
            });
          },
        ),
      ),
    );
  }

  Widget _buildPasswordField(BuildContext context, bool isMobile) {
    return SizedBox(
      width: 55.w,
      child: FormInputFieldContainer(
        contentPadding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        focusNode: controller.passwordFocusNode,
        controller: controller.passwordController,
        borderColor: const Color(0x33ffffff),
        borderWidth: 1,
        borderRadius: 17,
        underlineBorder: false,
        textAlign: TextAlign.center,
        textInputAction: TextInputAction.done,
        keyboardType: TextInputType.text,
        hintText: AppStrings.password.tr,
        obscureText: true,
        suffixIcon: Builder(
          builder: (context) {
            return Obx(() {
              return controller.passwordErrorText.value.isNotEmpty
                  ? InkWell(
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.0),
                  child: Icon(
                    Icons.error,
                    color: Colors.redAccent,
                  ),
                ),
                onTap: () {
                  controller.showToolTip(context, controller.passwordErrorText.value);
                },
              )
                  : Container(width: 0);
            });
          },
        ),
      ),
    );
  }

  Widget _buildRememberMeRow(bool isMobile) {
    return SizedBox(
      width: 55.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
                () => CheckButton(
              onPressed: (value) {
                controller.onChecked();
              },
              isChecked: controller.rememberMe.value,
              title: AppStrings.rememberMe.tr,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: isMobile ? 12 : 15.0),
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                controller.checkResetDetails();
              },
              child: ThemeText.headingFour2(
                AppStrings.forgotPassword.tr.toLowerCase(),
                color: AppColors.colorAccent,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
                fontSize: isMobile ? 17 : 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInRow(bool isMobile) {
    return SizedBox(
      width: 55.w,
      height: isMobile ? 10.h : 8.h,
      child: Row(
        children: [
          Expanded(
            child: Obx(
                  () => BorderedButton(
                width: double.infinity,
                backgroundColor: controller.canSignInPush.value
                    ? ThemeColor.green00Color
                    : ThemeColor.greyA4Color,
                borderWidth: 0,
                onTap: () {
                  if (controller.canSignInPush.value) {
                    controller.checkLoginDetails();
                  }
                },
                child: ThemeText.subheading(
                  controller.canSignInPush.value
                      ? AppStrings.signIn.tr
                      : 'Signing In...',
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          ThemeHelper.horizontalSpaceRegular,
          AspectRatio(
            aspectRatio: 1,
            child: InkWell(
              onTap: () {
                Get.toNamed(Routes.qrCodeGenerate);
              },
              child: SvgPicture.asset(
                "assets/svgs/QRCode-icon.svg",
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignUpText(bool isMobile) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: isMobile ? 16 : 24,
          fontWeight: FontWeight.w500,
          fontFamily: ThemeStyle.arialFontFamily,
          color: Colors.white,
        ),
        text: AppStrings.dontHaveAnAccount.tr + " ",
        children: [
          TextSpan(
            text: AppStrings.signUp.tr,
            style: const TextStyle(
              color: Color(0xFFFDA52A),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Get.toNamed(Routes.RegisterParent);
              },
          ),
        ],
      ),
    );
  }

  @override
  String? appBarText() => AppStrings.login.tr;

  @override
  List<Widget> appBarActions(BuildContext context) => [Container(width: 5.w)];

  @override
  bool safeArea() => false;

  @override
  bool resizeToAvoidBottomInset() => false;
}
