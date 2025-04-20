import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/widget/custom_background.dart';
import 'package:bzabcflutter/app/modules/splash/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

/// SplashScreen
/// Initial splash/loading screen
class SplashScreen extends BaseView<SplashController> {
  SplashScreen({super.key});

  /// Determines if the view should have a safe area
  /// it determines if the widget should avoid operating system
  /// interfaces like the notification bar or the iphone notch
  @override
  bool safeArea() {
    return false;
  }

  @override
  Widget body(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: const EdgeInsets.all(ThemeHelper.largeXSpace),
        child: RiveAnimation.asset(
          RiveFiles.bzabctvLogoChrome,
          controllers: [controller.animationController],
          // onInit: (artboard) {
          //   controller.systemSounds.playInitial();
          // },
        ),
      ),
    );
  }
}
