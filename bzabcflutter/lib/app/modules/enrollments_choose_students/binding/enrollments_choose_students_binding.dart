import 'package:bzabcflutter/app/modules/enrollments_choose_students/controllers/enrollments_choose_students_controller.dart';
import 'package:get/get.dart';

class EnrollmentsChooseStudentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EnrollmentsChooseStudentsController>(
      () => EnrollmentsChooseStudentsController(),
      fenix: true,
    );
  }
}
