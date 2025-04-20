import 'package:bzabcflutter/app/modules/login_verify_me/controllers/verify_me_controller.dart';
import 'package:get/get.dart';

class VerifyMeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyMeController>(
      () => VerifyMeController(),
    );
  }
}
