// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question12_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class Q12Instance extends QBaseInstance {
  @override
<<<<<<< HEAD
  // ignore: overridden_fields
=======
>>>>>>> review
  final String typeId = "12";

  late String image;
  @override
<<<<<<< HEAD
  // ignore: overridden_fields
=======
>>>>>>> review
  late String sound;
  late String label;
  late String solution;
  late List<String> answers;

  Q12Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer == solution);
  }
}

class Question12Body extends StatelessWidget {
  Question12Body({
    super.key,
    required this.onCompleted,
    required this.controller,
  }) {
    Question12Controller? prevController;
    try {
      prevController = Get.find<Question12Controller>();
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
  final Function onCompleted;
  final Question12Controller controller;
  final double _labelHeight = ScreenHelpers.isMobile ? 50 : 70;
  final double _fontSize = ScreenHelpers.isMobile ? 30 : 44;

  @override
  Widget build(BuildContext context) {
    Widget image = BuildQuestionRiveOrImage(
      template: controller.template,
      riveBoard: "Multiple_Choice",
      resourceUrl: controller.question.image,
    );

    List<String> labels = controller.question.label.split('___');
    if (labels.first.isEmpty) {
      labels[0] = '___';
    } else if (labels.last.isEmpty) {
      labels[labels.length - 1] = '___';
    } else {
      labels[1] = '___';
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
                height: constraints.maxHeight * 0.4,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.blue,
                    width: 2,
                  ),
                ),
                padding: const EdgeInsets.all(4),
                margin: const EdgeInsets.all(4),
                child: image),
            SizedBox(
              height: ScreenHelpers.isMobile ? 10 : 20,
            ),
            Column(
              children: [
                Container(
                  height: _labelHeight,
                  alignment: Alignment.center,
                  margin: EdgeInsets.symmetric(
                    vertical: ScreenHelpers.isMobile ? 20 : 60,
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Draggable(
                        data: controller.question.answers[index],
                        childWhenDragging: _draggableWidget(
                            controller.question.answers[index],
                            isVisible: false),
                        feedback: _draggableWidget(
                            controller.question.answers[index]),
                        child: Obx(
                          () => _draggableWidget(
                              controller.question.answers[index],
                              isVisible:
                                  controller.draggedIndex.value != index),
                        ),
                        onDragStarted: () => controller.onDragStarted(index),
                        onDraggableCanceled: (v, o) =>
                            controller.onDraggableCanceled(),
                        onDragCompleted: () =>
                            controller.onDragCompleted(index),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Container(
                        width: 16,
                      );
                    },
                    itemCount: controller.question.answers.length,
                  ),
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                Center(
                  child: DragTarget(
                    onLeave: (_) => controller.isReadyToAccept.value = false,
                    onWillAcceptWithDetails: (_) {
                      controller.isReadyToAccept.value = true;
                      return true;
                    },
                    onAcceptWithDetails: (_) => controller.onAccept(),
                    builder: (
                      BuildContext context,
                      List<Object?> candidateData,
                      List<dynamic> rejectedData,
                    ) {
                      return _dragTargetChild(labels);
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: InkWell(
                    onTap: () {
                      if (controller.draggedIndex != -1 &&
                          controller.isDragged.value) {
                        onCompleted(controller
                            .question.answers[controller.draggedIndex.value]);
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.lightBlueAccent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 8,
                      ),
                      margin: const EdgeInsets.only(
                        right: 24,
                        bottom: 10,
                      ),
                      child: Text(
                        AppStrings.ok.tr,
                      ),
                    ),
                  ),
                ).marginSymmetric(vertical: 10),
              ],
            )
          ],
        );
      },
    );
  }

  Widget _dragTargetChild(List<String> labels) {
    return Container(
      height: _labelHeight,
      decoration: BoxDecoration(
        color: controller.isReadyToAccept.value
            ? Colors.white.withOpacity(0.7)
            : Colors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: labels.map((e) {
          if (e == '___') {
            return Obx(
              () => Container(
                child:
                    (controller.isDragged.value && controller.draggedIndex > -1)
                        ? _draggableWidget(
                            controller.question
                                .answers[controller.draggedIndex.value],
                            dragged: true)
                        : placeHolder(),
              ),
            );
          } else {
            return Text(
              e,
              style: TextStyle(
                fontFamily: FontConstants.bzabcFontFamily,
                letterSpacing: 3,
                fontWeight: FontWeight.bold,
                fontSize: _fontSize,
              ),
            );
          }
        }).toList(),
      ),
    );
  }

  Widget _draggableWidget(String char,
      {bool dragged = false, bool isVisible = true}) {
    return Visibility(
      visible: isVisible,
      maintainSize: true,
      maintainAnimation: true,
      maintainState: true,
      child: Material(
        child: Container(
          height: _labelHeight,
          decoration: BoxDecoration(
            color: dragged ? Colors.white : const Color(0xFF8888FF),
          ),
          child: Center(
            child: Text(
              char,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: FontConstants.bzabcFontFamily,
                fontWeight: FontWeight.bold,
                fontSize: dragged ? _fontSize : _fontSize * 0.7,
              ),
            ).marginSymmetric(
              horizontal: dragged ? 1 : 10,
            ),
          ),
        ),
      ),
    );
  }

  Widget placeHolder({double width = 44}) {
    return Center(
      child: Text(
        '_',
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w900,
          fontSize: _fontSize,
        ),
      ),
    );
  }
}
