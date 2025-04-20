import 'package:bzabcflutter/app/modules/login_adult_account/controllers/login_adult_account_controller.dart';
import 'package:get/get.dart';

class LoginAdultAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginAdultAccountController>(
      () => LoginAdultAccountController(),
    );
  }
}
