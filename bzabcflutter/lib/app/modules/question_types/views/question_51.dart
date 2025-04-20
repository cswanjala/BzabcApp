import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question50_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/controllers/question_controller.dart';
import 'package:bzabcflutter/app/modules/question_types/views/question_10.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class Q51Instance extends QBaseInstance {
  @override
  // ignore: overridden_fields
  final String typeId = "51";
  late List<String> images;
  late String label;
  late String solution;
  late List<String> text;

  Q51Instance(super.qId, super.iterations, super.timer);

  @override
  bool checkAnswer(String answer) {
    return (answer.toLowerCase() == solution.toLowerCase());
  }
}

class Question51Body extends BaseView<Question50Controller> {
<<<<<<< HEAD
  Question51Body({super.key, 
=======
  Question51Body({super.key,
>>>>>>> review
    required this.onTap,
  });

  final Function onTap;

  @override
  Widget body(BuildContext context) {
<<<<<<< HEAD
    // double h = context.isPhone ? 80 : 100;
=======
>>>>>>> review
    Q51Instance questionInstance = controller.questionInstance as Q51Instance;
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTitle(questionInstance.label),
              Center(
                child:
                    GetBuilder<QuestionController>(builder: (getController) {
                  return Container(
                    height: constraints.maxHeight * 0.3,
                    alignment: Alignment.center,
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
                          key: Key(
                              (getController.questionInstance as Q51Instance)
                                  .text[index]),
                          child: Center(
                            child: Container(
                              color: Colors.blue.withOpacity(0.5),
                              padding: const EdgeInsets.only(
                                  top: 3, bottom: 8, left: 3, right: 8),
                              margin: index != 0
                                  ? const EdgeInsets.only(top: 10, right: 100)
                                  : const EdgeInsets.all(0),
                              child: Text(
                                questionInstance.text[index],
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      itemCount: questionInstance.text.length,
                      onReorder: getController.reOrder,
                    ),
                  );
                }),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 64,
                  vertical: 4,
                ),
                child: Row(
                    children: questionInstance.images
                        .map((image) => Expanded(
                              child: _buildQuizBox(
                                constraints,
                                imagePath: image,
                              ),
                            ))
                        .toList()),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: InkWell(
                  onTap: () {
                    // widget.onCompleted(widget.questionInstance.text.join());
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
      ),
    );
  }

  Widget _buildQuizBox(
    BoxConstraints constraints, {
    required String imagePath,
  }) {
    return Container(
      // height: constraints.maxHeight * 0.45,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        color: Colors.white,
      ),
      padding: const EdgeInsets.all(4),
      margin: const EdgeInsets.all(4),
      child: Column(
        children: [
          Center(
            child: Container(
              color: Colors.blue.withOpacity(0.5),
              height: 40,
              width: 80,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: SizedBox(
              height: 120,
              child: CachedNetworkImage(
<<<<<<< HEAD
                cacheManager: cacheConfig(imagePath, 30),
=======
                cacheManager: CacheConfig(imagePath, 30),
>>>>>>> review
                imageUrl: controller.template.urlForImage(imagePath),
                placeholder: (context, url) => Shimmer(
                  duration: const Duration(seconds: 1), //Default value
                  interval: const Duration(
                      seconds: 1), //Default value: Duration(seconds: 0)
                  color: Colors.white, //Default value
                  colorOpacity: 0, //Default value
                  enabled: true, //Default value
                  direction: const ShimmerDirection.fromLTRB(), //Default Value
                  child: Container(
                    color: Colors.grey[400]!,
                    height: 100,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
              // Image.network(
              //   controller.template.urlForImage(imagePath),
              // ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTitle(String question) {
    return SizedBox(
      height: ScreenHelpers.isMobile ? 36 : 50,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xffc8c7c7),
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: 64,
          vertical: 4,
        ),
        child: Center(
          child: Text(
            question,
          ),
        ),
      ),
    );
  }

<<<<<<< HEAD
  
=======
>>>>>>> review

  @override
  bool safeArea() {
    return false;
  }

}
