import 'package:bzabcflutter/app/data/remote/bzbackend_exception/bzbackend_service.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:get/get.dart';

class QuizBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuizController>(
      () => QuizController(),
    );

    Get.lazyPut<BzBackendService>(
      () => BzBackendService(),
    );
  }
}
