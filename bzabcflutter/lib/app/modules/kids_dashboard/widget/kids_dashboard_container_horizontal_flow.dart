import 'dart:math';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_avatar_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'kids_dashboard_actions_view.dart';

class KidsDashboardContainerHorizontalFlow extends StatelessWidget {
  const KidsDashboardContainerHorizontalFlow(
<<<<<<< HEAD
      {Key? key,
=======
      {super.key,
>>>>>>> review
      this.user,
      required this.onAction,
      required this.bodyContainerWithMaxSize});

  final UserResponse? user;
  final Function(KidsDashboardAction action) onAction;
  final Widget Function(Size) bodyContainerWithMaxSize;
  EdgeInsets get safeAreaInsets {
    return Get.context?.mediaQueryPadding ?? EdgeInsets.zero;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ScreenHelpers.isMobile ? mobileLayout() : tabletLayout(),
    );
  }

  Widget mobileLayout() {
    final headerHeight = 40.54.h;
    final minLeftPadding = ScreenHelpers.isMobile ? 3.5.h : 3.9.h;
    final leftPadding = max(safeAreaInsets.left, minLeftPadding);

    final avatarAspect = ScreenHelpers.isMobile ? 1.03 : 1.0;
    final avatarTopPadding = headerHeight * 0.07;
    final avatarHeight = headerHeight - avatarTopPadding;
    final avatarWidth = avatarHeight * avatarAspect;
    final contentSize = Size(99.w - leftPadding - avatarWidth, 100.h);
    return Container(
      color: AppColors.appBarColor,
      padding: EdgeInsets.only(left: leftPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.only(top: avatarTopPadding),
            child: _navigationPanel(
              Size(avatarWidth, avatarHeight),
              Size(avatarWidth * 0.86, 100.h - headerHeight),
            ),
          ),
          bodyContainerWithMaxSize(contentSize),
        ],
      ),
    );
  }

  Widget tabletLayout() {
    final footerHeight = 17.7.h;
    final bodyHeight = 100.h - footerHeight;

    return Column(
      children: [
        //_header(headerHeight),
        _tabletBody(bodyHeight),
        _footerTablet(footerHeight)
      ],
    );
  }

  Widget _navigationPanel(Size avatarSize, Size navigationPanelSize) {
    final vSpacer = 2.7.h;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        KidsDashboardAvatarView(maxSize: avatarSize, user: user),
        SizedBox(height: vSpacer),
        KidsDashboardActionsView(
            maxSize: Size(navigationPanelSize.width,
                navigationPanelSize.height - 2 * vSpacer),
            onTapItem: onAction),
      ],
    );
  }

  Widget _tabletBody(double height) {
    return Row(
      children: [
        bodyContainerWithMaxSize(Size(100.w, height)),
      ],
    );
  }

  Widget _footerTablet(double height) {
    return SizedBox(
        height: height,
        child: KidsDashboardActionsView(
            maxSize: Size(100.w, height),
            onTapItem: (action) => onAction(action)));
  }
}
