import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/modules/reset_password_success/controllers/reset_password_success_controller.dart';
import 'package:flutter/material.dart';

class ResetPasswordSuccessScreen
    extends BaseView<ResetPasswordSuccessController> {
  ResetPasswordSuccessScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.only(left: 20, top: 30, right: 20, bottom: 0),
        child: Text(
          'Excellent! A reset password link has been sent to your email and will be active for one hour.\nOnce you reset your password, return to the App to Sign In.',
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
}
