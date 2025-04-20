import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/image_text_container.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/widget/border_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class SigninMenu extends AppWidgetState {
  const SigninMenu({
<<<<<<< HEAD
    Key? key,
=======
    super.key,
>>>>>>> review
    required this.onSignIn,
  });

  final Function onSignIn;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Padding(
      padding: isMobile
          ? const EdgeInsets.only(top: 10.0, left: 10, right: 10)
          : const EdgeInsets.only(
              top: 20,
              bottom: 20,
              left: 40.0,
              right: 40.0,
            ),
      child: BorderContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 2,
              child: ImageTextContainer(
                image: Images.parents,
                text: AppStrings.parents.tr,
                isCircular: true,
                textColor: const Color(0xFF0087D0),
              ),
            ),
            Expanded(
              flex: 2,
              child: ImageTextContainer(
                image: Images.students,
                text: AppStrings.students.tr,
                isCircular: true,
                textColor: const Color(0xFF0087D0),
              ),
            ),
            Expanded(
              flex: 2,
              child: ImageTextContainer(
                image: Images.teachers,
                text: AppStrings.teachers.tr,
                isCircular: true,
                textColor: const Color(0xFF0087D0),
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: isMobile
                        ? ThemeText.caption(
                            AppStrings.iAlreadyHaveAnAccount.tr,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFA4A3A1),
                          )
                        : ThemeText.body(
                            AppStrings.iAlreadyHaveAnAccount.tr,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFA4A3A1),
                          ),
                  ),
                  isMobile
                      ? ThemeHelper.verticalSpaceMedium
                      : ThemeHelper.verticalSpaceMedium,
                  BorderedButton(
<<<<<<< HEAD
                    child: ThemeText.body(
                      AppStrings.signIn.tr,
                      color: const Color(0xFF1CBA62),
                      fontWeight: FontWeight.w900,
                      align: TextAlign.center,
                    ),
=======
>>>>>>> review
                    onTap: () {
                      onSignIn();
                    },
                    height:ScreenHelpers.isMobile ? 5.9.w : 7.0.w,
                    width:ScreenHelpers.isMobile ? 20.0.w : 24.5.w,
                    margin: EdgeInsets.only(
                      top: 1.7.w,
                    ),
                    child: ThemeText.body(
                      AppStrings.signIn.tr,
                      color: const Color(0xFF1CBA62),
                      fontWeight: FontWeight.w900,
                      align: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
