part of '../screen_layout.dart';

/// Provides `Context`, `Orientation`, and `ScreenType` parameters to the builder function
typedef ResponsiveLayoutType = Widget Function(
    BuildContext, Orientation, ScreenType);

/// A widget that gets the device's details like orientation and constraints
///
/// Usage: Wrap MaterialApp with this widget
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({super.key, required this.builder});

  /// Builds the widget whenever the orientation changes
  final ResponsiveLayoutType builder;

  @override
  Widget build(BuildContext context) {
    // ignore: no_leading_underscores_for_local_identifiers
    return LayoutBuilder(builder: (_context, constraints) {
      // ignore: no_leading_underscores_for_local_identifiers
      return OrientationBuilder(builder: (__context, orientation) {
        Device.setScreenSize(constraints, orientation);
        return builder(context, orientation, Device.screenType);
      });
    });
  }
}
