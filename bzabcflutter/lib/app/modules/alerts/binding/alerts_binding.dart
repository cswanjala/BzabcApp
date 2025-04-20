import 'package:bzabcflutter/app/modules/alerts/controllers/alerts_controller.dart';
import 'package:get/get.dart';

class AlertsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AlertsController>(
      () => AlertsController(),
    );
  }
}
