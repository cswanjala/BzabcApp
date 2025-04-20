import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/modules/add_learner_inside/controllers/add_learner_inside_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:screen_layout/screen_layout.dart';

class AddLearnerInside extends BaseView<AddLearnerInsideController> {
  AddLearnerInside({super.key});

  @override
  Widget body(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        width: double.infinity,
        height:ScreenHelpers.isMobile ? 100.h - 54 : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width:ScreenHelpers.isMobile ? 62.w : 75.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          controller.takePhoto(ImageSource.gallery);
                        },
                        child: Obx(
                          () => DottedBorder(
                            color: AppColors.white,
                            strokeWidth: 1,
                            dashPattern: const [6, 6],
                            radius: const Radius.circular(20),
                            strokeCap: StrokeCap.square,
                            borderType: BorderType.RRect,
                            child: Container(
                              height:ScreenHelpers.isMobile ? 12.w : 20.w,
                              width:ScreenHelpers.isMobile ? 12.w : 20.w,
                              // ignore: unrelated_type_equality_checks
                              decoration: controller.isProficPicPathSet == true
                                  ? BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      image: DecorationImage(
                                        image: FileImage(
                                          File(controller.profilePicPath.value),
                                        ),
                                        fit: BoxFit.cover,
                                      ))
                                  : null,
                            ),
                          ),
                        ),
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceRegular
                          : ThemeHelper.verticalSpaceMedium,
                      InkWell(
                        onTap: () {
                          controller.takePhoto(ImageSource.gallery);
                        },
                        child: CustomTextStyles(
                          text: AppStrings.addImage.tr,
                          fontSize: 15,
                          textColor: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  isMobile
                      ? ThemeHelper.horizontalSpaceMedium
                      : ThemeHelper.verticalSpaceLarge,
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height:ScreenHelpers.isMobile ? 55 : 65,
                          child: FormInputFieldContainer(
                            focusNode: controller.nameFocusNode,
                            controller: controller.nameController,
                            borderColor: const Color(0x33ffffff),
                            borderWidth: 1,
                            borderRadius: 17,
                            underlineBorder: false,
                            labelTextStyle: ThemeStyle.subheadingStyle
                                .copyWith(fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                            onFieldSubmitted: (value) {},
                            textInputAction: TextInputAction.done,
                            keyboardType: TextInputType.text,
                            hintText: AppStrings.name.tr,
                            padding: EdgeInsets.symmetric(
                                horizontal:ScreenHelpers.isMobile ? 12.5.w : 15.w),
                          ),
                        ),
                        isMobile
                            ? ThemeHelper.verticalSpaceRegular
                            : ThemeHelper.verticalSpaceMedium,
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            controller.showPicker(context);
                          },
                          child: AbsorbPointer(
                            absorbing: true,
                            child: SizedBox(
                              width: double.infinity,
                              height:ScreenHelpers.isMobile ? 55 : 65,
                              child: FormInputFieldContainer(
                                focusNode: controller.ageFocusNode,
                                controller: controller.ageController,
                                borderColor: const Color(0x33ffffff),
                                borderWidth: 1,
                                borderRadius: 17,
                                underlineBorder: false,
                                suffixIcon: const Icon(
                                  Icons.unfold_more,
                                  size: 24,
                                  color: Colors.white,
                                ),
                                labelTextStyle: ThemeStyle.subheadingStyle
                                    .copyWith(fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                                onFieldSubmitted: (value) {},
                                textInputAction: TextInputAction.done,
                                keyboardType: TextInputType.number,
                                hintText: AppStrings.age.tr,
                                padding: EdgeInsets.symmetric(
                                    horizontal:ScreenHelpers.isMobile ? 12.5.w : 15.w),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            isMobile
                ? ThemeHelper.verticalSpaceMedium
                : ThemeHelper.verticalSpaceLarge,
            BorderedButton(
              width:ScreenHelpers.isMobile ? 45.w : 55.w,
              height:ScreenHelpers.isMobile ? 55 : 65,
              backgroundColor: ThemeColor.green00Color,
              borderWidth: 0,
              onTap: () {
                Get.toNamed(Routes.chooseCourse);
              },
              child: ThemeText.subheading(
                AppStrings.addLearner.tr,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            isMobile
                ? ThemeHelper.verticalSpaceMedium
                : ThemeHelper.verticalSpaceMedium,
            InkWell(
              onTap: () {
                Get.toNamed(Routes.kidsDashboard);
              },
              child: ThemeText.subheading(
                AppStrings.noThanks.tr,
                color: const Color(0xFFFDA52A),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  String? appBarText() {
<<<<<<< HEAD
    // 
=======
    // : implement appBarText
>>>>>>> review
    return AppStrings.addLearner.tr;
  }

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return false;
  }
}
