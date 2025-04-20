import 'package:bzabcflutter/app/modules/announcements/controllers/assignment_controller.dart';
import 'package:get/get.dart';

class AnnouncementsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnnouncementsController>(
      () => AnnouncementsController(),
    );
  }
}
