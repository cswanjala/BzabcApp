// ignore_for_file: use_super_parameters

import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/info_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/solve_containerQ100.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/calculator_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calculator.dart';
import 'questions.dart';

class Q100MathInstance extends QBaseInstance {
  Q100MathInstance(
      this.typeId,
      this.expressions,
      this.omitedPosition,
      this.image,
      this.sound,
      this.title,
      this.subtitle,
      this.text,
      String qId,
      int points,
      int timer)
      : solution = expressions[omitedPosition],
        super(qId, points, timer);

  @override
  // ignore: overridden_fields
  final String typeId;
  final String image;
  @override
  final String sound;
  final String title;
  final String subtitle;
  final String text;
  final String solution;

  List<String> expressions;
  int omitedPosition;
  SolveContainerQ100? container;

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

  @override
  bool checkAnswer(String answer) {
    return answer == solution;
  }

  // Supply access to an external widget.
  void setContainer(SolveContainerQ100 con) => container = con;
}

class Question100Body extends StatelessWidget {
  const Question100Body({
    Key? key,
    required this.submitAnswer,
    required this.questionInstance,
  }) : super(key: key);

  final void Function(String answer) submitAnswer;
  final Q100MathInstance questionInstance;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuestionController>(builder: (controller) {
      final calculatorController = Get.find<MathQuestionController>();
      calculatorController.setCallBack(questionInstance._onKeyboardPress);

      return LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            color: AppColors.pageBackground,
            child: _horizontalLayout(controller),
          );
        },
      );
    });
  }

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
                        resourceUrl: questionInstance.image,
                        riveBoard: "Multiple_Choice",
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
                  child: SolveContainerQ100(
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
}