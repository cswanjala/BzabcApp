import 'package:bzabcflutter/app/modules/messages_assignment/controllers/messages_assignment_controller.dart';
import 'package:get/get.dart';

class MessagesAssignmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagesAssignmentController>(
      () => MessagesAssignmentController(),
    );
  }
}
