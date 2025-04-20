<<<<<<< HEAD
=======
// ignore_for_file: no_leading_underscores_for_local_identifiers

>>>>>>> review
part of '../screen_layout.dart';

/// most basic app screen state handles the screen orientations
/// and user can build portrait design in [buildPortraitLayout]
/// and landscape design in [buildLandscapeLayout]

abstract class AppWidgetState extends StatelessWidget
    implements BaseWidgetState {
  const AppWidgetState({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_context, boxConstraints) {
      DeviceUtils deviceUtils = DeviceUtils(
          screenType: Device.screenType,
          screenSize: Size(boxConstraints.maxWidth, boxConstraints.maxHeight),
          orientation: Device.orientation);

      if (deviceUtils.screenType == ScreenType.desktop) {
        return MediaQuery.of(context).orientation == Orientation.portrait
            ? buildDesktopPortraitLayout(context, deviceUtils)
            : buildDesktopLandscapeLayout(context, deviceUtils);
      } else if (deviceUtils.screenType == ScreenType.tablet) {
        return MediaQuery.of(context).orientation == Orientation.portrait
            ? buildTabletPortraitLayout(context, deviceUtils)
            : buildTabletLandscapeLayout(context, deviceUtils);
      } else {
        return MediaQuery.of(context).orientation == Orientation.portrait
            ? buildMobilePortraitLayout(context, deviceUtils)
            : buildMobileLandscapeLayout(context, deviceUtils);
      }
    });
  }

  @override
  Widget buildMobileLandscapeLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return buildMobilePortraitLayout(context, deviceUtils);
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return buildMobileLandscapeLayout(context, deviceUtils);
  }

  @override
  Widget buildTabletLandscapeLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return buildTabletPortraitLayout(context, deviceUtils);
  }

  @override
  Widget buildDesktopPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return buildTabletLandscapeLayout(context, deviceUtils);
  }

  @override
  Widget buildDesktopLandscapeLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return buildDesktopPortraitLayout(context, deviceUtils);
  }

  @override
  bool get isMobile => ScreenHelpers.isMobile;

  @override
  bool get isTablet => ScreenHelpers.isTablet;

  @override
  bool get isDesktop => ScreenHelpers.isDesktop;

  @override
  bool get isWatch => ScreenHelpers.isWatch;
}
