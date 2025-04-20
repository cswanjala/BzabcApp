import 'package:get/get.dart';

import 'signin_menu.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

import 'get_started_layout.dart';

class LandingPageMenu extends AppWidgetState {
  const LandingPageMenu({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      height: MediaQuery.of(context).size.height,
      margin: ThemeHelper.getDeviceMargin(context, Position.bottom, 15),
      color: const Color(0xFF444B78),
      child: Column(
        children: [
          const Expanded(child: GetStartedLayout()),
          Expanded(
            child: SigninMenu(
              onSignIn: () {
                signInOnClick(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  void signInOnClick(context) {
    Get.toNamed(Routes.login);
  }
}
