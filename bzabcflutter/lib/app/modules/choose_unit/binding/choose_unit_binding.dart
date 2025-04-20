import 'package:bzabcflutter/app/modules/choose_unit/controllers/choose_unit_controller.dart';
import 'package:get/get.dart';

class ChooseUnitBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseUnitController>(
      () => ChooseUnitController(),
      fenix: true,
    );
  }
}
