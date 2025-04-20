import 'dart:io';
import 'dart:math';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/core/widget/widgets/quickstart_steps_widget.dart';
import 'package:bzabcflutter/app/modules/register_child/controllers/register_child_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';

class RegisterChild extends BaseView<RegisterChildController> {
  RegisterChild({super.key});

  EdgeInsets get _safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget body(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: [
        Row(
          children: [
            isMobile
                ? SizedBox(
                    width: max(10.0, _safeAreaInsets.left),
                  )
                : Container(),
            isMobile
                ? Container(
                    height: double.infinity,
                    alignment: Alignment.center,
                    child: const QuickStartStepsWidget(
                      isActiveIndex: 2,
                      isVerticalList: false,
                    ),
                  )
                : Container(),
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                child: SizedBox(
                  width: double.infinity,
                  height: ScreenHelpers.isMobile ? 100.h : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      isMobile
                          ? Container()
                          : Container(
                              width: 65.w,
                              padding: const EdgeInsets.symmetric(horizontal: 20.0),
                              alignment: Alignment.center,
                              margin: const EdgeInsets.symmetric(
                                vertical: 50,
                              ),
                              child: const QuickStartStepsWidget(
                                isActiveIndex: 2,
                                isVerticalList: false,
                              ),
                            ),
                      isMobile
                          ? ThemeHelper.verticalSpaceSmall
                          : ThemeHelper.verticalSpaceLarge,
                      SizedBox(
                        width: ScreenHelpers.isMobile ? 70.w : 75.w,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                isMobile
                                    ? ThemeHelper.verticalSpaceSmaller
                                    : ThemeHelper.verticalSpaceMedium,
                                GetBuilder<RegisterChildController>(
                                    builder: (getxController) {
                                  return Container(
                                    padding: const EdgeInsets.only(right: 10.0),
                                    child: GestureDetector(
                                      onTap: () {
                                        controller
                                            .showPicturePickerDialog(context);
                                      },
                                      child: DottedBorder(
                                        color: AppColors.white,
                                        strokeWidth: 1,
                                        dashPattern: const [6, 6],
                                        radius: const Radius.circular(20),
                                        strokeCap: StrokeCap.square,
                                        borderType: BorderType.RRect,
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(20)),
                                          child: Container(
                                            height: ScreenHelpers.isMobile
                                                ? (MediaQuery.of(context)
                                                            .size
                                                            .width >
                                                        480)
                                                    ? 100
                                                    : 70
                                                : 14.w,
                                            width: ScreenHelpers.isMobile
                                                ? (MediaQuery.of(context)
                                                            .size
                                                            .width >
                                                        480)
                                                    ? 100
                                                    : 70
                                                : 14.w,
                                            decoration: getxController
                                                        .isProfilePicPathSet ==
                                                    true
                                                ? BoxDecoration(
                                                    color: ThemeColor.blueColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    image: DecorationImage(
                                                      image: FileImage(
                                                        File(getxController
                                                            .profilePicPath),
                                                      ),
                                                      fit: BoxFit.cover,
                                                    ))
                                                : const BoxDecoration(
                                                    color: ThemeColor.blueColor,
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                          'assets/images/upload_image_icon.png'),
                                                      fit: BoxFit.contain,
                                                    )),
                                          ),
                                        ),
                                      ),
                                    ),
<<<<<<< HEAD
                                    padding: const EdgeInsets.only(right: 10.0),
=======
>>>>>>> review
                                  );
                                }),
                                isMobile
                                    ? (MediaQuery.of(context).size.width > 480)
                                        ? ThemeHelper.verticalSpaceSmaller
                                        : ThemeHelper.verticalSpaceTiniest
                                    : ThemeHelper.verticalSpaceMedium,
                                InkWell(
                                  onTap: () {},
                                  child: CustomTextStyles(
                                    text: AppStrings.pictureTime.tr,
                                    fontSize: ScreenHelpers.isMobile ? 15 : 24,
                                    textColor: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                            isMobile
                                ? ThemeHelper.horizontalSpaceRegular
                                : ThemeHelper.horizontalSpaceLarge,
                            Expanded(child: SizedBox(
                              width: 30.w,
                              height: ScreenHelpers.isMobile ? 55 : 65,
                              child: FormInputFieldContainer(
                                focusNode: controller.nameFocusNode,
                                controller: controller.nameController,
                                backgroundColor: ThemeColor.blueColor,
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
                                hintText: AppStrings.childsFirstName.tr,
                                padding:
                                EdgeInsets.symmetric(horizontal: 16.5.w),
                                suffixIcon: Builder(
                                  builder: (c) {
                                    return Obx(
                                          () => controller
                                          .nameErrorText.value.isNotEmpty
                                          ? InkWell(
<<<<<<< HEAD
                                              child: const Padding(
                                                padding:
                                                    EdgeInsets.symmetric(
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
                                                  controller
                                                      .nameErrorText.value,
                                                );
                                              },
                                            )
                                          : const SizedBox(
                                              width: 0,
                                              height: 64,
                                            ),
=======
                                        child: const Padding(
                                          padding:
                                          EdgeInsets.symmetric(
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
                                            controller
                                                .nameErrorText.value,
                                          );
                                        },
                                      )
                                          : const SizedBox(
                                        width: 0,
                                        height: 64,
                                      ),
>>>>>>> review
                                    );
                                  },
                                ),
                              ),
                            ), ),
                            isMobile
                                ? (MediaQuery.of(context).size.width > 480
                                    ? ThemeHelper.horizontalSpaceMedium
                                    : ThemeHelper.horizontalSpaceTiniest)
                                : ThemeHelper.horizontalSpaceLarge,
                            Expanded(child:SizedBox(
                              width: ScreenHelpers.isSmallMobile ? 18.w : 15.w,
                              height: ScreenHelpers.isMobile ? 55 : 65,
                              child: FormInputFieldContainer(
                                focusNode: controller.ageFocusNode,
                                controller: controller.ageController,
                                borderColor: Colors.white.withOpacity(0.7),
                                borderWidth: 1,
                                borderRadius: 17,
                                backgroundColor: ThemeColor.blueColor,
                                underlineBorder: false,
                                labelTextStyle: ThemeStyle.subheadingStyle
                                    .copyWith(color: Colors.white),
                                hintText: AppStrings.age.tr,
                                textAlign: TextAlign.center,
                                onFieldSubmitted: (value) {},
                                textInputAction: TextInputAction.done,
                                keyboardType: TextInputType.number,
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                    ScreenHelpers.isMobile ? 5.w : 15.w),
                                suffixIcon: Builder(
                                  builder: (c) {
                                    return Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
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
                            ),),
                          ],
                        ),
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceLargeX
                          : ThemeHelper.verticalSpaceLarge,
                      Obx(
                        () => BorderedButton(
                          width: ScreenHelpers.isMobile ? 45.w : 55.w,
                          height: ScreenHelpers.isMobile ? 45 : 65,
                          backgroundColor: controller.canPushNext.value
                              ? ThemeColor.green00Color
                              : ThemeColor.greyA4Color,
                          borderWidth: 0,
                          onTap: () {
                            controller.canPushNext.value
                                ? controller.validate(context)
                                : null;
                          },
                          child: ThemeText.subheading(
                            controller.canPushNext.value
                                ? AppStrings.next.tr
                                : AppStrings.pleaseWait.tr,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: ScreenHelpers.isMobile ? 16 : 24,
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
                                  Get.toNamed(Routes.registerParent);
                                },
                            ),
                          ],
                        ),
                      ),
                      isMobile
                          ? ThemeHelper.verticalSpaceRegular
                          : ThemeHelper.verticalSpaceLarge,
                      isMobile
                          ? Container()
                          : const SizedBox(
                              height: 150,
                            )
                    ],
                  ),
                ),
              ),
            ),
          ],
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
