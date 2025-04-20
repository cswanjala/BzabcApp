import 'package:bzabcflutter/app/core/widget/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';


class AppScreenLayout extends AppWidgetState {
  const AppScreenLayout({
    super.key,
    required this.children,
    this.includeHeader = false,
    this.onlyLogo = false,
    this.isLoggedIn = false,
    this.layoutType = LayoutTypes.rowColumnLayout,
    this.scrollController,
  });
  final List<Widget> children;
  final bool includeHeader;
  final bool isLoggedIn;
  final bool onlyLogo;
  final LayoutTypes layoutType;
  final ScrollController? scrollController;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    List<Widget> childrenWidgets = [
      if (includeHeader)
        Expanded(
            flex: 2,
            child: AppScreenHeader(
              isLoggedIn: isLoggedIn,
              onlyLogo: onlyLogo,
            )), ...children
    ];
    switch (layoutType) {
      case LayoutTypes.bothScrollable:
        return Column(
          children: [
            Expanded(
              child: Row(
                children: childrenWidgets,
              ),
            ),
          ],
        );
      case LayoutTypes.tabletScrollable:
        return Row(
          children: childrenWidgets,
        );
      case LayoutTypes.rowColumnLayout:
        return Row(
          children: childrenWidgets,
        );
      default:
        return Row(
          children: childrenWidgets,
        );
    }
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    List<Widget> childrenWidgets = [
      if (includeHeader && layoutType == LayoutTypes.rowColumnLayout)
        Expanded(
            flex: 2,
            child: AppScreenHeader(
              isLoggedIn: isLoggedIn,
              onlyLogo: onlyLogo,
            )), ...children
    ];
    switch (layoutType) {
      case LayoutTypes.bothScrollable:
        return Column(
          children: [
            if (includeHeader)
              Expanded(
                  flex: 2,
                  child: AppScreenHeader(
                    isLoggedIn: isLoggedIn,
                    onlyLogo: onlyLogo,
                  )),
            Expanded(
              flex: 13,
              child: ListView(
                physics: const ClampingScrollPhysics(),
                children: childrenWidgets,
              ),
            ),
          ],
        );

      case LayoutTypes.tabletScrollable:
        return Column(
          children: [
            if (includeHeader)
              Expanded(
                  flex: 2,
                  child: AppScreenHeader(
                    isLoggedIn: isLoggedIn,
                    onlyLogo: onlyLogo,
                  )),
            Expanded(
              flex: 13,
              child: ListView(
                controller: scrollController,
                physics: const ClampingScrollPhysics(),
                children: childrenWidgets,
              ),
            ),
          ],
        );

      case LayoutTypes.rowColumnLayout:
        return Column(
          children: childrenWidgets,
        );

      default:
        return Column(
          children: childrenWidgets,
        );
    }
  }
}

enum LayoutTypes {
  bothScrollable,
  tabletScrollable,
  rowColumnLayout,
}
