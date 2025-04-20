part of '../screen_layout.dart';

class Device {
  /// Device's BoxConstraints
  static late BoxConstraints boxConstraints;

  /// Device's Orientation
  static late Orientation orientation;

  /// Type of Device
  static late DeviceType deviceType;

  /// Type of Screen
  static late ScreenType screenType;

  /// Device's Height
  static late double height;

  /// Device's Width
  static late double width;

  /// Device's Aspect Ratio
  static double get aspectRatio {
<<<<<<< HEAD
    return WidgetsBinding.instance.window.physicalSize.aspectRatio;
=======
    return WidgetsBinding.instance.platformDispatcher.views.first.physicalSize.aspectRatio;
>>>>>>> review
  }

  /// Devices' Pixel Ratio
  static double get pixelRatio {
<<<<<<< HEAD
    return WidgetsBinding.instance.window.devicePixelRatio;
=======
    return WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
>>>>>>> review
  }

  /// Sets the Screen's size and Device's `Orientation`,
  /// `BoxConstraints`, `Height`, and `Width`
  static void setScreenSize(
      BoxConstraints constraints, Orientation currentOrientation) {
    // Sets boxconstraints and orientation
    boxConstraints = constraints;
    orientation = currentOrientation;

    // Sets screen width and height
    width = boxConstraints.maxWidth;
    height = boxConstraints.maxHeight;

    // Sets DeviceType

    deviceType = getDeviceType();

    // Sets ScreenType
    screenType = getScreenType(constraints);
  }

  static Map<ScreenType, double> screenTypeMinWidths = {
    ScreenType.watch: 100,
    ScreenType.mobile: 280,
    ScreenType.tablet: 600,
    ScreenType.desktop: 1050
  };
}

class Adaptive {
  /// Calculates the height depending on the device's screen size
  ///
  /// Eg: 20.h -> will take 20% of the screen's height
  static double h(num height) => height.h;

  /// Calculates the width depending on the device's screen size
  ///
  /// Eg: 20.h -> will take 20% of the screen's width
  static double w(num width) => width.w;

  /// Calculates the sp (Scalable Pixel) depending on the device's screen size
  static double sp(num scalablePixel) => scalablePixel.sp;
}


///The ScreenHelpers class provides utility methods to determine the type of device screen.
class ScreenHelpers {
  static bool get isSmallMobile => Get.width < 768;
  static bool get isMobile => (Device.screenType == ScreenType.mobile);
  static bool get isDesktop => (Device.screenType == ScreenType.desktop);
  static bool get isWatch => (Device.screenType == ScreenType.watch);
  static bool get isTablet => (Device.screenType == ScreenType.tablet);

  /// Is the [scaledWidth] larger than or equal to [name]?
  /// Defaults to false if the [name] cannot be found.
  static bool isLargerThan(ScreenType screenType) {
    if (Device.screenTypeMinWidths[screenType]! >
        Device.screenTypeMinWidths[Device.screenType]!) {
      return true;
    }

    return false;
  }

  static bool equals(ScreenType screenType) =>
      Device.screenTypeMinWidths[screenType]! ==
      Device.screenTypeMinWidths[Device.screenType]!;

  static isSmallerThan(ScreenType screenType) =>
      Device.screenTypeMinWidths[screenType]! <
      Device.screenTypeMinWidths[Device.screenType]!;
}
