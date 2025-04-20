import 'package:bzabcflutter/app/modules/game_questions/controllers/game_questions_controller.dart';
import 'package:get/get.dart';

class GameQuestionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GamePlayController>(
      () => GamePlayController(),
    );
  }
}
