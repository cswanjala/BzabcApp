import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_40.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:get/get.dart';

enum LabelPosition { top, bottom }

class Question40Controller extends QuestionController {
  Question40Controller({
    required super.template,
    required QuestionInstance questionInstance,
  }) {
    setQuestionInstance(questionInstance);
    question = (questionInstance as Q40Instance);
    labelsTop = divideStrWithSearch(question.answerTop, '___');
    labelsBottom = divideStrWithSearch(question.answerBottom, '___');
  }
  late Q40Instance question;
  late List<String> answers;
  late List<String> labelsTop;
  late List<String> labelsBottom;

  var accepted = Rxn<LabelPosition>();
  var isReadyToAccept = Rxn<LabelPosition>();

  dragTargetOnLeave() {
    isReadyToAccept.value = null;
    update();
  }

  dragTargetOnWillAccept(LabelPosition position) {
    isReadyToAccept.value = position;
    update();
  }

  dragTargetOnAccept(LabelPosition position) {
    isReadyToAccept.value = null;
    accepted.value = position;
    update();
  }

  List<String> divideStrWithSearch(String str, String search) {
    var index = str.indexOf(search);
    if (index != -1) {
      return [
        str.substring(0, index),
        search,
        str.substring(index + search.length)
      ];
    }

    return [search];
  }

  @override
  void onClose() {
    super.onClose();

    accepted.close();
    isReadyToAccept.close();
  }
}
