import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/fliping_switch.dart';
import 'package:bzabcflutter/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/dashboard/widget/dashboard_nav_menu.dart';
import 'package:bzabcflutter/app/modules/learners/widget/learners_nav_menu.dart';

class DashboardNav extends BaseView<DashboardController> {
  DashboardNav({super.key});

  @override
  Widget body(BuildContext context) {
    final isMobile = ScreenHelpers.isMobile;

    return Column(
      children: [
        SizedBox(height: isMobile ? 8 : 30),
        Center(
          child: FlippingSwitch(
            color: AppColors.colorPrimaryGreen,
            backgroundColor: AppColors.darkBlue,
            leftLabel: AppStrings.adultZone.tr,
            rightLabel: AppStrings.learnerZone.tr,
            width: isMobile ? 50.w : 60.w,
            height: isMobile ? 54 : 64,
            onChanged: (value) {
              controller.controller.index = value ? 0 : 1;
            },
          ),
        ),
        SizedBox(height: isMobile ? 16 : 50),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
<<<<<<< HEAD
            child: TabBarView(controller: controller.controller, children: [
              const DashboardNavMenu(),
              MyLearnersView(),
            ]),
=======
            child: TabBarView(
              controller: controller.controller,
              children: [
                const DashboardNavMenu(),
                MyLearnersView(),
              ],
            ),
>>>>>>> review
          ),
        ),
      ],
    );
  }

  @override
  String? appBarText() {
    return '${controller.heading.value.tr} - Dashboard';
  }

  @override
  bool safeArea() {
<<<<<<< HEAD
    // 
=======
>>>>>>> review
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
