import 'package:bzabcflutter/app/modules/qr_code_lesson_scanner/controllers/qr_code_lesson_scanner_controller.dart';
import 'package:get/get.dart';

class QrCodeLessonScannerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QrCodeLessonScannerController>(
      () => QrCodeLessonScannerController(),
    );
  }
}
