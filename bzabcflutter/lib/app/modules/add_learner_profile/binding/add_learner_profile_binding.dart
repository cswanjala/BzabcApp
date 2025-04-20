import 'package:bzabcflutter/app/modules/add_learner_profile/controllers/add_learner_profile_controller.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:get/get.dart';

class AddLearnerProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddLearnerProfileController>(
        () => AddLearnerProfileController());

    Get.lazyPut<LearnersController>(() => LearnersController());
  }
}
