import 'dart:math';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_avatar_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'kids_dashboard_actions_view.dart';

class KidsDashboardContainer extends StatelessWidget {
  const KidsDashboardContainer(
<<<<<<< HEAD
      {Key? key,
      this.user,
      required this.onAction,
      required this.headerContainerWithMaxSize,
      required this.bodyContainerWithMaxSize})
      : super(key: key);
=======
      {super.key,
        this.user,
        required this.onAction,
        required this.headerContainerWithMaxSize,
        required this.bodyContainerWithMaxSize});
>>>>>>> review

  final UserResponse? user;
  final Function(KidsDashboardAction action) onAction;
  final Widget Function(Size) headerContainerWithMaxSize;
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

    return Column(
      children: [
        _header(headerHeight),
        _body(100.h - headerHeight),
      ],
    );
  }

  Widget tabletLayout() {
    final headerHeight = 26.h;
    final footerHeight = 17.7.h;
    final bodyHeight = 100.h - headerHeight - footerHeight;

    return Column(
      children: [
        _header(headerHeight),
        _body(bodyHeight),
        _footerTablet(footerHeight)
      ],
    );
  }

  Widget _header(double height) {
    final minLeftPadding = ScreenHelpers.isMobile ? 3.5.h : 3.9.h;
    final leftPadding = max(safeAreaInsets.left, minLeftPadding);

    final avatarAspect = ScreenHelpers.isMobile ? 1.03 : 1.0;
    final avatarTopPadding = height * 0.07;
    final avatarHeight = height - avatarTopPadding;
    final avatarWidth = avatarHeight * avatarAspect;
    final contentSize = Size(100.w - leftPadding - avatarWidth, height);

    return Container(
      color: AppColors.appBarColor,
      height: height,
      padding: EdgeInsets.only(left: leftPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.only(top: avatarTopPadding),
            child: KidsDashboardAvatarView(
                maxSize: Size(avatarWidth, avatarHeight), user: user),
          ),
          headerContainerWithMaxSize(contentSize),
        ],
      ),
    );
  }

  Widget _body(double height) {
    return SizedBox(
      height: height,
      child: ScreenHelpers.isMobile ? _phoneBody(height) : _tabletBody(height),
    );
  }

  Widget _phoneBody(double height) {
    final minLeftPadding = 3.5.h;
    final leftPadding = max(safeAreaInsets.left, minLeftPadding);
    final avatarWidth = 39.h;
    final contentSize = Size(99.w - leftPadding - avatarWidth, height);

    return Row(
      children: [
        Container(
          width: avatarWidth,
          margin: EdgeInsets.only(left: leftPadding, top: 2.8.h),
          child: KidsDashboardActionsView(
              maxSize: Size(avatarWidth, height), onTapItem: onAction),
        ),
        bodyContainerWithMaxSize(contentSize),
      ],
    );
  }

  Widget _tabletBody(double height) {
    return bodyContainerWithMaxSize(Size(100.w, height));
  }

  Widget _footerTablet(double height) {
    return SizedBox(
        height: height,
        child: KidsDashboardActionsView(
            maxSize: Size(100.w, height),
            onTapItem: (action) => onAction(action)));
  }
}