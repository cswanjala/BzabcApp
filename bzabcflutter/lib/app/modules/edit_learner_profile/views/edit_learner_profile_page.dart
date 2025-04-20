// ignore_for_file: deprecated_member_use

import 'dart:io';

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
import 'package:bzabcflutter/app/modules/edit_learner_profile/controllers/edit_learner_profile_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class EditLearnerProfilePage extends BaseView<EditLearnerProfileController> {
  EditLearnerProfilePage({super.key});

  // final controller = Get.put(EditLearnerProfileController());
  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  Widget body(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 4.1.w,
        right: 4.1.w,
      ),
      child: Container(
        // padding: EdgeInsets.symmetric(
        //     horizontal: ScreenHelpers.isMobile ? 3.w : 5.w),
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
                  children: <Widget>[
                    _avatarView(context),
                    SizedBox(width: ScreenHelpers.isMobile ? 35 : 20),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          _inputsView(),
                          // if (isMobile) _doneButton(context),
                        ],
                      ),
                    ),
                    SizedBox(width: ScreenHelpers.isMobile ? 35 : 20),
                  ],
                ),
                _doneButton(context)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _avatarView(BuildContext context) {
    final double viewWidth = ScreenHelpers.isMobile ? 28.w : 26.w;
    final double offSet = ScreenHelpers.isMobile ? 12 : 15;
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
            child: GetBuilder<EditLearnerProfileController>(
                builder: (getxController) {
              return Container(
                //width: double.infinity,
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
                              getxController.studentImage.value,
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
                  Obx(
                    () => Text(
                      controller.studentName.value,
                      style: FontSizer.arialBold18?.copyWith(
                        color: Colors.white,
                        fontSize: 14.5.sp,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 4.hMob,
                  ),
                  Text(
                    AppStrings.homeStudy.tr,
                    style: FontSizer.arialNarrow14?.copyWith(
                      color: Colors.white,
                      fontSize: 12.0.sp,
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
    Widget spacer = SizedBox(height: ScreenHelpers.isMobile ? 4.h : 6.h);
    return Container(
      // color: Colors.red,
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Obx(
            () => _inputView(
                controller.firstNameFocusNode,
                controller.firstNameController,
                AppStrings.firstName.tr,
                controller.firstNameErrorText.value),
          ),
          spacer,
          Obx(
            () => _inputView(
                controller.lastNameFocusNode,
                controller.lastNameController,
                AppStrings.lastName.tr,
                controller.lastNameErrorText.value),
          ),
          spacer,
          Obx(
            () => _inputView(
                controller.birthdayFocusNode,
                controller.birthdayController,
                AppStrings.birthday.tr,
                controller.birthdayErrorText.value,
                inputFormatter: [controller.dobFormatter]),
          ),
        ],
      ),
    );
  }

  Widget _inputView(FocusNode? focusNode, TextEditingController? teController,
      String hintText, String errorText,
      {TextInputType? keyboardType,
      bool? isSecure,
      List<TextInputFormatter>? inputFormatter}) {
    return FormInputFieldContainer(
      focusNode: focusNode,
      controller: teController,
      backgroundColor: AppColors.colorPurpleAlt,
      borderColor: Colors.white.withOpacity(0.2),
      borderWidth: 1,
      contentPadding: EdgeInsets.symmetric(
          horizontal: 25, vertical: ScreenHelpers.isMobile ? 0 : 20),
      borderRadius: ScreenHelpers.isMobile ? 15 : 17,
      underlineBorder: false,
      textStyle: ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
      textAlign: TextAlign.center,
      onFieldSubmitted: (value) {},
      textInputAction: TextInputAction.done,
      keyboardType: keyboardType ?? TextInputType.text,
      hintText: hintText,
      inputFormatters: inputFormatter ?? const [],
      obscureText: isSecure ?? false,
      suffixIcon: errorText.isNotEmpty
          ? Builder(
              builder: (c) {
                return InkWell(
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
                );
              },
            )
          : null,
    );
  }

  Widget _doneButton(BuildContext context) {
    return BorderedButton(
      width: ScreenHelpers.isMobile ? 43.w : 52.w,
      height: 10.h,
<<<<<<< HEAD
      child: Text(
        AppStrings.done.tr,
        style: titleText4White,
=======
      backgroundColor: AppColors.greenAlternate,
      borderWidth: 0,
      onTap: () {
        controller.validate(context);
      },
      child: Text(
        AppStrings.done.tr,
        style: titleText_4_white,
>>>>>>> review
      ),
      backgroundColor: AppColors.greenAlternate,
      borderWidth: 0,
      onTap: () {
        controller.validate(context);
      },
    );
  }

  @override
  PreferredSizeWidget? appBar(BuildContext context) {
    double barHeight = ScreenHelpers.isMobile ? 54.0 : 80.0;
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
                        AppStrings.editLearnerProfile.tr,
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
