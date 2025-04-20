import 'package:bzabcflutter/app/modules/list_of_parent_and_student/controllers/list_parent_and_student_controller.dart';
import 'package:get/get.dart';

class ListOfParentAndStudentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListOfParentAndStudentController>(
      () => ListOfParentAndStudentController(),
    );
  }
}
