import 'package:bzabcflutter/app/modules/quickstart_detail_screen/controllers/quickstart_detail_screen_controller.dart';
import 'package:get/instance_manager.dart';

class QuickstartDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuickstartDetailScreenController>(
        () => QuickstartDetailScreenController());
  }
}
