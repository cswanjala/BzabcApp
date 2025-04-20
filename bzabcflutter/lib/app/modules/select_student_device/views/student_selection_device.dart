import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/select_student_device/controllers/select_student_device_controller.dart';
import 'package:bzabcflutter/app/modules/select_student_device/widget/student_selection_device_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class SelectStudentForThisDevice
    extends BaseView<SelectStudentDeviceController> {
  SelectStudentForThisDevice({super.key});

  @override
  Widget body(BuildContext context) {
    return const SelectStudentDeviceMenu();
  }

  @override
  String? appBarText() {
    return AppStrings.myLearner.tr;
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
