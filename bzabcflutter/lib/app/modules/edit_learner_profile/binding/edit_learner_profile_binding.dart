import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/edit_learner_profile/controllers/edit_learner_profile_controller.dart';
import 'package:get/get.dart';

class EditLearnerProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditLearnerProfileController>(
      () => EditLearnerProfileController(),
    );

    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
    );
  }
}
