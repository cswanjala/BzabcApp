import 'package:bzabcflutter/app/core/base/base_view.dart';
//import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/view/widget/teacher_learners_view.dart';
import 'package:flutter/material.dart';
import 'package:bzabcflutter/app/modules/dashboard/controllers/dashboard_controller.dart';

class TeacherLearners extends BaseView<DashboardController> {
  TeacherLearners({super.key});

  @override
  Widget body(BuildContext context) {
    return TeacherLearnersView();
  }

  @override
  String? appBarText() {
    return "My Learner";
  }

  @override
  bool safeArea() {
<<<<<<< HEAD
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
