import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_12.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:get/get.dart';

class Question12Controller extends QuestionController {
  Question12Controller({
    required super.template,
    required QuestionInstance questionInstance,
  }) {
    setQuestionInstance(questionInstance);
    question = (questionInstance as Q12Instance);
  }

  final AssetCache assetCache = Get.find<AssetCache>();
  late Q12Instance question;

  var isDragged = false.obs;
  var draggedIndex = (-1).obs;
  var isReadyToAccept = false.obs;
  String get toSubmitValue {
    // ignore: unrelated_type_equality_checks
    if (draggedIndex != -1 && isDragged.value) {
      return question.answers[draggedIndex.value];
    }
    return '';
  }

   @override
  void onHidden() {
  }

  void onDragStarted(int index) {
    isDragged.value = false;
    draggedIndex.value = index;
  }

  void onDraggableCanceled() {
    isDragged.value = false;
    draggedIndex.value = -1;
  }

  void onDragCompleted(int index) {
    isDragged.value = true;
    draggedIndex.value = index;
  }

  void onAccept() {
    isDragged.value = true;
    isReadyToAccept.value = false;
  }
}
