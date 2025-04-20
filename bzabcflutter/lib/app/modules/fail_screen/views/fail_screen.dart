// ignore_for_file: deprecated_member_use

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/fail_screen/controllers/fail_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class FailScreen extends BaseView<FailScreenController> {
  FailScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Container(
      margin: isMobile
          ? const EdgeInsets.only(
              top: ThemeHelper.largeXSpace * 2,
              bottom: ThemeHelper.largeXSpace * 2,
              right: ThemeHelper.largeXSpace * 4,
              left: ThemeHelper.largeXSpace * 4)
          : const EdgeInsets.all(ThemeHelper.largeXSpace * 5),
<<<<<<< HEAD
=======
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 30.0,
          )
        ],
      ),
>>>>>>> review
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        margin: const EdgeInsets.all(12.0),
        child: Container(
          margin: const EdgeInsets.all(12),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    isMobile
                        ? Image.asset(
                            Images.credentialError,
                            scale: 3,
                          )
                        : Image.asset(Images.credentialError),
                    Center(
                      child: Text(
                        Get.arguments,
                        textScaleFactor: ScreenHelpers.isMobile ? 1.2 : 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () => Get.back(),
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: ThemeHelper.largeXSpace),
                  // padding: EdgeInsets.all(15),
                  height: ScreenHelpers.isMobile ? 55.0 : 83.0,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: const Color(0xFFFFA606),
                  ),
                  child: ThemeText.headingFour(
                    AppStrings.tryAgain.tr,
                    color: const Color(0xFF0330FA),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
<<<<<<< HEAD
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 30.0,
          )
        ],
      ),
=======
>>>>>>> review
    );
  }
}
