import 'package:bzabcflutter/app/modules/messages_dashboard/controllers/messages_dashboard_controller.dart';
import 'package:get/get.dart';

class MessagesDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessagesDashboardController>(
      () => MessagesDashboardController(),
    );
  }
}
