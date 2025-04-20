import 'package:bzabcflutter/app/modules/register_choose_course/controllers/register_choose_course_controller.dart';
import 'package:bzabcflutter/app/modules/register_transitions/views/register_transitions.dart';
import 'package:get/get.dart';

class RegisterChooseCourseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterChooseCourseController>(
      () => RegisterChooseCourseController(),
    );
    Get.lazyPut<RegisterTransitions>(() => RegisterTransitions());
  }
}
