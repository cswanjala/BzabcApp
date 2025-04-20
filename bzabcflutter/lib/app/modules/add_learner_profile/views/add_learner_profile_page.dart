// ignore_for_file: unused_element

import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/modules/add_learner_profile/controllers/add_learner_profile_controller.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

import '../../../core/values/theme_text.dart';

class AddLearnerProfilePage extends BaseView<AddLearnerProfileController> {
  AddLearnerProfilePage({super.key});

  @override
<<<<<<< HEAD
  bool safeArea() {
    // 
    return false;
  }
=======
  bool safeArea() => false;
>>>>>>> review

  @override
  Widget body(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
<<<<<<< HEAD
            Container(
              margin: EdgeInsets.symmetric(
                  horizontal: ScreenHelpers.isMobile ? 50 : 100),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.showPicturePickerDialog(context);
                    },
                    child: _addImageView(context),
                  ),
                  isMobile
                      ? ThemeHelper.horizontalSpaceRegular
                      : ThemeHelper.horizontalSpaceLarge,
                  SizedBox(
                    width: 35.w,
                    height: ScreenHelpers.isMobile ? 55 : 65,
                    child: FormInputFieldContainer(
                      focusNode: controller.nameFocusNode,
                      controller: controller.nameController,
                      backgroundColor: AppColors.appBarColor,
                      borderColor: Colors.white.withOpacity(0.7),
                      borderWidth: 1,
                      borderRadius: 17,
                      underlineBorder: false,
                      labelTextStyle: ThemeStyle.subheadingStyle
                          .copyWith(color: Colors.white),
                      textAlign: TextAlign.center,
                      onFieldSubmitted: (value) {},
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.text,
                      hintText: AppStrings.name.tr,
                      padding: EdgeInsets.symmetric(horizontal: 16.5.w),
                      suffixIcon: Builder(
                        builder: (c) {
                          return Obx(
                            () => controller.nameErrorText.value.isNotEmpty
                                ? InkWell(
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 16.0),
                                      child: Icon(
                                        Icons.error,
                                        color: Colors.redAccent,
                                        size: 25,
                                      ),
                                    ),
                                    onTap: () {
                                      controller.showToolTip(
                                        c,
                                        controller.nameErrorText.value,
                                      );
                                    },
                                  )
                                : const SizedBox(
                                    width: 0,
                                    height: 64,
                                  ),
                          );
                        },
                      ),
                    ),
                  ),
                  isMobile
                      ? (MediaQuery.of(context).size.width > 480
                          ? ThemeHelper.horizontalSpaceMedium
                          : ThemeHelper.horizontalSpaceTiniest)
                      : ThemeHelper.horizontalSpaceLarge,
                  SizedBox(
                    width: 18.w,
                    height: ScreenHelpers.isMobile ? 55 : 65,
                    child: FormInputFieldContainer(
                      focusNode: controller.ageFocusNode,
                      controller: controller.ageController,
                      borderColor: Colors.white.withOpacity(0.7),
                      borderWidth: 1,
                      borderRadius: 17,
                      backgroundColor: AppColors.appBarColor,
                      underlineBorder: false,
                      labelTextStyle: ThemeStyle.subheadingStyle
                          .copyWith(color: Colors.white),
                      hintText: AppStrings.age.tr,
                      textAlign: TextAlign.center,
                      onFieldSubmitted: (value) {
                        controller.onAgeSubmitter(value);
                      },
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.number,
                      padding: EdgeInsets.symmetric(
                          horizontal: ScreenHelpers.isMobile ? 5.w : 15.w),
                      suffixIcon: Builder(
                        builder: (c) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                child: const Icon(
                                  Icons.keyboard_arrow_up_sharp,
                                  color: Colors.white,
                                  size: 22,
                                ),
                                onTap: () {
                                  controller.incrementAge(c);
                                },
                              ),
                              InkWell(
                                child: const Icon(
                                  Icons.keyboard_arrow_down_sharp,
                                  color: Colors.white,
                                  size: 22,
                                ),
                                onTap: () {
                                  controller.decrementAge(c);
                                },
                              )
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
=======
            _buildProfileInfoSection(context),
>>>>>>> review
            Padding(
              padding: EdgeInsets.symmetric(vertical: 2.5.h),
              child: _buildDoneButton(context),
            ),
            SizedBox(height: ScreenHelpers.isMobile ? 20 : 40),
            _buildNoThanksButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfoSection(BuildContext context) {
    return Container(
<<<<<<< HEAD
=======
      margin: EdgeInsets.symmetric(horizontal: ScreenHelpers.isMobile ? 50 : 100),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => controller.showPicturePickerDialog(context),
            child: _buildImageView(),
          ),
          ScreenHelpers.isMobile ? ThemeHelper.horizontalSpaceRegular : ThemeHelper.horizontalSpaceLarge,
          SizedBox(
            width: 35.w,
            height: ScreenHelpers.isMobile ? 55 : 65,
            child: FormInputFieldContainer(
              focusNode: controller.nameFocusNode,
              controller: controller.nameController,
              backgroundColor: AppColors.appBarColor,
              borderColor: Colors.white.withOpacity(0.7),
              borderWidth: 1,
              borderRadius: 17,
              underlineBorder: false,
              labelTextStyle: ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
              textAlign: TextAlign.center,
              onFieldSubmitted: (value) {},
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.text,
              hintText: AppStrings.name.tr,
              padding: EdgeInsets.symmetric(horizontal: 16.5.w),
              suffixIcon: _buildNameSuffixIcon(),
            ),
          ),
          ScreenHelpers.isMobile ? (MediaQuery.of(context).size.width > 480 ? ThemeHelper.horizontalSpaceMedium : ThemeHelper.horizontalSpaceTiniest) : ThemeHelper.horizontalSpaceLarge,
          SizedBox(
            width: 18.w,
            height: ScreenHelpers.isMobile ? 55 : 65,
            child: FormInputFieldContainer(
              focusNode: controller.ageFocusNode,
              controller: controller.ageController,
              borderColor: Colors.white.withOpacity(0.7),
              borderWidth: 1,
              borderRadius: 17,
              backgroundColor: AppColors.appBarColor,
              underlineBorder: false,
              labelTextStyle: ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
              hintText: AppStrings.age.tr,
              textAlign: TextAlign.center,
              onFieldSubmitted: (value) => controller.onAgeSubmitter(value),
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.number,
              padding: EdgeInsets.symmetric(horizontal: ScreenHelpers.isMobile ? 5.w : 15.w),
              suffixIcon: _buildAgeSuffixIcon(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageView() {
    return Container(
>>>>>>> review
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      width: 150,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              width: double.infinity,
              height: double.infinity,
<<<<<<< HEAD
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.imageBoxshadowColor,
                      blurRadius: 22.0,
                      spreadRadius: 22.0,
                    ),
                  ]),
              child: Container(
                height: 150,
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                child: DottedBorder(
                  color: AppColors.white,
                  strokeWidth: 1,
                  dashPattern: const [6, 6],
                  radius: const Radius.circular(20),
                  strokeCap: StrokeCap.square,
                  borderType: BorderType.RRect,
                  child: GetBuilder<AddLearnerProfileController>(
                      builder: (getxController) {
                    return getxController.isProfilePicPathSet
                        ? Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(20)),
                                image: DecorationImage(
                                  image: FileImage(
                                    File(getxController.profilePicPath),
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: AppColors.imageBoxshadowColor,
                                    blurRadius: 22.0,
                                    spreadRadius: 22.0,
                                  ),
                                ]),
                          )
                        : Image.asset(
                          "assets/images/upload_image_icon.png",
                          fit: BoxFit.contain,
                        );
                  }),
=======
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.imageBoxshadowColor,
                    blurRadius: 22.0,
                    spreadRadius: 22.0,
                  ),
                ],
              ),
              child: DottedBorder(
                color: AppColors.white,
                strokeWidth: 1,
                dashPattern: const [6, 6],
                radius: const Radius.circular(20),
                strokeCap: StrokeCap.square,
                borderType: BorderType.RRect,
                child: GetBuilder<AddLearnerProfileController>(
                  builder: (getxController) {
                    return getxController.isProfilePicPathSet
                        ? Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          image: FileImage(File(getxController.profilePicPath)),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.imageBoxshadowColor,
                            blurRadius: 22.0,
                            spreadRadius: 22.0,
                          ),
                        ],
                      ),
                    )
                        : Image.asset(
                      "assets/images/upload_image_icon.png",
                      fit: BoxFit.contain,
                    );
                  },
>>>>>>> review
                ),
              ),
            ),
          ),
          ScreenHelpers.isMobile ? ThemeHelper.verticalSpaceSmall : ThemeHelper.verticalSpaceRegular,
          CustomTextStyles(
            text: AppStrings.pictureTime.tr,
            fontSize: 13.5.sp,
            textColor: AppColors.white,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
  Widget _inputsView(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.only(top: 20, bottom: 40, left: 20),
        child: Row(
          children: [
            Expanded(
              child: Obx(
                () => _inputView(
                    controller.nameFocusNode,
                    controller.nameController,
                    AppStrings.name.tr,
                    controller.nameErrorText.value),
              ),
            ),
            Container(
              width: 100,
              margin: const EdgeInsets.only(left: 20),
              child: Builder(
                builder: (c) {
                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      FocusScope.of(context).requestFocus(FocusNode());
                      controller.showPicker(c);
                    },
                    child: AbsorbPointer(
                      absorbing: true,
                      child: SizedBox(
                        width: !isMobile
                            ? 120
                            : 100.w > 800
                                ? 90
                                : 75,
                        height: ScreenHelpers.isMobile ? 50 : 65,
                        child: Obx(
                          () => _inputView(
                              controller.ageFocusNode,
                              controller.ageController,
                              AppStrings.age.tr,
                              controller.ageErrorText.value),
                        ),
                      ),
                    ),
                  );
                },
=======
  Widget _buildNameSuffixIcon() {
    return Builder(
      builder: (context) {
        return Obx(
              () => controller.nameErrorText.value.isNotEmpty
              ? InkWell(
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Icon(
                Icons.error,
                color: Colors.redAccent,
                size: 25,
              ),
            ),
            onTap: () => controller.showToolTip(context, controller.nameErrorText.value),
          )
              : const SizedBox(width: 0, height: 64),
        );
      },
    );
  }

  Widget _buildAgeSuffixIcon() {
    return Builder(
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              child: const Icon(
                Icons.keyboard_arrow_up_sharp,
                color: Colors.white,
                size: 22,
>>>>>>> review
              ),
              onTap: () => controller.incrementAge(context),
            ),
            InkWell(
              child: const Icon(
                Icons.keyboard_arrow_down_sharp,
                color: Colors.white,
                size: 22,
              ),
              onTap: () => controller.decrementAge(context),
            ),
          ],
        );
      },
    );
  }

<<<<<<< HEAD
  Widget _inputView(FocusNode? focusNode, TextEditingController? teController,
      String hintText, String errorText,
      {TextInputType? keyboardType, bool? isSecure}) {
    return SizedBox(
      height: ScreenHelpers.isMobile ? 44 : 75,
      child: FormInputFieldContainer(
        focusNode: focusNode,
        controller: teController,
        backgroundColor: AppColors.appBarColor,
        borderColor: Colors.white.withOpacity(0.2),
        borderWidth: 1,
        borderRadius: ScreenHelpers.isMobile ? 12 : 17,
        underlineBorder: false,
        labelTextStyle:
            ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
        textStyle: ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
        textAlign: TextAlign.center,
        onFieldSubmitted: (value) {},
        textInputAction: TextInputAction.next,
        keyboardType: keyboardType ?? TextInputType.text,
        hintText: hintText,
        obscureText: isSecure ?? false,
        suffixIcon: Builder(builder: (c) {
          return errorText.isNotEmpty
              ? InkWell(
                  child: const Icon(
                    Icons.error,
                    color: Colors.redAccent,
                    size: 22,
                  ),
                  onTap: () {
                    controller.showToolTip(
                      c,
                      errorText,
                    );
                  },
                )
              : const SizedBox(width: 0, height: 0);
        }),
      ),
    );
  }

  Widget _doneButton(BuildContext context) {
=======
  Widget _buildDoneButton(BuildContext context) {
>>>>>>> review
    return Obx(
          () => BorderedButton(
        width: ScreenHelpers.isMobile ? 55.w : 55.w,
        height: ScreenHelpers.isMobile ? 50 : 65,
        backgroundColor: controller.canAddLearnerPush.value ? ThemeColor.green00Color : ThemeColor.greyA4Color,
        borderWidth: 0,
        onTap: () {
          if (controller.canAddLearnerPush.value) {
            controller.validate();
          }
        },
        child: ThemeText.subheading(
          controller.canAddLearnerPush.value ? AppStrings.addLearner.tr : AppStrings.pleaseWait.tr,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildNoThanksButton() {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
<<<<<<< HEAD
      onTap: () {
        Get.back();
      },
=======
      onTap: () => Get.back(),
>>>>>>> review
      child: ThemeText.subheading(
        AppStrings.noThanks.tr,
        color: AppColors.colorAccent,
        fontWeight: FontWeight.w600,
<<<<<<< HEAD
        textDecoration: TextDecoration.underline,
=======
>>>>>>> review
      ),
    );
  }

  @override
  PreferredSizeWidget? appBar(BuildContext context) {
    double barHeight = ScreenHelpers.isMobile ? 54.0 : 80.0;
    return PreferredSize(
      preferredSize: Size.fromHeight(barHeight),
      child: AppBar(
        backgroundColor: AppColors.appBarColor,
        elevation: 10,
        shadowColor: AppColors.appBarColor,
        titleSpacing: 0.0,
        title: Row(
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.loose,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: barHeight,
                      alignment: Alignment.center,
                      child: ThemeText.headingFour(
                        AppStrings.addLearner.tr,
                        fontWeight: FontWeight.w700,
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
<<<<<<< HEAD
                              onPressed: () => controller.logout(context),
                              icon: const Icon(Icons.logout)),
=======
                            onPressed: () => controller.logout(context),
                            icon: const Icon(Icons.logout),
                          ),
>>>>>>> review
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
