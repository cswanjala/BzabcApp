import 'package:bzabcflutter/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/learner_details/controllers/learner_details_controller.dart';
import 'package:get/instance_manager.dart';

class LearnerDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LearnerDetailsController>(() => LearnerDetailsController());
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
}
