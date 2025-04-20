import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/user_profile_view.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/modules/enrollments_choose_students/controllers/enrollments_choose_students_controller.dart';
import 'package:flutter/material.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class EnrollmentsChooseStudentsView
    extends BaseView<EnrollmentsChooseStudentsController> {
  EnrollmentsChooseStudentsView({super.key});

  @override
  dynamic appBarText() {
    return AppStrings.enrollments.tr;
  }

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);

    final grayTextStyle = TextStyle(
      fontFamily: 'Arial',
      fontSize: 16.sp,
      color: Colors.black,
    );
    final greenTextStyle = TextStyle(
      fontFamily: 'Arial',
      fontSize: 21.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.greenPrimary,
    );

    return Container(
      width: double.infinity,
      color: AppColors.blueBg2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${(controller.allowedStudents)}-Learner Plan',
                  style: grayTextStyle,
                ),
                SizedBox(
                  height: 1.5.h,
                ),
                Obx(() => RichText(
                      overflow: TextOverflow.fade,
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'You have used' ' ',
                        style: grayTextStyle,
                        children: [
                          TextSpan(
                            text: '${controller.choosedStudentsCount}',
                            style: greenTextStyle,
                          ),
                          TextSpan(
                            text: ' ' 'subsriptions in total',
                            style: grayTextStyle,
                          ),
                        ],
                      ),
                    )),
                Obx(() => RichText(
                      overflow: TextOverflow.fade,
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'You have' ' ',
                        style: grayTextStyle,
                        children: [
                          TextSpan(
                            text: '${controller.remainStudents}',
                            style: greenTextStyle,
                          ),
                          TextSpan(
                            text: ' ' 'subsriptions remaining',
                            style: grayTextStyle,
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          ),
          _buildLearnersWidget(context),
          Expanded(
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _actionButton(
                    text: 'Go Back',
                    bgColor: AppColors.disabledButtonBgColor,
                    borderColor: AppColors.disabledButtonBgColor,
                    textColor: AppColors.textColorGreyDark,
                    onTap: () => Get.back(),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Obx(
                    () => _actionButton(
                        text: 'Confirm',
                        bgColor: controller.isModifired.value
                            ? AppColors.greenPrimary
                            : AppColors.disabledButtonBgColor,
                        borderColor: controller.isModifired.value
                            ? AppColors.greenDark
                            : AppColors.disabledButtonBgColor,
                        textColor: Colors.white,
                        onTap: () {
                          if (controller.isModifired.value) {
                            Get.back(
                                result: controller.manuallyChoosedStudentsIds
                                    .toSet());
                          }
                        }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearnersWidget(context) {
    return SizedBox(
      height: ScreenHelpers.isMobile ? 30.h : 20.h,
      child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: controller.students.length,
          itemBuilder: (context, index) {
            return Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 2.w,
                ),
                child: _learnerWidget(controller.students[index]));
          }),
    );
  }

  Widget _learnerWidget(Assigned student) {
    final nameTextStyle = FontSizer.arialBold18?.copyWith(
      color: Colors.white,
      fontSize: ScreenHelpers.isTablet ? 14.sp : 12.sp,
    );

    final infoTextStyle = FontSizer.arialNarrow14?.copyWith(
      color: Colors.white,
      fontSize: ScreenHelpers.isTablet ? 12.sp : 10.sp,
    );
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => controller.studentSelected(student.id),
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 3, left: 3),
            child: UserProfileView(
              userId: student.id,
              avatarUrl: student.avatar ?? '',
              name: student.name ?? '',
              info: 'Home Study',
              nameTextStyle: nameTextStyle,
              infoTextStyle: infoTextStyle,
              bgColor: AppColors.imageBorderColorPurpleIcon,
              borderColor: AppColors.imageBorderColorPurpleIcon,
            ),
          ),
          Obx(
            () => Image.asset(
              controller.isAssignedStudent(student.id)
                  ? 'assets/icons/choose_on.png'
                  : 'assets/icons/choose_off.png',
              height: isMobile ? 20 : 26,
              alignment: Alignment.topCenter,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
      {required String text,
      required Color bgColor,
      required Color borderColor,
      required Color textColor,
      required void Function() onTap}) {
    final fontStyle = FontSizer.arialBold18?.copyWith(
      color: textColor,
      fontSize: 16.sp,
    );
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor,
            width: 1,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(12.0)),
          color: bgColor,
        ),
        width: ScreenHelpers.isMobile ? 120 : 140,
        height: ScreenHelpers.isMobile ? 34 : 40,
        child: Text(text, style: fontStyle),
      ),
    );
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }

  @override
  bool safeArea() {
    return false;
  }
}
