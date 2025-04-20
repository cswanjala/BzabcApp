// ignore_for_file: empty_catches

import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question50_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/model/q50_model.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_meta.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rect_getter/rect_getter.dart';
import 'package:screen_layout/screen_layout.dart';

class Q50Instance extends QuestionInstance {
  // ignore: annotate_overrides, overridden_fields
  final String typeId = "50";
  late String description;
  late List<String> images;
  late List<String> labels;
  late List<Q50Item> solutions;

<<<<<<< HEAD
  Q50Instance(this.description, String qId, int points, int timer) : super('', 0, 0);
=======
  Q50Instance(this.description, String qId, int points, int timer)
      : super('', 0, 0);
>>>>>>> review

  @override
  bool checkAnswer(String answer) {
    return answer.isNotEmpty;
  }
}

/// `Question50Body` is a widget that represents the UI for a question of type 50.
///
/// It requires a `onTap` function and a `Question50Controller` as parameters.
/// The `onTap` function is called when the user interacts with the widget.
/// The `Question50Controller` is used to manage the state of the widget.
///
/// The constructor of `Question50Body` also checks if a `Question50Controller`
/// already exists in the GetX dependency management system. If it does,
/// and if its `iteration` or `questionId` is different from the new controller's
/// `iteration` or `questionId`, the existing controller is replaced with the new one.
/// If no `Question50Controller` exists, the new controller is added to the system.
///
/// Parameters:
/// - `key`: A key that uniquely identifies this widget in the widget tree. This is optional.
/// - `onTap`: A function that is called when the user interacts with the widget.
/// - `controller`: A `Question50Controller` that manages the state of the widget.
///
/// Example:
/// ```dart
/// Question50Body(
///   onTap: () => print('Widget tapped'),
///   controller: Question50Controller(),
/// )
/// ```
class Question50Body extends StatelessWidget {
  Question50Body({
    super.key,
    required this.onTap,
    required this.controller,
  }) {
    // For the GetBuilder() below.

    Question50Controller? prevController;
    try {
      prevController = Get.find<Question50Controller>();
    // ignore: empty_catches
    } catch (e) {}

    if (prevController != null) {
      if (prevController.questionInstance.iteration !=
              controller.questionInstance.iteration ||
          prevController.questionInstance.questionId !=
              controller.questionInstance.questionId) {
        Get.replace(controller);
      }
    } else {
      Get.put(controller);
    }
  }
  final Function onTap;
  final Question50Controller controller;

  /// This method builds the widget for the `Question50Body` class.
  ///
  /// It returns a `GetBuilder` widget that rebuilds the widget tree every time
  /// the `Question50Controller` changes. The `GetBuilder` widget takes a builder
  /// function that returns a `Container` widget.
  ///
  /// The `Container` widget contains a `Column` widget with two children:
  /// - The title of the question, which is built by the `_buildTitle` method.
  /// - An expanded widget that contains the gesture detector for the question,
  ///   which is built by the `_gestureDetector` method.
  ///
  /// The `GetBuilder` widget is used here to ensure that the widget tree is
  /// rebuilt every time the `Question50Controller` changes. This is necessary
  /// because the state of the question (e.g., the user's answer) is managed by
  /// the `Question50Controller`, and changes to the state should be reflected in
  /// the UI.
  ///
  /// The `Expanded` widget is used to make the gesture detector take up all
  /// available space in the column. This is necessary to ensure that the user
  /// can interact with the entire area of the question.
  ///
  /// @override
  /// @param context The build context in which this widget is being built.
  /// @return A widget that represents the UI for a question of type 50.

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Question50Controller>(builder: (getController) {
      return Column(
        children: [
          _buildTitle(),
          Expanded(
            child: _gestureDetector(getController),
          ),
        ],
      );
    });
  }

  Widget _gestureDetector(Question50Controller getController) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {},
      onPanDown: getController.checkStartDownDragging,
      onPanStart: getController.checkStartDragging,
      onPanCancel: getController.checkCancelDragging,
      onPanEnd: getController.checkEndDragging,
      onPanUpdate: getController.checkUpdateDragging,
      child: RectGetter(
        key: getController.globalKey,
        child: Stack(
          children: [
            Container(
              color: Colors.transparent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children:
                            getController.questionInstance.images.map((img) {
                          Widget? image;
                          if (img.isNotEmpty) {
                            image = BuildQuestionRiveOrImage(
                              template: controller.template,
                              riveBoard: "Line_Drag",
                              resourceUrl: img,
                            );
                          }
                          getController.imgKeys[img] =
                              RectGetter.createGlobalKey();
                          return Expanded(
                            child: RectGetter(
                              key: getController.imgKeys[img],
                              child: Container(
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Colors.white,
                                ),
                                margin: const EdgeInsets.all(4),
                                child: image ?? Container(),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children:
                            getController.questionInstance.labels.map((lbl) {
                          getController.labelKeys[lbl] =
                              RectGetter.createGlobalKey();
                          return Expanded(
                            child: RectGetter(
                              key: getController.labelKeys[lbl],
                              child: Container(
                                height: Get.height / 8,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: ScreenHelpers.isMobile ? 8 : 14),
                                child: GestureDetector(
                                  child: Container(
                                    color: Colors.blue,
                                    padding: const EdgeInsets.symmetric(
<<<<<<< HEAD
                                      vertical: 8,
=======
                                      vertical: 5,
>>>>>>> review
                                    ),
                                    child: Center(
                                      child: Text(
                                        lbl,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              ScreenHelpers.isMobile ? 30 : 50,
                                          fontFamily:
                                              FontConstants.bzabcFontFamily,
                                          letterSpacing:
                                              ScreenHelpers.isMobile ? 0 : 1,
                                          fontWeight: ScreenHelpers.isMobile
                                              ? FontWeight.w400
                                              : FontWeight.w600,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(30, 10, 0, 0),
                    child: Obx(
                      () => Row(
                        children: _buildStars(getController.starsCount),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Stack(children: [
              LinesPainter(controller),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Container(
      height: ScreenHelpers.isMobile ? 36 : 50,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(),
          ),
          Expanded(
            flex: 4,
            child: FittedBox(
              fit: BoxFit.contain,
              child: Center(
                child: Text(
                  controller.questionInstance.description,
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: FontConstants.bzabcFontFamily,
                    fontWeight: FontWeight.w600,
                    textBaseline: TextBaseline.ideographic,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(),
          ),
        ],
      ),
    );
  }

  Offset toLocalOffset(Offset offset, Rect parent, Rect child) {
<<<<<<< HEAD
    // double l = parent.left;
=======
>>>>>>> review
    return const Offset(0, 0);
  }

  List<Widget> _buildStars(RxInt count) {
    if (count <= 0) {
      return [
        const Icon(
          Icons.star,
          color: Colors.transparent,
        )
      ];
    }

    List<Widget> stars = [];
    for (int i = 0; i < count.value; i++) {
      stars.add(const Icon(
        Icons.star,
        color: Colors.orange,
      ));
    }
    return stars;
  }
}

class LinePainter extends CustomPainter {
  LinePainter({required this.line});

  final QT50LineModel line;

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 4;
    paint.strokeCap = StrokeCap.round;
    canvas.drawLine(line.start, line.end, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LinesPainter extends StatelessWidget {
  final Question50Controller controller;
  const LinesPainter(this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      List<Widget> lines = controller.lineModels.map((e) {
        return CustomPaint(painter: LinePainter(line: e));
      }).toList();

      if (controller.tempLine.value != null) {
        lines.add(CustomPaint(
            painter: LinePainter(line: controller.tempLine.value!)));
      }

      return Stack(children: lines);
    });
  }
}
