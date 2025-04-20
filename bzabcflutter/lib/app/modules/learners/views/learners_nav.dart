import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/learners/widget/learners_nav_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LearnersNav extends BaseView<DashboardController> {
  LearnersNav({super.key});

  @override
  Widget body(BuildContext context) {
    return MyLearnersView();
  }

  @override
  String? appBarText() {
    return AppStrings.myLearner.tr;
  }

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
  bool resizeToAvoidBottomInset() {
    return true;
  }
}
