import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class SideMenu extends AppWidgetState {
  const SideMenu({super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      width: 100.w * (isMobile ? 0.065 : 0.05),
      decoration: BoxDecoration(
        color: AppColors.sideMenu,
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 100.w * 0.035,
          ),
          RotatedBox(
            quarterTurns: -45,
            child: ThemeText.body(
              'Menu',
              fontSize: 100.w * 0.02,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
          Container()
        ],
      ),
    );
  }
}
