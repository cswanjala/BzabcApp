import 'package:bzabcflutter/app/modules/fail_screen/controllers/fail_screen_controller.dart';
import 'package:get/get.dart';

class FailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FailScreenController>(() => FailScreenController());
  }
}
