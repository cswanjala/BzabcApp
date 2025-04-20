import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:bzabcflutter/app/modules/quiz/model/enums.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

import 'question_instance.dart';

class QBaseInstance extends QuestionInstance {
  late String sound;

  QBaseInstance(super.questionId, super.points, super.timer);

  @override
  bool checkAnswer(String answer) {
    return answer == answer;
  }
}

class Q10Instance extends QBaseInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "10";

  late List<String> images;
  late List<String> answers;
  late List<int> indexes;
  late int solution;

  Q10Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer == solution.toString());
  }
}

class Question10Body extends BaseView<QuestionController> {
<<<<<<< HEAD
  Question10Body({super.key,
=======
  Question10Body({
    super.key,
>>>>>>> review
    required this.onTap,
  });

  final Function onTap;

  @override
  Widget body(BuildContext context) {
    // Sound file
    controller.onBody();

    CourseTemplate courseTemplate = controller.template;

    Q10Instance questionInstance = controller.questionInstance as Q10Instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTitle(),
        SizedBox(height: ScreenHelpers.isMobile ? 10.0 : 20),
        Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: ScreenHelpers.isMobile ? 10.0 : 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    margin: (ScreenHelpers.isMobile)
                        ? const EdgeInsets.all(7)
                        : const EdgeInsets.all(14),
                    child: Answer10Button(
                      answer: questionInstance.indexes[0].toString(),
                      onTap: onTap,
                      imageUrl: questionInstance.images[0],
                      courseTemplate: courseTemplate,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: (ScreenHelpers.isMobile)
                        ? const EdgeInsets.all(7)
                        : const EdgeInsets.all(14),
                    child: Answer10Button(
                      answer: questionInstance.indexes[1].toString(),
                      onTap: onTap,
                      imageUrl: questionInstance.images[1],
                      courseTemplate: courseTemplate,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        questionInstance.answers.length > 2
            ? Expanded(
                flex: 1,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: ScreenHelpers.isMobile ? 10.0 : 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      questionInstance.answers.length == 3
                          ? Expanded(
                              flex: 1,
                              child: Container(),
                            )
                          : Container(),
                      Expanded(
                        flex: questionInstance.answers.length == 3 ? 2 : 1,
                        child: Container(
                          margin: (ScreenHelpers.isMobile)
                              ? const EdgeInsets.all(7)
                              : const EdgeInsets.all(14),
                          child: Answer10Button(
                            answer: questionInstance.indexes[2].toString(),
                            onTap: onTap,
                            imageUrl: questionInstance.images[2],
                            courseTemplate: courseTemplate,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: questionInstance.answers.length == 3
                            ? Container()
                            : Container(
                                margin: (ScreenHelpers.isMobile)
                                    ? const EdgeInsets.all(7)
                                    : const EdgeInsets.all(14),
                                child: Answer10Button(
                                  answer:
                                      questionInstance.indexes[3].toString(),
                                  onTap: onTap,
                                  imageUrl: questionInstance.images[3],
                                  courseTemplate: courseTemplate,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              )
            : Container(),
        SizedBox(
          height: ScreenHelpers.isMobile ? 10.0 : 20,
        ),
      ],
    );
  }

  Widget _buildTitle() {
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

class Answer10Button extends StatelessWidget {
<<<<<<< HEAD
  Answer10Button({super.key,
=======
  Answer10Button({
    super.key,
>>>>>>> review
    required this.answer,
    required this.imageUrl,
    this.status = EnumAnswerStatus.none,
    required this.onTap,
    this.courseTemplate,
  });

  final AssetCache assetCache = Get.find();
  final String imageUrl;
  final EnumAnswerStatus status;
  final Function onTap;
  final String answer;
  final CourseTemplate? courseTemplate;

  @override
  Widget build(BuildContext context) {
    Widget? image;
    if (imageUrl.isNotEmpty) {
      image = BuildQuestionRiveOrImage(
        template: courseTemplate!,
        resourceUrl: imageUrl,
        riveBoard: "Multiple_Choice",
      );
    }
    Color backgroundColor = colorsForStatus(status);
    Color borderColor = colorsForStatus(status);
    return InkWell(
      onTap: () => onTap(answer),
      child: Container(
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              width: 2,
              color: borderColor,
            )),
        child: image ?? Container(),
      ),
    );
  }
}
