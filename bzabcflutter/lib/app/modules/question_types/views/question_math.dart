// ignore_for_file: use_super_parameters

import 'dart:math';

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/info_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/solve_container.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/core/utils/long_division.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../quiz/controllers/quiz_controller.dart';
import '../controllers/calculator_controller.dart';
import 'calculator.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QMathInstance extends QBaseInstance {
  //
  QMathInstance(this.typeId, String qId, int iterations, int timer)
      : super(qId, iterations, timer);

  static final math = Division();

  @override
  // ignore: overridden_fields
  final String typeId;
  late String image;
  @override
  // ignore: overridden_fields
  late String sound;
  late String solution;

  late String title;
  late String subtitle;
  late String text;

  String firstValue = '';
  String secondValue = '';
  String operator = '';
  List answers = List.generate(1, (_) => [' ', ' ', ' '], growable: true);
  static const boxSelected = 'x';

  List<List<int>> table = [];
  List<List<int>> omitCells = [];

  SolveContainer? container;

  @override
  bool checkAnswer(String answer) {
    answers = List.filled(1, List.filled(3, ' '), growable: true);
    return (answer.toLowerCase() == solution.toLowerCase());
  }

  int checkAnswerCountWrong(String answer) {
    final answersList = answer
        .toLowerCase()
        .replaceAll('[', '')
        .replaceAll(']', '')
        .replaceAll(' ', '')
        .split(',');
    final solutionsList = solution
        .toLowerCase()
        .replaceAll('[', '')
        .replaceAll(']', '')
        .replaceAll(' ', '')
        .split(',');

    int wrongCount = 0;
    final minLenth = min(answersList.length, solutionsList.length);
    if (minLenth == 0 || (answersList.length != solutionsList.length)) {
      return -1;
    }

    for (int i = 0; i < minLenth; i++) {
      if (answersList[i] != solutionsList[i]) {
        wrongCount++;
      }
    }
    return wrongCount;
  }

  QMathInstance copyInstance() {
    final copy = QMathInstance(
      typeId,
      questionId,
      points,
      timer,
    );

    copy.image = image;
    copy.sound = sound;
    copy.solution = solution;
    copy.title = title;
    copy.subtitle = subtitle;
    copy.text = text;
    copy.firstValue = firstValue;
    copy.secondValue = secondValue;
    copy.operator = operator;
    copy.answers = [
      for (var sublist in answers) [...sublist]
    ];
    copy.table = [
      for (var sublist in table) [...sublist]
    ];
    copy.omitCells = [
      for (var sublist in omitCells) [...sublist]
    ];
    copy.container = container;
    return copy;
  }

  // Supply access to an external widget.
  void setContainer(SolveContainer con) => container = con;

  // Supply the Long Division answers
  /*List<Widget> divisionAnswers({required bool showAns, double? fontSize}) {
    //
    assert(container != null, 'SolveContainer must be assigned first!');

    final dividend = container!.firstValue ?? int.tryParse(firstValue) ?? 0;
    final divisor = container!.secondValue ?? int.tryParse(secondValue) ?? 1;

    List<int> values = math.longDivision(dividend, divisor);
    final answer = values.last;
    debugPrint(answer.toString());
    debugPrint("woo testing");
    this.answers[0][0] = answer.toString();
    List<Widget> answers = [];

    // Present the answer in this box when appropriate
    answers.add(
      container!.answerWidget(
        showAns ? answer.toString() : this.answers[0][1],
        color: showAns || this.answers[0][2] == boxSelected
            ? AppColors.ansContainerBg
            : AppColors.switchInactiveColor,
        textAlign: answer < 10 ? TextAlign.right : TextAlign.left,
        fontSize: fontSize,
        ansList: this.answers.last,
        onTap: _onTapBox,
      ),
    );

    answers.add(const SizedBox(height: 80));

    // Remove the answer
    values.removeLast();

    // Remove the first and ensure the first is the dividend
    var val = values.removeAt(0);
    if (val != dividend) {
      return answers;
    }

    // Remove and ensure the second is the divisor
    val = values.removeAt(0);
    if (val != divisor) {
      return answers;
    }

    // Compose the long division
    final length = values.length;
    TextAlign? align;

    for (int cnt = 0; cnt < values.length; cnt++) {
      //
      if (cnt == length - 1) {
        answers.add(const SizedBox(height: 5));
        answers.add(Image.asset(
          Images.long_division_carryover,
          fit: BoxFit.fill,
        ));
      }

      answers.add(const SizedBox(height: 5));
      if (values.length == 2 && answer < 10) {
        align = TextAlign.right;
      }

      this.answers.add([' ', ' ', ' ']);
      this.answers.last[0] = values[cnt].toString();

      answers.add(container!.answerWidget(
        showAns || this.answers.last[2] == boxSelected
            ? values[cnt].toString()
            : this.answers.last[1],
        color:
            showAns ? AppColors.ansContainerBg : AppColors.switchInactiveColor,
        textAlign: align,
        fontSize: fontSize,
        ansList: this.answers.last,
        onTap: _onTapBox,
      ));

      align = TextAlign.right;
    }
    return answers;
  }*/

  /// Collect a single key press from the keyboard.
  void _onKeyboardPress(String? keyValue) {
    //
    if (keyValue == null) {
      return;
    }

    final value = keyValue.trim();

    // Test that developer has implemented Controller correctly.
    assert(container != null, 'SolveContainer must be assigned first!');

    var answer = (container?.controller.answer.value.trim())!;

    if (keyValue == 'e') {
      final quizController = Get.find<QuizController>();
      quizController.submitAnswer(answer ?? '');
    } else if (keyValue == 'c') {
      container?.controller.answer.value = ''.padRight(solution.length);
    } else if (keyValue == 'd') {
      if (answer.length > 0) {
        answer = answer.substring(0, answer.length - 1);
      }
      container?.controller.answer.value = answer;
    } else if (double.tryParse(keyValue) == null) {
      // Ignore now if not a number
    } else {
      // Keep the calculator input the length of the solution.
      if (answer.length + value.length <= solution.length) {
        container?.controller.answer.value = '$answer$value';
      }
    }
  }

  void _onGridKeyboard(String? keyValue) {
    List<int> _boxSelected = container!.selectedGrid.value;
    // ignore: unrelated_type_equality_checks
    if (keyValue == null || boxSelected == [-1, -1]) {
      return;
    }

    if (keyValue == 'e') {
      //debugPrint("solutions " + solution);
      //debugPrint("answers " + container!.gridAnswers.value.toString());
      //enter
      //solution = container!.solutions.toString(); //get the correct solution
      final quizController = Get.find<QuizController>();
      quizController.submitAnswer(
          container!.gridAnswers.value.toString()); //submit correct answer
    } else if (keyValue == 'c') {
      List<List<int>> _newList = List.from(container!.gridAnswers.value);
      _newList[_boxSelected[0]][_boxSelected[1]] = -1;
      container!.gridAnswers.value = _newList;
    } else if (keyValue == 'd') {
      //backspace
      List<List<int>> _newList = List.from(container!.gridAnswers.value);
      _newList[_boxSelected[0]][_boxSelected[1]] =
          _newList[_boxSelected[0]][_boxSelected[1]] ~/ 10;
      if (_newList[_boxSelected[0]][_boxSelected[1]] == 0) {
        _newList[_boxSelected[0]][_boxSelected[1]] = -1;
      }
      container!.gridAnswers.value = _newList;
    } else if (!keyValue.isNum) {
    } else {
      // Keep the calculator input the length of the solution.
      if (container!.gridAnswers.value[_boxSelected[0]][_boxSelected[1]]
                  .toString()
                  .length +
              1 <=
          3) {
        if (container!.gridAnswers.value[_boxSelected[0]][_boxSelected[1]] <
            0) {
          container!.gridAnswers.value[_boxSelected[0]][_boxSelected[1]] = 0;
        }
        List<List<int>> _newList = List.from(container!.gridAnswers.value);
        _newList[_boxSelected[0]][_boxSelected[1]] =
            (_newList[_boxSelected[0]][_boxSelected[1]].toString() + keyValue)
                .toInt();
        container!.gridAnswers.value = _newList;
      }
    }
  }

  /// Collect keyboard input for long division
  void _onDivisionKeyboard(String? keyValue) {
    //
    int _boxSelected = container!.boxSelected!.value.toInt();
    if (keyValue == null ||
        container?.boxSelected == null ||
        // ignore: unrelated_type_equality_checks
        container?.boxSelected == -1) {
      return;
    }

    if (keyValue == 'e') {
      //enter
      solution = container!.solutions.toString(); //get the correct solution
      final quizController = Get.find<QuizController>();
      quizController
          .submitAnswer(container!.answers.toString()); //submit correct answer
    } else if (keyValue == 'c') {
      //clear box
      container!.answers[_boxSelected] = "";
      container?.riveTextInput(container!.answers[_boxSelected], _boxSelected,
          container!.smController);
    } else if (keyValue == 'd') {
      //backspace
      if (container!.answers[_boxSelected].isNotEmpty) {
        container!.answers[_boxSelected] = container!.answers[
                _boxSelected] //type digit, up to the size of our intended box
            .substring(0, container!.answers[_boxSelected].length - 1);
        container?.riveTextInput(container!.answers[_boxSelected], _boxSelected,
            container!.smController);
        if (container!.answers[_boxSelected].isEmpty) {}
      }
    } else if (!keyValue.isNum) {
    } else {
      // Keep the calculator input the length of the solution.
      if (container!.answers[_boxSelected].length + 1 <=
          container!.solutions[_boxSelected].length) {
        if (container!.reverseType == false) {
          container?.answers[_boxSelected] =
              container!.answers[_boxSelected] + keyValue;
        } else {
          container?.answers[_boxSelected] =
              keyValue + container!.answers[_boxSelected];
        }
        container?.riveTextInput(container!.answers[_boxSelected], _boxSelected,
            container!.smController);
      }
    }
  }
}

/*
  /// Collect keyboard input for long division
  void _onDivisionKeyboard(String? keyValue) {
    //
    if (keyValue == null || container?.boxSelected == null) {
      return;
    }

    final value = keyValue.trim();

    var answer =
        answers.firstWhereOrNull((ans) => ans[2] == container?.boxSelected);

    if (keyValue == 'e') {
      final quizController = Get.find<QuizController>();
      quizController.submitAnswer(answer[0] ?? '');
    } else if (keyValue == 'c') {
      answer[1].value = ''.padRight(solution.length);
    } else if (keyValue == 'd') {
      if (answer.length > 0) {
        answer[1] = answer[1].substring(0, answer[1].length - 1);
      }
    } else {
      // Keep the calculator input the length of the solution.
      debugPrint(solution.length.toString());
      debugPrint(answer.toString());
      debugPrint(answer.length.toString());
      debugPrint(value.length.toString());
      if (answer.length + value.length <= solution.length) {
        container?.controller.answer.value = '$answer$value';
      }
    }
  }
}
*/
class QuestionMathBody extends StatelessWidget {
  const QuestionMathBody({
    Key? key,
    required this.submitAnswer,
    // A StatelessWidget and so requires a final parameter for this complex interface
    required this.questionInstance,
  }) : super(key: key);

  final void Function(String answer) submitAnswer;
  final QMathInstance questionInstance;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuestionController>(builder: (controller) {
      //

      final calculatorController = Get.find<MathQuestionController>();

      // Supply a child Widget to the LayoutBuilder widget below.
      Widget child;

      if (questionInstance.operator == '/') {
        calculatorController.setCallBack(questionInstance._onDivisionKeyboard);
        child = _verticalLayout();
      } else if (questionInstance.table.isNotEmpty) {
        calculatorController.setCallBack(questionInstance._onGridKeyboard);
        child = _gridLayout();
      } else {
        calculatorController.setCallBack(questionInstance._onKeyboardPress);
        child = _horizontalLayout(controller);
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            color: AppColors.pageBackground,
            child: child,
          );
        },
      );
    });
  }

  Widget _gridLayout() => Row(
        children: [
          Flexible(
              flex: 2,
              child: SolveContainer(
                questionInstance: questionInstance,
              )),
          const SizedBox(width: 8),
          Flexible(
            flex: 1,
            fit: FlexFit.tight,
            child: Column(
              children: [
                Flexible(
//                  flex: 2,
                  child: InfoContainer(
                    title: questionInstance.title,
                    subTitle: questionInstance.subtitle,
                    description: questionInstance.text,
                  ),
                ),
                const SizedBox(height: 8),
                Flexible(
//                  flex: 2,
                  fit: FlexFit.tight,
                  child: CalculatorLayout(),
                ),
              ],
            ),
          ),
        ],
      );

  Widget _horizontalLayout(QuestionController controller) => Column(
        children: [
          Flexible(
            flex: 1,
            child: Row(
              children: [
                Expanded(
                    flex: 30,
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.all(6),
                      margin: const EdgeInsets.all(14),
                      child: BuildQuestionRiveOrImage(
                        template: controller.template,
                        riveBoard: "Multiple_Choice",
                        resourceUrl: questionInstance.image,
                      ),
                    )),
                const SizedBox(width: 10),
                Expanded(
                  flex: 25,
                  child: Container(
                      margin: const EdgeInsets.fromLTRB(0, 12, 0, 12),
                      child: InfoContainer(
                        title: questionInstance.title,
                        subTitle: questionInstance.subtitle,
                        description: questionInstance.text,
                      )),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 1,
            fit: FlexFit.tight,
            child: Row(
              children: [
                Flexible(
                  flex: 8,
                  child: SolveContainer(
                    questionInstance: questionInstance,
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  flex: 4,
                  fit: FlexFit.tight,
                  child: CalculatorLayout(),
                ),
              ],
            ),
          ),
        ],
      );

  Widget _verticalLayout() => Row(
        children: [
          Flexible(
            flex: 2,
            child: SolveContainer(
              questionInstance: questionInstance,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 1,
            fit: FlexFit.tight,
            child: Column(
              children: [
                Flexible(
//                  flex: 2,
                  child: InfoContainer(
                    title: questionInstance.title,
                    subTitle: questionInstance.subtitle,
                    description: questionInstance.text,
                  ),
                ),
                const SizedBox(height: 8),
                Flexible(
//                  flex: 2,
                  fit: FlexFit.tight,
                  child: CalculatorLayout(),
                ),
              ],
            ),
          ),
        ],
      );
}