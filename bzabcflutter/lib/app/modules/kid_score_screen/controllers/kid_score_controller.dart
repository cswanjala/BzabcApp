import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/model/answer_status.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_progress_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KidScoreController extends BaseController {
  Classrooms classroom = Get.arguments['classroom'];
  Unit unit = Get.arguments['unit'];
  Lesson lesson = Get.arguments['lesson'];
  StudentProgressResponse progressResponse = Get.arguments['progress'];
  var isTreasureMode = false.obs;
  Map<String, Earned> earned = {};
  Earned? bonus;

  @override
  void onInit() {
    super.onInit();
    earned = {for (var v in (progressResponse.points.earned ?? [])) v.code: v};
    final codes = [
      'point_1000',
      'point_5000',
      'point_10000',
      'point_25000',
      'point_50000',
      'point_100000'
    ];
    bonus = (progressResponse.points.earned ?? [])
        .firstWhereOrNull((element) => codes.contains(element.code ?? ''));
  }

  Color attemptColorForIndex(int index) {
    int status = 0;
    if (index > 0 && index < progressResponse.attempts.length) {
      status = progressResponse.attempts[index].status;
    }

    return AppColors.attemptColorForStatus(status);
  }

  String get passingText {
    return '${progressResponse.passWeight}/${progressResponse.max}';
  }

  String get scoreText {
    return '${progressResponse.score}/${progressResponse.max}';
  }

  int get resultCountInt {
    final resultCount =
        progressResponse.attempts.where((element) => element.status > 0).length;
    return (resultCount - 1);
  }

  String get resultCount {
    final resultCount = progressResponse.attempts
            .where((element) => element.status > 0)
            .length +
        1;

    return '$resultCount: ';
  }

  String get attemptText {
    final status = progressResponse.score < progressResponse.passWeight
        ? AppStrings.fail.tr
        : AppStrings.pass.tr;

    return status;
  }

  String get quizEarnings {
    final int _ca = earned['point_ca']?.amount ?? 0;
    final int _cq = earned['point_cq']?.amount ?? 0;
    final int _pass = earned['point_pass']?.amount ?? 0;
    final int _perfect = earned['point_perfect']?.amount ?? 0;
    final int total = _ca + _cq + _pass + _perfect;

    return total.toString();
  }

  String get unitAndLessonText {
    final unitNumber = classroom
            .getCourseTemplate()
            .courseUnits
            .indexWhere((element) => element.unitId == unit.unitId) +
        1;
    final lessonNumber = unit.lessons
            .indexWhere((element) => element.lessonId == lesson.lessonId) +
        1;
    return 'Unit $unitNumber, Lesson $lessonNumber';
  }

  String get unitText {
    final unitNumber = classroom
            .getCourseTemplate()
            .courseUnits
            .indexWhere((element) => element.unitId == unit.unitId) +
        1;
    return 'U $unitNumber';
  }

  String get lessonText {
    final lessonNumber = unit.lessons
            .indexWhere((element) => element.lessonId == lesson.lessonId) +
        1;
    return 'L $lessonNumber';
  }

  String get lessonImageUrl {
    final path = getNearestImageSize(1000).toString();
    return classroom
        .getCourseTemplate()
        .urlForImageWithPath(lesson.lessonImage, path);
  }

  void goToChooseUnit(BuildContext context) {
    String? currentPath;

    Navigator.of(context).popUntil((route) {
      currentPath = route.settings.name;
      if (route.settings.name != Routes.chooseUnit &&
          route.settings.name != Routes.kidsDashboard) return false;

      return true;
    });

    if (currentPath == Routes.kidsDashboard) {
      Get.toNamed(Routes.courseDetails,
          arguments: {'classroom': classroom}); //to load progress
      Get.offNamed(Routes.chooseUnit,
          arguments: {'classroom': classroom, 'current_unit_id': unit.unitId});
    }
  }

  void onPlayButtonAction() {
    Get.find<KidsDashboardController>().handleLessonFinished(
        classroom.classroomId, progressResponse.nextLessonId);
  }

   @override
  void onHidden() {
  }
}
