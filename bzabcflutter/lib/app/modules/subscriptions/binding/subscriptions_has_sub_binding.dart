import '../controllers/subscriptions_has_sub_controller.dart';
import 'package:get/get.dart';

class SubscriptionsHasSubBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubscriptionsHasSubController>(
        () => SubscriptionsHasSubController());
  }
}
