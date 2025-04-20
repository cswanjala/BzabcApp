import 'package:bzabcflutter/app/modules/downloads/controllers/downloads_controller.dart';
import 'package:bzabcflutter/app/modules/parent_dashboard/controllers/parent_dashboard_controller.dart';
import 'package:get/instance_manager.dart';

class DownloadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DownloadsController>(() => DownloadsController());
    Get.lazyPut<ParentDashboardController>(() => ParentDashboardController());
  }
}
