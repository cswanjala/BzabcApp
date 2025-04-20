import 'package:bzabcflutter/app/modules/messages_alert/controllers/messages_alert_controller.dart';
import 'package:get/get.dart';

class MessagesAlertBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagesAlertController>(
      () => MessagesAlertController(),
    );
  }
}
