part of '../screen_layout.dart';

class DeviceUtils {
  final ScreenType screenType;
  final Size screenSize;
  final Orientation orientation;

  DeviceUtils(
      {required this.screenType,
      required this.screenSize,
      required this.orientation});
}

DeviceType getDeviceType() {
<<<<<<< HEAD
  DeviceType deviceType;
=======
  // ignore: no_leading_underscores_for_local_identifiers
  DeviceType _deviceType;
>>>>>>> review

  // Gets DeviceType
  if (kIsWeb) {
    deviceType = DeviceType.web;
  } else {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        deviceType = DeviceType.android;
        break;
      case TargetPlatform.iOS:
        deviceType = DeviceType.ios;
        break;
      case TargetPlatform.windows:
        deviceType = DeviceType.windows;
        break;
      case TargetPlatform.macOS:
        deviceType = DeviceType.mac;
        break;
      case TargetPlatform.linux:
        deviceType = DeviceType.linux;
        break;
      case TargetPlatform.fuchsia:
        deviceType = DeviceType.fuschia;
        break;
    }
  }

  return deviceType;
}

ScreenType getScreenType(BoxConstraints constraints) {
  late double deviceWidth;

  if (constraints.maxWidth < constraints.maxHeight) {
    deviceWidth = constraints.maxWidth;
  } else {
    deviceWidth = constraints.maxHeight;
  }

  if (kIsWeb) {
    deviceWidth = constraints.maxWidth;
  }

  // If no user defined definitions are passed through use the defaults
  if (deviceWidth > Device.screenTypeMinWidths[ScreenType.desktop]!) {
    return ScreenType.desktop;
  }

  if (deviceWidth > Device.screenTypeMinWidths[ScreenType.tablet]!) {
    return ScreenType.tablet;
  }

  if (deviceWidth < Device.screenTypeMinWidths[ScreenType.watch]!) {
    return ScreenType.watch;
  }

  return ScreenType.mobile;
}
