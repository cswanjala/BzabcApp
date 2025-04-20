import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/modules/login_verify_me/controllers/verify_me_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyMeScreen extends BaseView<VerifyMeController> {
  VerifyMeScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Obx(
        () => controller.isVerifycationSent.value ? _doneView() : _baseView());
  }

  @override
  String? appBarText() {
    return null;
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }

  Widget _baseView() {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Container(
              padding: const EdgeInsets.only(left: 20, top: 30, right: 20, bottom: 0),
              child: Text(
                'To sign into BZabc, please verify your account.\nClick to "Verify Me" below. A verification link will be emailed to you within a minute or two.\nOnce you have done so, you will be returned to the sign in page and you will be good to go.',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 24,
                  fontWeight: FontWeight.w500,
                  fontFamily: ThemeStyle.arialFontFamily,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BorderedButton(
              width: 210,
              height: isMobile ? 50 : 65,
              backgroundColor: ThemeColor.greyA4Color,
              borderWidth: 0,
              onTap: () {
                Get.back();
              },
              child: ThemeText.subheading(
                'CANCEL',
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              width: 130,
            ),
            BorderedButton(
              width: 210,
              height: isMobile ? 50 : 65,
              backgroundColor: ThemeColor.green00Color,
              borderWidth: 0,
              onTap: () {
                controller.verify();
              },
              child: ThemeText.subheading(
                'VERIFY ME',
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 30,
        ),
        RichText(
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
                    Get.offNamed(Routes.registerParent);
                  },
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 40,
        )
      ],
    );
  }

  Widget _doneView() {
    return Center(
      child: Container(
        padding: const EdgeInsets.only(left: 20, top: 30, right: 20, bottom: 0),
        child: Text(
          'Excellent! A verification link has been sent to you. Please click it, then sign in here once again.\nWe are now returning you to the Sign In screen.',
          style: TextStyle(
            fontSize: isMobile ? 18 : 24,
            fontWeight: FontWeight.w500,
            fontFamily: ThemeStyle.arialFontFamily,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
