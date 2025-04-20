import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/modules/parent_dashboard/controllers/parent_dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class ParentDashboard extends BaseView<ParentDashboardController> {
  ParentDashboard({super.key});
<<<<<<< HEAD

  @override
  dynamic bottomNavigationBar(context) {
    return ScreenHelpers.isMobile ? null : controller.bottomNavBar();
  }
=======
>>>>>>> review

  @override
  dynamic bottomNavigationBar(context) => ScreenHelpers.isMobile ? null : controller.bottomNavBar();

  @override
<<<<<<< HEAD
  bool safeArea() {
    // 
    return true;
  }
=======
  dynamic appBarText() => AppStrings.dashboard.tr;

  @override
  bool safeArea() => true;
>>>>>>> review

  @override
  Widget body(BuildContext context) {
    FontSizer().init(context);
    return ClipRect(
      child: Obx(
            () => Column(
          children: [
            Expanded(
              child: Container(
                color: AppColors.pageBackground,
                child: Row(
                  children: [
                    if (ScreenHelpers.isMobile) _buildMobileNavBar(),
                    Expanded(
                      child: ClipRect(
                        child: Container(
<<<<<<< HEAD
                            decoration: const BoxDecoration(
                              color: Color(0xb8ffffff),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(22),
                                topRight: Radius.circular(22),
                              ),
=======
                          decoration: const BoxDecoration(
                            color: Color(0xb8ffffff),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(22),
                              topRight: Radius.circular(22),
>>>>>>> review
                            ),
                          ),
                          child: controller.iconScreenMap2.values
                              .toList()[controller.selectedIndex.value],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileNavBar() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        controller.navBarAssets.length,
            (index) => GestureDetector(
          child: controller.riveWidgets()[index],
          onTap: () => controller.onNavWidgetTapped(index),
        ),
      ),
    );
  }
}
