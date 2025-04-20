import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/model/answer_status.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_instance.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class Q20Instance extends QuestionInstance {
  @override
<<<<<<< HEAD
  // ignore: overridden_fields
=======
>>>>>>> review
  final String typeId = "20";

  late String image;
  late String sound;
  late String label;
  late String solution;
  late List<String> text;

  Q20Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer.toLowerCase() == solution.toLowerCase());
  }
}

class Question20Body extends StatefulWidget {
<<<<<<< HEAD
  const Question20Body({super.key, 
=======
  const Question20Body({super.key,
>>>>>>> review
    required this.onCompleted,
    required this.questionInstance,
    required this.classrooms,
  });

  final Function onCompleted;
  final Q20Instance questionInstance;
  final Classrooms classrooms;

  @override
  _Question20BodyState createState() => _Question20BodyState();
}

class _Question20BodyState extends State<Question20Body> {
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
    double h = context.isPhone ? 80 : 100;
    List<Color> listOfColors1 = [
      Colors.red,
      const Color(0xff0000ff),
      Colors.yellow,
      Colors.brown,
      Colors.grey,
      Colors.white,
    ];
    List<Color> listOfColors2 = [
      const Color(0xff02ff00),
      Colors.orange,
      const Color(0xff75197b),
      const Color(0xfff3c2cb),
      Colors.black,
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 64,
            // vertical: 4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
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
                    const Align(
                      // top: 7,
                      alignment: Alignment.center,
                      child: Center(
                        child: Text(
                          'Color the fur Grey.',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 40,
                            fontWeight: FontWeight.w100,
                            fontFamily: 'FuturaPT',
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(top: 10, left: 20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                                child: ListView.builder(
                                    itemCount: listOfColors1.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        height: 38,
                                        width: 38,
                                        margin: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: listOfColors1[index],
                                          boxShadow: const [
                                            BoxShadow(
                                              color: AppColors
                                                  .imageBoxshadowColor,
                                              offset: Offset(0, 3),
                                              blurRadius: 6.0,
                                              spreadRadius: 6.0,
                                            ),
                                          ],
                                        ),
                                      );
                                    })),
                            Expanded(
                                child: Container(
                              padding: const EdgeInsets.only(top: 28),
                              child: ListView.builder(
                                  itemCount: listOfColors2.length,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      height: 38,
                                      width: 38,
                                      margin: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: listOfColors2[index],
                                        boxShadow: const [
                                          BoxShadow(
                                            color:
                                                AppColors.imageBoxshadowColor,
                                            offset: Offset(0, 3),
                                            blurRadius: 6.0,
                                            spreadRadius: 6.0,
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                            )),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 50,
                    ),
                    Expanded(
                      flex: 4,
                      child: Container(
                        alignment: Alignment.centerLeft,
                        child: CachedNetworkImage(
<<<<<<< HEAD
                          cacheManager: cacheConfig('1524088046853', 30),
=======
                          cacheManager: CacheConfig('1524088046853', 30),
>>>>>>> review
                          imageUrl:
                              'https://d3q0sn0d4pn16a.cloudfront.net/images/$imageSizeFolder/1524088046853.jpg',
                          placeholder: (context, url) => Shimmer(
                            duration: const Duration(seconds: 2), //Default value
                            interval: const Duration(
                                seconds:
                                    1), //Default value: Duration(seconds: 0)
                            color: Colors.white, //Default value
                            colorOpacity: 0, //Default value
                            enabled: true, //Default value
                            direction:
                                const ShimmerDirection.fromLTRB(), //Default Value
                            child: Container(
                              color: Colors.grey[400]!,
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                        //            Image.network(
                        //   'https://d3q0sn0d4pn16a.cloudfront.net/images/$imageSizeFolder/1524088046853.jpg',
                        // ),
                      ),
                    ),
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
