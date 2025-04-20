import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_actions_view.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class CourseDetailsController extends BaseController {
  Classrooms classroom = Get.arguments['classroom'];

  final StudentCoursesRepository _studentCoursesRepository =
      Get.find(tag: (StudentCoursesRepository).toString());

  var lessonsData = <String, Lessons>{}.obs;
  var unitsData = <String, Units>{}.obs;
  var progressList = <double>[].obs;
  var avgPerformance = 0.obs;
  UserResponse? get user {
    return Get.find<KidsDashboardController>().childProfile();
  }

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();

    avgPerformance.value = classroom.courseStatus.avgPerformance;
    progressList.value = classroom.courseStatus.progress;
    fetchReports();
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
        Get.toNamed(Routes.qrCodeLessonScan,
            arguments: {'classroom': classroom});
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

  void fetchReports() {
    var apiService = _studentCoursesRepository.getClassroomReports(
        id: classroom.classroomId);
    callDataService(
      apiService,
      onSuccess: _handlePostProgessSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        } else if (e is BaseException) {
          showMessage(e.message);
        }
      },
    );
  }

  void _handlePostProgessSuccess(
      BaseResponse<StudentClassroomReportsResponse> response) async {
    avgPerformance.value = int.tryParse(response.data.avgPerformance) ?? 0;
    progressList.value =
        response.data.progress.map((e) => e.toDouble()).toList();

    unitsData.value = {
      for (var v in response.data.courses.units) v.unitId.toString(): v
    };
    lessonsData.value = {
      for (var v in response.data.courses.lessons) v.lessonId.toString(): v
    };
  }
}
