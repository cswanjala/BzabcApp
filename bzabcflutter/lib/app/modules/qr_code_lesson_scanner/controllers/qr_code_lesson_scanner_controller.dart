// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../core/utils/system_sounds.dart';

class QrCodeLessonScannerController extends BaseController {
  Classrooms classroom = Get.arguments['classroom'];
  List<String> barcodes = [];

  MobileScannerController controller = MobileScannerController(
    torchEnabled: false,
    formats: [BarcodeFormat.qrCode],
    facing: CameraFacing.back,
  );

  @override
  onInit() {
    super.onInit();
    showBaseWidgets.value = false;
    controller.start();
  }

  @override
  void onHidden() {}

  void qrCheck(String qrValue) {
    if (barcodes.contains(qrValue)) return;

    barcodes.add(qrValue);

    Get.find<SystemSounds>().playCameraClick();
    controller.stop();
    controller.start();

    final arr = qrValue.toUpperCase().split('L');
    int? unit;
    int? lesson;
    try {
      unit = int.parse(arr[0]);
      lesson = int.parse(arr[1]);
    // ignore: empty_catches
    } catch (e) {}

    if (unit != null && lesson != null && unit > 0 && lesson > 0) {
      _moveToLessonScreen(unitIndex: unit - 1, lessonIndex: lesson - 1);
    } else {
      _showError();
    }
  }

  _showError() {
    showErrorMessage(AppStrings.failedToFindALesson.tr, duration: 2);
  }

  _moveToLessonScreen({required int unitIndex, required int lessonIndex}) {
    final units = classroom.getCourseTemplate().courseUnits;
    if (unitIndex >= units.length) {
      _showError();
      return;
    }

    final unit = units[unitIndex];
    if (lessonIndex >= unit.lessons.length) {
      _showError();
    }
    final lesson = unit.lessons[lessonIndex];
    if (lesson.presentation != null) {
      Get.offNamedUntil(Routes.movie, ModalRoute.withName(Routes.kidsDashboard),
          arguments: {
            "presentation": lesson.presentation,
            "classroom": classroom,
            "lesson": lesson,
            "unit": unit,
          });
    } else {
      Get.offNamedUntil(
          Routes.question, ModalRoute.withName(Routes.kidsDashboard),
          arguments: {
            "lesson": lesson,
            "unit": unit,
            "classroom": classroom,
          });
    }
  }
}
