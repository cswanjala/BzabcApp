import 'dart:convert';

import 'package:bzabcflutter/app/data/model/template/progressdata.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/data/remote/bzbackend_exception/bzbackend_service.dart';
import 'package:bzabcflutter/app/data/remote/profile_service.dart';
import 'package:bzabcflutter/app/modules/course_nav/controllers/course_nav_controller.dart';

import 'package:get/get.dart';

class CourseNavBinding implements Bindings {
  @override
  void dependencies() {
    Classroom classroom = Get.arguments;

    CourseNavController controller = CourseNavController();

    controller.classroomId = classroom.classroomId;
    controller.assetLoad =
        _dataLoad(controller, classroom.classroomId, classroom.courseTemplate);
    Get.put<CourseNavController>(controller);
  }

  Future _dataLoad(CourseNavController controller, classId, templateUrl) async {
<<<<<<< HEAD
    // ignore: unused_local_variable
    BzBackendService backendService = Get.find();
=======
    Get.find();
>>>>>>> review

    //var dat = await backendService.getCourse(classId, templateUrl);
    var dat = "FIXME";
    var courseJson = await jsonDecode(dat);
    var courseTemplate = CourseTemplate.fromJson(courseJson);

    controller.template = courseTemplate;

    ProgressDataController progressDataController =
        ProgressDataController.fromJson(await json
            .decode(await Get.find<BzBackendService>().getProgress(classId)));
    Get.put(progressDataController);
  }
}
