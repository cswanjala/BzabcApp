import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_actions_view.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ChooseCourseController extends BaseController {
  List<Classrooms> classrooms = Get.arguments["classrooms"];
  UserResponse user = Get.arguments["user"];

  var showCoursesTab = true.obs;

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    showCoursesTab.close();
    super.onClose();
  }

  void handleAction(KidsDashboardAction action) async {
    switch (action) {
      case KidsDashboardAction.home:
        _popToRoot();
        break;
      case KidsDashboardAction.autoguide:
        _popToRoot();
        Get.find<KidsDashboardController>().moveToLessonScreen();
        break;
      case KidsDashboardAction.courses:
        break;
      case KidsDashboardAction.qr:
        _popToRoot();
        Get.toNamed(Routes.qrCodeScan);
        break;
      case KidsDashboardAction.messages:
<<<<<<< HEAD
        if (kDebugMode) {
          print('TODO: go to messages');
        }
=======
>>>>>>> review
        break;
      case KidsDashboardAction.stop:
        _popToRoot();
    }
  }

  void _popToRoot() {
    Get.until((route) => Get.currentRoute == Routes.kidsDashboard);
  }
}
