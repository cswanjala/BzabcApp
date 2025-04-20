import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/modules/course_details/controllers/course_details_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_actions_view.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChooseUnitController extends BaseController {
  Classrooms classroom = Get.arguments['classroom'];
  String? currentUnitId = Get.arguments['current_unit_id'];

  Rx<int> unitIndex = 0.obs;
  Map<String, Lessons> get lessonsData {
    return Get.find<CourseDetailsController>().lessonsData;
  }

  UserResponse? get user {
    return Get.find<KidsDashboardController>().childProfile();
  }

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();

    if (currentUnitId != null) {
      _setCurrentUnit(currentUnitId!);
    }
  }

  @override
  void onClose() {
    unitIndex.close();
    super.onClose();
  }

  void _setCurrentUnit(String id) {
    final index = classroom
        .getCourseTemplate()
        .courseUnits
        .indexWhere((element) => element.unitId == id);
    if (index != -1) {
      unitIndex.value = index;
    }
  }

  Color attemptStatusColor(String lessonId, int attemptIndex) {
    Color defaultColor = AppColors.attemptColorForStatus(0);
    final attempts = lessonsData[lessonId]?.attempts ?? [];
    if (attemptIndex < attempts.length) {
      final status = attempts[attemptIndex].status;
      defaultColor = AppColors.attemptColorForStatus(status);
    }

    return defaultColor;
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
        Get.until((route) =>
            Get.currentRoute == Routes.chooseCourse ||
            Get.currentRoute == Routes.kidsDashboard);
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
