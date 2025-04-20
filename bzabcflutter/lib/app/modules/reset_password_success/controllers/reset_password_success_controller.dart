import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:get/get.dart';

class ResetPasswordSuccessController extends BaseController {
  @override
  void onInit() {
    super.onInit();

    Future.delayed(const Duration(seconds: 10), () {
      Get.back();
    });
  }


   @override
  void onHidden() {
  }
}
