import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends BaseController
    with GetSingleTickerProviderStateMixin {
  late TabController controller;

  var heading = AppStrings.adultZone.tr.obs;

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    controller = TabController(vsync: this, length: 2);

    controller.addListener(() {
      if (controller.index == 0) {
        heading.value = AppStrings.adultZone.tr;
      } else {
        heading.value = AppStrings.learnerZone.tr;
      }
    });
    super.onInit();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    heading.close();
    super.onClose();
  }
}
