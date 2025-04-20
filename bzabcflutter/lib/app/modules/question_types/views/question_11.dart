/// question_11.dart
///
library;

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:bzabcflutter/app/modules/quiz/model/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class Q11Instance extends QBaseInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "11";

  late String image;
  late List<String> answers;
  late String solution;
  // late String description;
  late List<String> indexes;

  Q11Instance(
    super.qId,
    super.iterations,
    super.timer,
  );

  @override
  bool checkAnswer(String answer) {
    return (answer == solution);
  }
}

class Question11Body extends BaseView<QuestionController> {
<<<<<<< HEAD
  Question11Body({super.key, 
=======
  Question11Body({super.key,
>>>>>>> review
    required this.onTap,
  });

  final Function onTap;

  @override
  Widget body(BuildContext context) {
    // Sound file
    controller.onBody();

    CourseTemplate courseTemplate = controller.template;

    Widget image = BuildQuestionRiveOrImage(
      template: courseTemplate,
      riveBoard: "Full_Height",
      resourceUrl: (controller.questionInstance as Q11Instance).image,
    );
<<<<<<< HEAD
    
=======
    // return LayoutBuilder(
    //   builder: (context, constraints) {
    //     double height = constraints.maxHeight / 5.5;
    //     return
    //   },
    // );
>>>>>>> review
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        buildTitle(),
        Expanded(
          child: Row(
            children: [
              Flexible(
                flex: 2,
                child: Container(
                    margin: const EdgeInsets.all(1),
                    constraints: const BoxConstraints(
                      minHeight: double.infinity,
                    ),
                    color: Colors.white,
                    child: image),
              ),
              Flexible(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (int i = 0;
                        i <
                            (controller.questionInstance as Q11Instance)
                                .answers
                                .length;
                        i++)
                      Answer11Button(
                        //height: height,
                        index: i + 1,
                        onTap: onTap,
                        text: (controller.questionInstance as Q11Instance)
                            .answers[i],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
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
                      "Select the Correct Answer .",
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

class Answer11Button extends StatelessWidget {
<<<<<<< HEAD
  Answer11Button({super.key, 
=======
  Answer11Button({super.key,
>>>>>>> review
    required this.index,
    required this.text,
    this.status = EnumAnswerStatus.none,
    required this.onTap,
    this.height = 30.0,
  });

  final AssetCache assetCache = Get.find();
  final String text;
  final EnumAnswerStatus status;
  final Function onTap;
  final int index;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(text),
      child: SizedBox(
        height: ScreenHelpers.isMobile ? Get.height / 7 : Get.height / 7,
        child: Stack(
          fit: StackFit.expand,
          alignment: Alignment.centerLeft,
          children: [
            Container(
              margin: EdgeInsets.only(
                  left: ScreenHelpers.isMobile ? 35 : 45,
                  right: ScreenHelpers.isMobile ? 25 : 40),
              padding: EdgeInsets.only(
                  left: ScreenHelpers.isMobile ? 30 : 50, right: 0),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: const Color(0xFFbaf3f5),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenHelpers.isMobile ? 30 : 50,
                  fontFamily: FontConstants.bzabcFontFamily,
                  letterSpacing: ScreenHelpers.isMobile ? 0 : 1,
                  fontWeight: ScreenHelpers.isMobile
                      ? FontWeight.w400
                      : FontWeight.w600,
                ),
              ),
            ),
            Positioned(
              left: ScreenHelpers.isMobile ? 15 : 10,
              width: ScreenHelpers.isMobile ? 30 : 60,
              height: ScreenHelpers.isMobile ? 30 : 60,
              child: Container(
                width: ScreenHelpers.isMobile ? 40 : 70,
                height: ScreenHelpers.isMobile ? 40 : 70,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey,
                ),
                child: Center(
                  child: Text(
                    '$index',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFbaf3f5),
                      fontSize: ScreenHelpers.isMobile ? 20 : 40,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
