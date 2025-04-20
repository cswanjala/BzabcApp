import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class CourseNavController extends BaseController {
  Future? assetLoad;
  CourseTemplate? template;
  String? classroomId;

  var currentUnit = 0.obs;

  void toUnit(unit) {
    currentUnit.value = unit;
  }

  @override
  void onInit() {
<<<<<<< HEAD
    //
=======
    // : implement onInit
>>>>>>> review
    super.onInit();
  }

  @override
  void onClose() {
    currentUnit.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }
}
