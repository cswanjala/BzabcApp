import 'package:bzabcflutter/app/modules/subscriptions/controllers/subscriptions_controller.dart';
import 'package:get/get.dart';

class SubscriptionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubscriptionsController>(() => SubscriptionsController());
  }
}
