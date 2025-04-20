import 'package:bzabcflutter/app/modules/summary/controllers/summary_controller.dart';
import 'package:get/get.dart';

class SummaryBinding implements Bindings {
  @override
  void dependencies() {
    /// Create the controller for this route
    SummaryController routeController = SummaryController(Get.arguments);

    /// Store it in GetX
    Get.put(routeController);
  }
}
