import 'package:bzabcflutter/app/modules/choose_course/controllers/choose_course_controller.dart';
import 'package:bzabcflutter/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/downloads/controllers/downloads_controller.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/controllers/list_parent_and_student_controller.dart';
import 'package:bzabcflutter/app/modules/messages/controllers/messages_controller.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/controllers/messages_tabs_controller.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/controllers/qr_code_scanner_controller.dart';
import 'package:bzabcflutter/app/modules/teacher_dashboard/controllers/teacher_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/controller/teacher_learners_controller.dart';
import 'package:get/instance_manager.dart';

class TeacherDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherDashboardController>(() => TeacherDashboardController());
    Get.lazyPut<TeacherLearnersController>(() => TeacherLearnersController());
    Get.lazyPut<ChooseCourseController>(() => ChooseCourseController());
    Get.lazyPut<LearnersController>(() => LearnersController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<MessagesController>(() => MessagesController());
    Get.lazyPut<MessagesTabsController>(() => MessagesTabsController());
    Get.lazyPut<DownloadsController>(() => DownloadsController());

    Get.lazyPut<QrCodeScannerController>(() => QrCodeScannerController());
    Get.lazyPut<ListOfParentAndStudentController>(
        () => ListOfParentAndStudentController());
  }
}
