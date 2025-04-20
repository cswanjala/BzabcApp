
import 'package:get/get.dart';


class ProgressDataController extends GetxController {
  String avgPerformance;

  final List<UnitProgress> _courses = [];

  get courses => _courses;

  ProgressDataController.fromJson(json) :
    avgPerformance = json['avg_performance'] {
    json['courses']['units'].forEach((element) {
      _courses.add(UnitProgress.fromJson(element));
    });
  }
}

class ProgressDataBuilder {
  static Future<ProgressDataController> build(json) async {
    ProgressDataController controller = ProgressDataController.fromJson(json);

    return controller;
  }
}

class CourseProgress {
  String? courseName;

  final List _units = [];
  final List _lessons = [];

  CourseProgress.fromJson(json) {
    json['units'].forEach((element) => _units.add(UnitProgress.fromJson(element)));
    json['lessons'].forEach((element) => _lessons.add(LessonProgress.fromJson(element)));
  }
}

class UnitProgress {
  int unitId;

  UnitProgress.fromJson(json) :
    unitId = json['unit_id'];
}

class LessonProgress {
  String lessonId;
  int status=0;

  LessonProgress.fromJson(json) :
    lessonId = json['lesson_id'],
    status = json['status'];

}