// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question40_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class Q40Instance extends QBaseInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "40";

  late String image;
  late String dragWord;
  late String answerTop;
  late String answerBottom;
  late String solution;

  Q40Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer == solution);
  }
}

class Question40Body extends StatelessWidget {
  Question40Body({
    super.key,
    required this.onTap,
    required this.controller,
  }) {
    Question40Controller? prevController;
    try {
      prevController = Get.find<Question40Controller>();
    // ignore: empty_catches
    } catch (e) {}

    if (prevController != null) {
      if (prevController.question.iteration != controller.question.iteration ||
          prevController.question.questionId !=
              controller.question.questionId) {
        Get.replace(controller);
      }
    } else {
      Get.put(controller);
    }
  }
  final Function onTap;
  final Question40Controller controller;
  final double _labelsFontSize = ScreenHelpers.isMobile ? 36 : 44;
  final double _verticalPadding = ScreenHelpers.isMobile ? 6 : 15;

  @override
  Widget build(BuildContext context) {
    Q40Instance questionInstance = (controller.questionInstance as Q40Instance);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Container(
              height:
                  ScreenHelpers.isMobile ? Get.height / 3 : Get.height / 2.5,
              width: Get.width / 2,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.white,
                  border: Border.all(
                    width: 4,
                    color: Colors.blueAccent,
                  )),
              padding: const EdgeInsets.all(6),
              margin: const EdgeInsets.all(17),
              child: BuildQuestionRiveOrImage(
                template: controller.template,
                riveBoard: "Multiple_Choice",
                resourceUrl: questionInstance.image,
              ),
            ),
            Expanded(
              child:
                  GetBuilder<Question40Controller>(builder: (getController) {
                return Column(
                  children: [
                    Container(
                      height: ScreenHelpers.isMobile ? 40 : 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.black,
                        ),
                        color: Colors.grey,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 4,
                      ),
                      child: FittedBox(
                        fit: BoxFit.fitWidth,
                        child: Center(
                          child: Text(
                            AppStrings
                                .dragTheCorrectWordIntoTheSentenceToCompleteIt
                                .tr,
                            maxLines: 1,
                            style: const TextStyle(
                              fontFamily: FontConstants.bzabcFontFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: _dragTarget(getController, questionInstance,
<<<<<<< HEAD
                            LabelPosition.top),
=======
                            LabelPosition.TOP),
>>>>>>> review
                      ),
                    ),
                    Draggable(
                      data: questionInstance.dragWord,
                      childWhenDragging:
                          _emptyContainer(questionInstance.dragWord),
                      feedback: _draggableWidget(questionInstance.dragWord),
                      child: (getController.accepted.value != null)
                          ? _emptyContainer(questionInstance.dragWord)
                          : _draggableWidget(questionInstance.dragWord),
                    ),
                    Expanded(
                      child: Center(
                        child: _dragTarget(getController, questionInstance,
<<<<<<< HEAD
                            LabelPosition.bottom),
=======
                            LabelPosition.BOTTOM),
>>>>>>> review
                      ),
                    ),
                  ],
                );
              }),
            )
          ],
        );
      },
    );
  }

  Widget _draggableWidget(String text, {bool dragged = false}) {
    return Material(
      child: FittedBox(
        fit: BoxFit.fitHeight,
        child: Container(
          decoration: BoxDecoration(
            color: dragged ? Colors.white : const Color(0xFF8888FF),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontFamily: FontConstants.bzabcFontFamily,
                fontSize: _labelsFontSize,
              ),
            ).marginSymmetric(
                horizontal: dragged ? 0 : 15,
                vertical: dragged ? 0 : _verticalPadding),
          ),
        ),
      ),
    );
  }

  Widget _emptyContainer(String text) {
    return FittedBox(
      fit: BoxFit.fitHeight,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.transparent,
            fontWeight: FontWeight.bold,
            fontFamily: FontConstants.bzabcFontFamily,
            fontSize: _labelsFontSize,
          ),
        ).marginSymmetric(horizontal: 15, vertical: _verticalPadding),
      ),
    );
  }

  Widget _placeHolder() {
    return Center(
      child: Text(
        '__',
        style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: ScreenHelpers.isMobile ? 20 : 25),
      ),
    );
  }

  Widget _dragTarget(Question40Controller getController,
      Q40Instance questionInstance, LabelPosition position) {
    return DragTarget(
      onLeave: (_) {
        getController.dragTargetOnLeave();
      },
      onWillAcceptWithDetails: (_) {
        getController.dragTargetOnWillAccept(position);
        return true;
      },
      onAcceptWithDetails: (_) {
        getController.dragTargetOnAccept(position);
<<<<<<< HEAD
        onTap(position == LabelPosition.top
=======
        onTap(position == LabelPosition.TOP
>>>>>>> review
            ? questionInstance.answerTop
            : questionInstance.answerBottom);
      },
      builder: (
        BuildContext context,
        List<Object?> candidateData,
        List<dynamic> rejectedData,
      ) {
        return _dragTargetChild(getController, questionInstance, position);
      },
    );
  }

  Widget _dragTargetChild(Question40Controller getController,
      Q40Instance questionInstance, LabelPosition position) {
    final labels = position == LabelPosition.top
        ? getController.labelsTop
        : getController.labelsBottom;

    // ignore: unrelated_type_equality_checks
    Widget? dragTargetAcceptedView = getController.accepted == position
        ? _draggableWidget(questionInstance.dragWord, dragged: true)
        : null;

    return FittedBox(
      fit: BoxFit.fitWidth,
      child: Container(
        color: getController.isReadyToAccept.value == position
            ? Colors.white.withOpacity(0.7)
            : Colors.white,
        padding: EdgeInsets.symmetric(
            horizontal: 16, vertical: ScreenHelpers.isMobile ? 5 : 13),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: labels.map((e) {
            if (e == '___') {
              return Container(
                child: dragTargetAcceptedView ?? _placeHolder(),
              );
            } else {
              return Center(
                child: Text(
                  e,
                  style: TextStyle(
                    fontFamily: FontConstants.bzabcFontFamily,
                    fontWeight: FontWeight.w600,
                    fontSize: _labelsFontSize,
                  ),
                ),
              );
            }
          }).toList(),
        ),
      ),
    );
  }
}
