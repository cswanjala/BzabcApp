import 'package:bzabcflutter/app/constants/app_constants.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/downloads/controllers/downloads_controller.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/material.dart';

class DownloadsView extends BaseView<DownloadsController> {
  DownloadsView({super.key});

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
    // : implement safeArea
>>>>>>> review
    return false;
  }

  @override
  Widget body(BuildContext context) {
    return Container(
      color: const Color(0xFF514FF6),
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () =>
                {controller.launchInBrowser(AppConstants.appStoreLink)},
            child: Text(
                'You don’t have any downloads yet. \nPlease login to the website to select downloads.',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }

  @override
  dynamic appBarText() {
    return AppStrings.downloads.tr;
  }
}
