
import 'package:bzabcflutter/app/modules/question_types/controllers/calculator_controller.dart';
import 'package:get/get.dart';

class QuestionBinding extends Bindings {
  @override
  void dependencies() {
<<<<<<< HEAD
    // ignore: unused_local_variable
    Classroom classroom = Get.arguments;
=======
>>>>>>> review

    // QuestionController controller = QuestionController();
    Get.lazyPut<MathQuestionController>(() => MathQuestionController());
    // print('charm');

    // controller.classroomId = classroom.classroomId;
    // // controller.template = classroom.getCourseTemplate();
    // print('charm2');
    // controller.assetLoad =
    //     _dataLoad(controller, classroom.classroomId, classroom.courseTemplate);
    // print('charm3');
    // Get.put(controller);
  }

<<<<<<< HEAD
  // ignore: unused_element
  Future _dataLoad(QuestionController controller, classId, templateUrl) async {
    BzBackendService backendService = Get.find<BzBackendService>();

    var dat = await backendService.getCourse(classId, templateUrl);
    var courseJson = await jsonDecode(dat);
    // ignore: unused_local_variable
    var courseTemplate = CourseTemplate.fromJson(courseJson);
    // controller.template = courseTemplate;

    // ProgressDataController progressDataController =
    //     ProgressDataController.fromJson(await json
    //         .decode(await Get.find<BzBackendService>().getProgress(classId)));
    // Get.put(progressDataController);
  }
=======
>>>>>>> review
}
