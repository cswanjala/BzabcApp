// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class Q13Instance extends QBaseInstance {
  // final String typeId = "13";

  late String image;
  late String label;
  late String solution;
  late List<String> answerLabels;
  late List<String> answerImages;

  Q13Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer == solution);
  }
}

class Question13Body extends BaseView<QuestionController> {
<<<<<<< HEAD
  Question13Body({super.key, 
=======
  Question13Body({super.key,
>>>>>>> review
    required this.onTap,
  });

  final Function onTap;

  late CourseTemplate courseTemplate;

  @override
  Widget body(BuildContext context) {
    // Sound file
    controller.onBody();
    Q13Instance questionInstance = (controller.questionInstance as Q13Instance);
    courseTemplate = controller.template;
<<<<<<< HEAD
    // print(courseTemplate.urlForImage(questionInstance.image));
=======
>>>>>>> review
    Widget image = BuildQuestionRiveOrImage(
      template: courseTemplate,
      riveBoard: "Full_Height",
      resourceUrl: questionInstance.image,
    );

<<<<<<< HEAD
  
=======
>>>>>>> review

    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            buildTitle(),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      margin: const EdgeInsets.all(1),
                      constraints: const BoxConstraints(
                        minHeight: double.infinity,
                      ),
                      color: Colors.white,
                      child: image,
                    ),
                  ),
                  Container(
                    width: constraints.maxHeight,
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Answer10Button(
                                  onTap: onTap,
                                  answer: questionInstance.answerLabels[0],
                                  imageUrl: questionInstance.answerImages[0],
                                  courseTemplate: courseTemplate,
                                ),
                              ),
                              Expanded(
                                child: Answer10Button(
                                  onTap: onTap,
                                  answer: questionInstance.answerLabels[1],
                                  imageUrl: questionInstance.answerImages[1],
                                  courseTemplate: courseTemplate,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Answer10Button(
                                  onTap: onTap,
                                  answer: questionInstance.answerLabels[2],
                                  imageUrl: questionInstance.answerImages[2],
                                  courseTemplate: courseTemplate,
                                ),
                              ),
                              Expanded(
                                child: Answer10Button(
                                  onTap: onTap,
                                  answer: questionInstance.answerLabels[3],
                                  imageUrl: questionInstance.answerImages[3],
                                  courseTemplate: courseTemplate,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget buildTitle() {
    return Container(
      height: ScreenHelpers.isMobile ? 50 : 70,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            children: [
              Expanded(
                child: Divider(
                  color: Colors.black.withOpacity(0.4),
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.black.withOpacity(0.4),
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.black.withOpacity(0.4),
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.black.withOpacity(0.4),
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Expanded(
                flex: 1,
                child: Container(),
              ),
              Expanded(
                flex: 11,
                child: FittedBox(
                  fit: BoxFit.fitHeight,
                  child: Center(
                    child: Text(
                      "Select the Correct Answer.",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: ScreenHelpers.isMobile ? 36 : 36,
                          fontFamily: FontConstants.bzabcFontFamily,
                          fontWeight: FontWeight.w500,
                          textBaseline: TextBaseline.ideographic,
                          letterSpacing: 1.0),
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
        ],
      ),
    );
  }

  @override
  bool safeArea() {
    return false;
  }
}
