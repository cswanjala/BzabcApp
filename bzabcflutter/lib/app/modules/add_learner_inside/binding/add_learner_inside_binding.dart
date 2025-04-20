import 'package:bzabcflutter/app/modules/add_learner_inside/controllers/add_learner_inside_controller.dart';
import 'package:get/get.dart';

class AddLearnerInsideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddLearnerInsideController>(() => AddLearnerInsideController());
  }
}
