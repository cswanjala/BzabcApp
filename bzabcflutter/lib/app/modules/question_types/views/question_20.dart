<<<<<<< HEAD
// ignore_for_file: overridden_fields
=======
// ignore_for_file: must_be_immutable
>>>>>>> review

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/font_helper.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:bzabcflutter/app/modules/question_types/widget/build_question_rive_or_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class Q20Instance extends QBaseInstance {
  
  // final String typeId = "20";
  // ignore: annotate_overrides
  final String typeId = "20";

  late String image;
  late String label;
  late String solution;
  late List<String> text;

  Q20Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer.toLowerCase() == solution.toLowerCase());
  }
}

class Question20Body extends BaseView<QuestionController> {
  late CourseTemplate courseTemplate;
<<<<<<< HEAD
  Question20Body({super.key, 
=======
  Question20Body({super.key,
>>>>>>> review
    required this.onCompleted,
  });

  final Function onCompleted;

  @override
  Widget body(BuildContext context) {
    // Sound file
    controller.onBody();
    double h = context.isPhone ? 80 : 100;
    courseTemplate = controller.template;
    Q20Instance questionInstance = (controller.questionInstance as Q20Instance);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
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
              child: BuildQuestionRiveOrImage(
                resourceUrl: questionInstance.image,
                riveBoard: "Multiple_Choice",
                template: courseTemplate,
              ),
            ),
            _buildTitle(),
            Container(
              height: h,
              alignment: Alignment.center,
              color: Colors.white,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  SizedBox(
                    height: h,
                    child: const Column(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.black,
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.black,
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.black,
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.black,
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: ReorderableListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(), //Optional
                      scrollDirection: Axis.horizontal,
                      buildDefaultDragHandles: false,
                      proxyDecorator: (widget, _, __) {
                        return widget;
                      },
                      itemBuilder: (context, index) {
                        return ReorderableDragStartListener(
                          index: index,
                          key: Key('$index'),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Container(),
                              ),
                              Expanded(
                                flex: 11,
                                child: Container(
                                  height: h,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.5),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal:
                                        questionInstance.text.length > 7 &&
                                                ScreenHelpers.isMobile
                                            ? 0
                                            : questionInstance.text.length >
                                                        7 &&
                                                    ScreenHelpers.isTablet
                                                ? 8
                                                : 14,
                                  ),
                                  child: FittedBox(
                                    fit: BoxFit.contain,
                                    child: Center(
                                      child: Text(
                                        questionInstance.text[index],
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: ScreenHelpers.isMobile
                                                ? 36
                                                : 36,
                                            fontFamily: FontConstants
                                                .bzabcFontFamily,
                                            fontWeight: FontWeight.w500,
                                            textBaseline:
                                                TextBaseline.ideographic,
                                            letterSpacing: 1.0),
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
                      },
                      itemCount: questionInstance.text.length,
                      onReorder: (oldIndex, newIndex) {
                        // setState(() {
                        // from https://api.flutter.dev/flutter/material/ReorderableListView-class.html
                        if (oldIndex < newIndex) {
                          newIndex -= 1;
                        }
                        final item =
                            questionInstance.text.removeAt(oldIndex);
                        questionInstance.text.insert(newIndex, item);
                        // });
                      },
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: InkWell(
                onTap: () {
                  onCompleted(questionInstance.text.join());
                  //_checkOrder();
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
                  ),
                  child: Text(
                    AppStrings.ok.tr,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

<<<<<<< HEAD
  


=======

>>>>>>> review

  Widget _buildTitle() {
    return SizedBox(
      height: ScreenHelpers.isMobile ? 36 : 50,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.black,
          ),
          color: Colors.grey,
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: 64,
          vertical: 4,
        ),
        child: Center(
          child: Text(
            AppStrings.reorderTheWord.tr,
            style: const TextStyle(
              fontFamily: FontConstants.bzabcFontFamily,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool safeArea() {
    return false;
  }
}
