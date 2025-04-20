import 'package:bzabcflutter/app/modules/assignments/controllers/assignment_controller.dart';
import 'package:get/get.dart';

class AssignmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssignmentController>(
      () => AssignmentController(),
    );
  }
}
