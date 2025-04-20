import 'package:bzabcflutter/app/modules/messages_annoucement/controllers/messages_annoucement_controller.dart';
import 'package:get/get.dart';

class MessagesAnnoucementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagesAnnoucementController>(
      () => MessagesAnnoucementController(),
    );
  }
}
