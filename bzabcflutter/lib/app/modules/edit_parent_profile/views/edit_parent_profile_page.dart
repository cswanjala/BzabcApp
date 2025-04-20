// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/core/circular_gradient_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/modules/edit_parent_profile/controllers/edit_parent_profile_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class EditParentProfilePage extends BaseView<EditParentProfileController> {
  @override
  final controller = Get.put(EditParentProfileController());

  EditParentProfilePage({super.key});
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
    return false;
  }

  @override
  Widget body(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.5.w),
      color: AppColors.pageBackground,
      child: Align(
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _avatarView(context),
                  SizedBox(
                      width: ScreenHelpers.isMobile
                          ? ScreenHelpers.isSmallMobile
                              ? 10
                              : 35
                          : 20),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        _inputsView(),
                      ],
                    ),
                  ),
                ],
              ),
              if (isMobile)
                const Padding(
                  padding: EdgeInsets.only(bottom: 12.0),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarView(BuildContext context) {
    final double viewWidth = ScreenHelpers.isMobile
        ? ScreenHelpers.isSmallMobile
            ? 33.w
            : 27.w
        : 30.w;
    final double offSet = ScreenHelpers.isMobile ? 12 : 10;
    return SizedBox(
      width: viewWidth,
      height: viewWidth,
      child: Stack(
        children: <Widget>[
          Positioned(
            top: offSet,
            right: offSet,
            left: 0,
            bottom: 0,
            child: GetBuilder<EditParentProfileController>(
                builder: (getxController) {
              return Container(
                //  width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    image: getxController.isProfilePicPathSet
                        ? DecorationImage(
                            image: FileImage(
                              File(getxController.profilePicPath),
                            ),
                            fit: BoxFit.cover,
                          )
                        : DecorationImage(
                            image: CachedNetworkImageProvider(
                              getxController.parentImage.value,
                            ),
                            fit: BoxFit.cover),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.imageBoxshadowColor,
                        blurRadius: 22.0,
                        spreadRadius: 22.0,
                      ),
                    ]),
              );
            }),
          ),
          Positioned(
            right: offSet,
            bottom: 0,
            left: 0,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                color: ThemeColor.blueLotusColor,
              ),
              padding: EdgeInsets.symmetric(vertical: 0.5.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    controller.initialProfile.name,
                    style: FontSizer.arialBold18?.copyWith(
                      color: Colors.white,
                      fontSize: 14.5.sp,
                    ),
                  ),
                  SizedBox(
                    height: 4.hMob,
                  ),
                  Text(
                    AppStrings.parent.tr,
                    style: FontSizer.arialNarrow14?.copyWith(
                      color: Colors.white,
                      fontSize: 13.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: CircularGradientButton(
              onPressed: () {
                controller.showPicturePickerDialog(context);
              },
              backgroundColor: ThemeColor.blueLotusColor,
              dimension: ScreenHelpers.isMobile ? 40 : 60,
              icon: Padding(
                padding: EdgeInsets.all(ScreenHelpers.isMobile ? 6 : 10.0),
                child: SvgPicture.asset(
                  "assets/svgs/edit-user.svg",
                  color: AppColors.white,
                  alignment: Alignment.center,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputsView() {
    Widget spacer = SizedBox(height: ScreenHelpers.isMobile ? 3.h : 5.h);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.width < 600 ? 10 : 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (isMobile) spacer,
          Row(
            children: <Widget>[
              Expanded(
                child: Obx(
                  () => _inputView(
                      controller.firstNameFocusNode,
                      controller.firstNameController,
                      AppStrings.firstName.tr,
                      controller.firstNameErrorText.value),
                ),
              ),
              SizedBox(
                width: isMobile ? 10 : 15,
              ),
              Expanded(
                child: Obx(
                  () => _inputView(
                      controller.lastNameFocusNode,
                      controller.lastNameController,
                      'Family Name',
                      controller.lastNameErrorText.value),
                ),
              ),
            ],
          ),
          spacer,
          Obx(
            () => _inputView(
                controller.emailFocusNode,
                controller.emailController,
                AppStrings.email.tr,
                controller.emailErrorText.value,
                keyboardType: TextInputType.emailAddress),
          ),
          spacer,
          Obx(
            () => _inputView(
                controller.passwordFocusNode,
                controller.passwordController,
                AppStrings.password.tr,
                controller.passwordErrorText.value,
                isSecure: true),
          ),
          spacer,
          _inputView(
            controller.phoneFocusNode,
            controller.phoneController,
            AppStrings.phoneNumber.tr,
            '',
            keyboardType: TextInputType.number,
            inputAction: TextInputAction.done,
          ),
          spacer,
          const SizedBox(
            height: 10.0,
          ),
          _actionButtons(),
        ],
      ),
    );
  }

  Widget _inputView(FocusNode? focusNode, TextEditingController? teController,
      String hintText, String errorText,
      {TextInputType? keyboardType,
      TextInputAction? inputAction,
      bool? isSecure}) {
    return FormInputFieldContainer(
      focusNode: focusNode,
      controller: teController,
      backgroundColor: AppColors.colorPurpleAlt,
      borderColor: Colors.white.withOpacity(0.2),
      borderWidth: 1,
      borderRadius: ScreenHelpers.isMobile ? 15 : 17,
      underlineBorder: false,
      textStyle: ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
      textAlign: TextAlign.center,
      onFieldSubmitted: (value) {},
      textInputAction: inputAction ?? TextInputAction.done,
      keyboardType: keyboardType ?? TextInputType.text,
      hintText: hintText,
      obscureText: isSecure ?? false,
      suffixIcon: errorText.isNotEmpty
          ? Builder(
              builder: (c) {
                return InkWell(
                  child: const Icon(
                    Icons.error,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                  onTap: () {
                    controller.showToolTip(
                      c,
                      errorText,
                    );
                  },
                );
              },
            )
          : null,
    );
  }

  Widget _actionButtons() {
    final textStyle = ThemeStyle.subheadingStyle
        .copyWith(color: Colors.white, fontWeight: FontWeight.w600);
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: _cancelButton(textStyle),
        ),
        const SizedBox(
          width: 18,
        ),
        Expanded(
          flex: 7,
          child: _deleteButton(textStyle),
        ),
        const SizedBox(
          width: 18,
        ),
        Expanded(
          flex: 5,
          child: _doneButton(textStyle),
        ),
      ],
    );
  }

  Widget _cancelButton(TextStyle textStyle) {
    return BorderedButton(
      height: 10.h,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
<<<<<<< HEAD
=======
      backgroundColor: AppColors.greySmallColor,
      borderWidth: 0,
      onTap: () {
        Get.back();
      },
>>>>>>> review
      child: Text(
        AppStrings.cancel.tr,
        style: textStyle,
      ),
      backgroundColor: AppColors.greySmallColor,
      borderWidth: 0,
      onTap: () {
        Get.back();
      },
    );
  }

  Widget _deleteButton(TextStyle textStyle) {
    return BorderedButton(
      height: 10.h,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
<<<<<<< HEAD
=======
      backgroundColor: AppColors.errorColor,
      borderWidth: 0,
      onTap: () {
        final context = Get.context;
        if (context != null) {
          _showDeleteAccountDialog(
            context,
          );
        }
      },
>>>>>>> review
      child: Text(
        AppStrings.deleteAccount.tr,
        style: textStyle,
      ),
      backgroundColor: AppColors.errorColor,
      borderWidth: 0,
      onTap: () {
        final context = Get.context;
        if (context != null) {
          _showDeleteAccountDialog(
            context,
          );
        }
      },
    );
  }

  Widget _doneButton(TextStyle textStyle) {
    return BorderedButton(
      height: 10.h,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
<<<<<<< HEAD
=======
      backgroundColor: AppColors.greenAlternate,
      borderWidth: 0,
      onTap: () {
        controller.validate();
      },
>>>>>>> review
      child: Text(
        AppStrings.done.tr,
        style: textStyle,
      ),
      backgroundColor: AppColors.greenAlternate,
      borderWidth: 0,
      onTap: () {
        controller.validate();
      },
    );
  }

  Future<void> _showDeleteAccountDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.transparent,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(
              side: BorderSide(color: Colors.black, width: 6),
              borderRadius: BorderRadius.all(Radius.circular(30.0))),
          contentPadding:
              const EdgeInsets.only(left: 30, top: 20, right: 30, bottom: 0),
          content: SizedBox(
            width: ScreenHelpers.isMobile ? 90.w : 70.w,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  ThemeText.headingFour(
                    AppStrings.accountDeletionConfirmation.tr,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                  const SizedBox(height: 26),
                  Text(
                    AppStrings.pleaseNoteDeletionText.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: ScreenHelpers.isMobile ? 13.sp : 14.sp,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.ifYouUnderstandText.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: ScreenHelpers.isMobile ? 15.sp : 16.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
          actionsPadding: EdgeInsets.only(
              left: 30,
              top: 10,
              right: 50,
              bottom: ScreenHelpers.isMobile ? 16 : 30),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: <Widget>[
            InkWell(
              onTap: () {
                if (!controller.isDeleteRequestLoading) {
                  Get.back();
                }
              },
              child: Container(
                padding:
                    const EdgeInsets.only(left: 16, top: 7, right: 16, bottom: 7),
                decoration: const BoxDecoration(
                    color: AppColors.disabledButtonBgColor,
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: Text(
                  AppStrings.cancel.tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenHelpers.isMobile ? 15 : 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 250,
              height: ScreenHelpers.isMobile ? 34 : 40,
              child: TextField(
                onChanged: (value) {
                  controller.conformDeletePassword = value;
                },
                obscureText: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.progressOrange,
                  hintText: AppStrings.enterPassword.tr,
                  hintStyle: TextStyle(
                      color: Colors.white,
                      fontSize: ScreenHelpers.isMobile ? 14 : 15,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          width: 1,
                          color: AppColors.colorDark.withOpacity(0.6))),
                  focusedBorder: const OutlineInputBorder(
                    borderSide:
                        BorderSide(width: 1, color: AppColors.colorRedPrimary),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus();
                if (!controller.isDeleteRequestLoading) {
                  controller.deleteAccount().then((error) {
                    if (error != null) {
                      _showPasswordErrorDialog(context, error);
                    } else {
                      _showDeleteAccountDoneDialog(context);
                    }
                  });
                }
              },
              child: Container(
                padding:
                    const EdgeInsets.only(left: 16, top: 7, right: 16, bottom: 7),
                decoration: const BoxDecoration(
                    color: AppColors.errorColor,
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: Text(
                  'Delete',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenHelpers.isMobile ? 15 : 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showDeleteAccountDoneDialog(
    BuildContext context,
  ) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.grey.withOpacity(0.8),
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5.0))),
          contentPadding:
              const EdgeInsets.only(left: 22, top: 22, right: 22, bottom: 6),
          content: SizedBox(
              width: 340,
              child: AutoSizeText(
                AppStrings.yourAccountSuccessfullyDeletedText.tr,
                style: TextStyle(fontSize: 18.sp, color: Colors.black),
                minFontSize: 12,
                maxLines: 10,
                overflow: TextOverflow.ellipsis,
              )),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            InkWell(
              onTap: () {
                controller.deleteTokenAndLogout();
              },
              child: Container(
                padding:
                    const EdgeInsets.only(left: 10, top: 4, right: 10, bottom: 4),
                decoration: const BoxDecoration(
                    color: AppColors.imageBorderColorPurpleIcon,
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: Text(
                  AppStrings.ok.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showPasswordErrorDialog(
      BuildContext context, String error) async {
    var autoCloseDialog = true;
    Future.delayed(const Duration(seconds: 5)).then((val) {
      if (autoCloseDialog) {
        Get.back();
      }
    });

    return showDialog<void>(
      context: context,
      barrierColor: Colors.grey.withOpacity(0.8),
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5.0))),
          contentPadding:
              const EdgeInsets.only(left: 22, top: 22, right: 22, bottom: 6),
          content: SizedBox(
            width: 340,
            height: 130,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Center(
                    child: Text(
                      error,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 3,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    autoCloseDialog = false;
                    Get.back();
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.only(left: 10, top: 4, right: 10, bottom: 4),
                    decoration: const BoxDecoration(
                        color: AppColors.imageBorderColorPurpleIcon,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: Text(
                      AppStrings.ok.tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  AppStrings.closeOnTapOkButtonText.tr,
                  style: const TextStyle(
                      color: AppColors.errorColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  PreferredSizeWidget? appBar(BuildContext context) {
    double barHeight = super.appBarHeight();
    return PreferredSize(
      preferredSize: Size.fromHeight(barHeight),
      child: AppBar(
        backgroundColor: AppColors.appBarColorAlt2,
        shadowColor: AppColors.appBarColor,
        titleSpacing: 0.0,
        title: Row(
          children: <Widget>[
            Expanded(
              child: Stack(
                fit: StackFit.loose,
                children: <Widget>[
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: barHeight,
                      alignment: Alignment.center,
                      child: ThemeText.headingFour(
                        AppStrings.myProfile.tr,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: barHeight,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(right: 20),
                          child: IconButton(
                              onPressed: () => controller.logout(context),
                              icon: const Icon(Icons.logout)),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        toolbarHeight: barHeight,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
    );
  }
}
