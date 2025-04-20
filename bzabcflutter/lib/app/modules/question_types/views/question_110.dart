import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/image_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/info_container.dart';
import 'package:bzabcflutter/app/core/widget/questions_widget/keypad_layout.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/game_questions/controllers/game_questions_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Q110Instance extends QuestionInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "110";

  late String image;
  late String sound;
  late String label;
  late String solution;
  late List<String> text;

  Q110Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer.toLowerCase() == solution.toLowerCase());
  }
}

class Question110Body extends StatefulWidget {
<<<<<<< HEAD
  const Question110Body({super.key, 
=======
  const Question110Body({super.key,
>>>>>>> review
    required this.onCompleted,
    required this.questionInstance,
    required this.classrooms,
  });

  final Function onCompleted;
  final Q110Instance questionInstance;
  final Classrooms classrooms;

  @override
  _Question110BodyState createState() => _Question110BodyState();
}

class _Question110BodyState extends State<Question110Body> {
  late CourseTemplate courseTemplate;
  late GamePlayController _gamePlayController;

  @override
  void initState() {
    _gamePlayController = Get.put(GamePlayController());
    _gamePlayController.countDown();
    _gamePlayController.nextQuestion();

    super.initState();

    courseTemplate = widget.classrooms.getCourseTemplate();
    Get.find<SystemSounds>().playFileOnce(Get.find<AssetCache>().findSound(
        widget.classrooms
            .getCourseTemplate()
            .urlForSound(widget.questionInstance.sound)));
  }

  @override
  void didUpdateWidget(oldWidget) {
    super.didUpdateWidget(oldWidget);
    Get.find<SystemSounds>().playFileOnce(Get.find<AssetCache>().findSound(
        widget.classrooms
            .getCourseTemplate()
            .urlForSound(widget.questionInstance.sound)));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          color: AppColors.pageBackground,
          child: Column(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: const Row(
                    children: [
                      Expanded(
                          flex: 3,
                          child: ImageContainer(
                            imageName:
                                "https://d3q0sn0d4pn16a.cloudfront.net/images/2048/1595434507171.jpg",
                            cacheKey: "1595434507171",
                          )),
                      SizedBox(width: 20),
                      Expanded(
                        flex: 2,
                        child: InfoContainer(
                          title: 'Substraction',
                          subTitle: 'with numbers',
                          description: 'Sample subtraction question',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    // Expanded(
                    //   flex: 3,
                    //   child: Obx(
                    //     () => SolveContainer(
                    //       title: 'Solve',
                    //       firstValue: controller.firstValue.value,
                    //       secondValue: controller.secondValue.value,
                    //       operator: controller.operator.value,
                    //       ans: controller.userAnswer.value,
                    //       fontSize:
                    //           100.w * (ScreenHelpers.isMobile ? 0.06 : 0.08),
                    //       isTrueAns: controller.isTrueAns.value,
                    //       actualAns: controller.actualAns.value,
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(width: 20),
                    Expanded(flex: 1, child: KeypadLayout()),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }



}
