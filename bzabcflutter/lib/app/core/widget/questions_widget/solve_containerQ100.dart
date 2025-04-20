// ignore_for_file: empty_catches, file_names

import 'package:auto_size_text/auto_size_text.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_100.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'solve_container.dart';

class SolveContainerQ100 extends AppWidgetState {
  SolveContainerQ100({
    super.key,
    this.title,
    this.questionInstance,
    this.fontSize,
    this.actualAns,
    this.isTrueAns = true,
  }) {
    SolveContainerController? prevController;
    try {
      prevController = Get.find<SolveContainerController>();
    // ignore: empty_catches
    } catch (e) {}

    if (prevController != null) {
      if (prevController.questionId != questionInstance?.questionId ||
          prevController.iteration != questionInstance?.iteration) {
        Get.replace(SolveContainerController(
            questionInstance?.questionId, questionInstance?.iteration));
      }
    } else {
      Get.put(SolveContainerController(
          questionInstance?.questionId, questionInstance?.iteration));
    }
  }

  final String? title;
  get controller => Get.find<SolveContainerController>();

  final Q100MathInstance? questionInstance;

  final double? fontSize;
  final String? actualAns;
  final bool isTrueAns;

  String get answer => controller.answer.value;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    if (questionInstance != null) {
      // Supply the controller this Widget to change it's UI.
      questionInstance?.setContainer(this);
    }
    final quizController = Get.find<QuizController>();
    return Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.headerBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Obx(
          () => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            padding: EdgeInsets.all(quizController.isTrueAns.value ? 15 : 0),
            child: _horizontalLayout(
              !quizController.isTrueAns.value,
            ),
          ),
        ));
  }

  /// Supply the correct answer if answered wrong.
  Widget _correctAnswerContainer() {
    final size = controller.answer.value.trim().length > 1 ? 0.065 : 0.08;
    final fontSize = ScreenHelpers.isMobile ? 40.w * size : 100.w * size;
    final stringExpression = questionInstance?.expressions.join(' ') ?? '';
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ThemeText.body(
            'Correct Answer',
            fontSize: 100.w * (isMobile ? 0.02 : 0.03),
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          ThemeText.body(
            stringExpression,
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget _horizontalLayout(bool showAns) {
    return Column(
      children: [
        if (showAns)
          Expanded(
            child: _correctAnswerContainer(),
          ),
        Expanded(
          child: Center(child: Obx(
            () {
              List<TextSpan> texts = [];
              final omitedTextStyle = TextStyle(
                  fontWeight: FontWeight.w600,
                  backgroundColor: AppColors.ansContainerBg,
                  color: answer.isEmpty ? Colors.transparent : Colors.black);

              if (questionInstance != null) {
                final q = questionInstance!;

                for (int i = 0; i < q.expressions.length; i++) {
                  if (i == q.omitedPosition) {
                    if (answer.isEmpty) {
                      texts.add(TextSpan(text: '_', style: omitedTextStyle));
                    } else {
                      texts.add(TextSpan(text: answer, style: omitedTextStyle));
                    }
                  } else {
                    texts.add(TextSpan(text: q.expressions[i]));
                  }
                }
              }

              return AutoSizeText.rich(
                TextSpan(
                  children: texts,
                ),
                style: const TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.w500,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
                maxLines: 1,
              );
            },
          )),
        ),
      ],
    );
  }

  Widget answerWidget(
    String? value, {
    Color? color,
    TextAlign? textAlign,
    double? fontSize,
    required List<String> ansList,
    required Function(List<String> ans) onTap,
  }) {
    return Flexible(
      child: InkWell(
        onTap: () => onTap(ansList),
        child: Container(
          height: 30,
          color: color ?? AppColors.ansContainerBg,
          width: 100.w * (isMobile ? 0.085 : 0.085),
          child: Text(
            value ?? '',
            textAlign: textAlign ?? TextAlign.left,
            style: TextStyle(
              fontSize: fontSize ?? this.fontSize,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
