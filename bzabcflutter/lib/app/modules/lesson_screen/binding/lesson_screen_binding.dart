import 'package:bzabcflutter/app/modules/lesson_screen/controllers/lesson_screen_controller.dart';
import 'package:get/get.dart';

class LessonScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LessonScreenController>(
      () => LessonScreenController(),
      fenix: true,
    );
  }
}
