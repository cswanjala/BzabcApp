part of '../screen_layout.dart';

extension DeviceExt on num {
  /// Calculates the height depending on the device's screen size
  ///
  /// Eg: 20.h -> will take 20% of the screen's height
  double get h => this * Device.height / 100;

  /// Calculates the width depending on the device's screen size
  ///
  /// Eg: 20.h -> will take 20% of the screen's width
  double get w => this * Device.width / 100;

  /// Calculates the sp (Scalable Pixel) depending on the device's pixel density
  double get sp =>
      this *
      (((h + w) + (Device.pixelRatio * Device.aspectRatio)) / 2.08) /
      100;
}

extension DeviceScaling on num {
  /// Calculates the height and width depending on the device's screen size
  /// with respect to given height in Adobexd mockup tab and mobile
  double get hTab => this * Get.height / 768;
  double get wTab => this * Get.width / 1024;
  double get hMob => this * Get.height / 428;
  double get wMob => this * Get.width / 926;

  double get fontR => this * Get.height / (ScreenHelpers.isMobile ? 428 : 768);

  double get fsp =>
      this *
      (((h + w) + (Device.pixelRatio * Device.aspectRatio)) / 2.08) /
      100;
}
