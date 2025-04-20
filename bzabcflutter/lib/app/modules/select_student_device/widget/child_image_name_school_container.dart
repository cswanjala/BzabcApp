// ignore_for_file: deprecated_member_use

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/core/circular_gradient_button.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class StudentChildImageNameContainer extends StatefulWidget {
  final int studentId;
  final String studentImage;
  final String studentName;
  final String? studentSchoolName;
  final double? imageHeightWidth;
  final Function onTap;

  const StudentChildImageNameContainer(
      {super.key,
      required this.studentId,
      required this.studentImage,
      required this.studentName,
      this.studentSchoolName,
      this.imageHeightWidth,
      required this.onTap});

  @override
  State<StudentChildImageNameContainer> createState() =>
      _StudentChildImageNameContainerState();
}

class _StudentChildImageNameContainerState
    extends AppScreenState<StudentChildImageNameContainer> {
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Column(
      children: [
        Stack(
          fit: StackFit.loose,
          alignment: Alignment.bottomLeft,
          children: [
            Container(
              width: double.infinity,
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                      border: Border.all(
                        color: AppColors.imageBorderColorPurple,
                      ),
                      image: DecorationImage(
                          image: NetworkImage(widget.studentImage),
                          fit: BoxFit.cover),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.imageBoxshadowColor,
                          blurRadius: 22.0,
                          spreadRadius: 22.0,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: CircularGradientButton(
<<<<<<< HEAD
                  onPressed: () => Get.toNamed(Routes.editProfilePage,
=======
                  onPressed: () => Get.toNamed(Routes.EditProfilePage,
>>>>>>> review
                      arguments: widget.studentId),
                  icon: Padding(
                    padding: EdgeInsets.all(ScreenHelpers.isMobile ? 4 : 6.0),
                    child: SvgPicture.asset(
                      "assets/svgs/edit-user.svg",
                      color: AppColors.white,
                      alignment: Alignment.center,
                      fit: BoxFit.contain,
                    ),
                  )),
            ),
          ],
        ),
        isMobile
            ? ThemeHelper.verticalSpaceSmall
            : ThemeHelper.verticalSpaceRegular,
        ThemeText.headingOne(
          widget.studentName,
          color: Colors.white,
          fontWeight: FontWeight.w700,
          height: 1.0,
          fontSize:ScreenHelpers.isMobile ? 22 : 24,
          maxLines: 1,
          align: TextAlign.center,
        ),
      ],
    );
  }
}
