import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
<<<<<<< HEAD
// import 'package:bzabcflutter/app/core/values/app_strings.dart';
=======
>>>>>>> review
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Q60Instance extends QuestionInstance {
  @override
<<<<<<< HEAD
  // ignore: overridden_fields
=======
>>>>>>> review
  final String typeId = "60";

  late String image;
  late String sound;
  late String label;
  late String solution;
  late List<String> text;

  Q60Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer.toLowerCase() == solution.toLowerCase());
  }
}

class Question60Body extends StatefulWidget {
<<<<<<< HEAD
  const Question60Body({super.key, 
=======
  const Question60Body({super.key,
>>>>>>> review
    required this.onCompleted,
    required this.questionInstance,
    required this.classrooms,
  });

  final Function onCompleted;
  final Q60Instance questionInstance;
  final Classrooms classrooms;

  @override
  _Question60BodyState createState() => _Question60BodyState();
}

class _Question60BodyState extends State<Question60Body> {
  late CourseTemplate courseTemplate;

  @override
  void initState() {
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
<<<<<<< HEAD
    // double h = context.isPhone ? 80 : 100;
=======
>>>>>>> review
    double shapeBorderWidth = 21;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 64,
            vertical: 50,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  // height: h,
                  alignment: Alignment.bottomCenter,
                  child: Stack(
                    fit: StackFit.loose,
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        height: 128,
                        width: 128,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            width: shapeBorderWidth,
                            color: Colors.orange,
                          ),
                        ),
                      ),
                      Container(
                        height: double.infinity,
                        margin: const EdgeInsets.only(right: 107),
                        width: shapeBorderWidth,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

<<<<<<< HEAD
  



=======


>>>>>>> review
}
