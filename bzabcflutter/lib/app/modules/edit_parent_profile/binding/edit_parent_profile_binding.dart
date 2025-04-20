import 'package:bzabcflutter/app/modules/edit_parent_profile/controllers/edit_parent_profile_controller.dart';
import 'package:get/get.dart';

class EditParentProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditParentProfileController>(
        () => EditParentProfileController());
  }
}
