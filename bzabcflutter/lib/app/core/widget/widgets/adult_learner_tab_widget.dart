// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class AdultLearnerTabWidget extends StatefulWidget {
  bool selectionColorA;
  bool selectionColorB;
  AdultLearnerTabWidget(
      {this.selectionColorA = true, this.selectionColorB = false, super.key});

  @override
  _AdultLearnerTabWidgetState createState() => _AdultLearnerTabWidgetState();
}

class _AdultLearnerTabWidgetState
    extends AppScreenState<AdultLearnerTabWidget> {
  // bool selectionColorA = true;
  // bool selectionColorB = false;

  @override
  void initState() {
    widget.selectionColorA = !widget.selectionColorB;
    super.initState();
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      height:ScreenHelpers.isMobile ? 50 : 80,
      width:ScreenHelpers.isMobile ? 420 : 540,
      decoration: BoxDecoration(
          color: AppColors.appBarColor,
          borderRadius: BorderRadius.circular(14)),
      child: Center(
        child: Row(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  widget.selectionColorA = true;
                  widget.selectionColorB = false;
                });
                Get.toNamed(Routes.dashboardNav);
              },
              child: Container(
                height:ScreenHelpers.isMobile ? 60 : 70,
                width:ScreenHelpers.isMobile ? 200 : 260,
                margin: const EdgeInsets.only(left: 8, top: 3, bottom: 3),
                decoration: BoxDecoration(
                  color: widget.selectionColorA
                      ? AppColors.colorPrimaryGreen
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: ThemeText.body(
                    AppStrings.adultZone.tr,
                    color: Colors.white,
                    fontSize:ScreenHelpers.isMobile ? 16 : 28,
                  ),
                ),
              ),
            ),
            ThemeHelper.emptyExpanded(),
            InkWell(
              onTap: () {
                setState(() {
                  widget.selectionColorA = false;
                  widget.selectionColorB = true;
                });
                Get.offAll(Routes.learnersNav);
              },
              child: Container(
                height:ScreenHelpers.isMobile ? 60 : 70,
                width:ScreenHelpers.isMobile ? 200 : 260,
                margin: const EdgeInsets.only(left: 4, top: 3, bottom: 3, right: 8),
                decoration: BoxDecoration(
                  color: widget.selectionColorB
                      ? AppColors.colorPrimaryGreen
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: ThemeText.body(
                    AppStrings.learnerZone.tr,
                    color: Colors.white,
                    fontSize:ScreenHelpers.isMobile ? 16 : 28,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
