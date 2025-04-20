import 'dart:math';

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class KidsDashboardAvatarView extends StatelessWidget {
  const KidsDashboardAvatarView({super.key, required this.maxSize, this.user});

  final UserResponse? user;
  final Size maxSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: maxSize.width,
      height: maxSize.height,
      child: user != null ? _userContent(user!) : Container(),
    );
  }

  Widget _userContent(UserResponse user) {
    return Stack(
      children: [
        SizedBox(
          width: double.maxFinite,
          child: ClipRRect(
            borderRadius: BorderRadius.all(
              Radius.circular(1.2.w),
            ),
            child: CachedNetworkImage(
              imageUrl: user.avatarSmall,
              width: maxSize.width,
              height: maxSize.height,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          width: maxSize.width,
          bottom: 0,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(1.2.w),
              bottomRight: Radius.circular(1.2.w),
            ),
            child: Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(vertical: 0.8.h),
              decoration: BoxDecoration(
                color: _getBgColor(user),
              ),
              child: Text(
                _getUserDisplayName(user),
                style: TextStyle(
                    color: AppColors.white,
                    fontSize: 15.5.sp,
                    fontWeight: FontWeight.w700,
                    overflow: TextOverflow.ellipsis),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _getBgColor(UserResponse user) {
    return user.isParentStudent
        ? AppColors.imageBorderColorPurpleIcon
        : AppColors.imageBorderColorYellow;
  }

  String _getUserDisplayName(UserResponse user) {
    var result = '';
    if (user.name.length <= (ScreenHelpers.isMobile ? 13 : 15)) {
      result = user.name;
    } else {
      result = user.name.substring(
            0,
            min(
              user.name.length,
              ScreenHelpers.isMobile ? 10 : 12,
            ),
          ) +
          "...";
    }
    return result;
  }
}
