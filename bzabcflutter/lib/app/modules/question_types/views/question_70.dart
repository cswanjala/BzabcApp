// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/core/bzimage.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
class Q70Instance extends QBaseInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "70";

  late String image;
  late String label;

  late List<String> strokes;
  late String svg;

  Q70Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    // return (answer == solution);
    return true;
  }
}

class Question70Body extends BaseView<QuestionController> {
  late CourseTemplate courseTemplate;
  // QuizController quizController = Get.find();
  late Q70Instance questionInstance;
<<<<<<< HEAD
  Question70Body({super.key, 
=======
  Question70Body({super.key,
>>>>>>> review
    required this.onCompleted,
  });

  final Function onCompleted;


  late String imageUrl;

  // @override
  // void initState() {
  //   super.initState();

  //   Get.find<SystemSounds>().playFileOnce(Get.find<AssetCache>().findSound(
  //       widget.classrooms
  //           .getCourseTemplate()
  //           .urlForSound(widget.questionInstance.sound)));
  // }

  // @override
  // void didUpdateWidget(oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   Get.find<SystemSounds>().playFileOnce(Get.find<AssetCache>().findSound(
  //       widget.classrooms
  //           .getCourseTemplate()
  //           .urlForSound(widget.questionInstance.sound)));
  // }

  @override
  Widget body(BuildContext context) {
    // Sound file
    controller.onBody();
    questionInstance = controller.questionInstance as Q70Instance;
    Widget image =
        BzImage(uri: courseTemplate.urlForImage(questionInstance.image));

    courseTemplate = controller.template;
    double h = context.isPhone ? 80 : 100;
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
              child: image,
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
                            thickness: 0.5,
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
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: InkWell(
                onTap: () {},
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
  
  @override
  bool safeArea() {
    return false;
  }


  Widget _buildTitle() {
    return SizedBox(
      height:ScreenHelpers.isMobile ? 36 : 50,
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
            AppStrings.reorderTheSentence.tr,
          ),
        ),
      ),
    );
  }
}
