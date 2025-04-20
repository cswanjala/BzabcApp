import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/modules/who_is_learning/controllers/who_is_learning_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class WhoIsLearningView extends BaseView<WhoIsLearningController> {
  WhoIsLearningView({super.key});

  @override
  bool safeArea() {
    return false;
  }

  @override
  Widget body(BuildContext context) {
    return Stack(
      children: [
        Opacity(
          opacity: 0.4,
          child: SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset(
              Images.backImg,
              fit: BoxFit.fill,
            ),
          ),
        ),
        SingleChildScrollView(
          child: Column(
            children: [
              ThemeHelper.verticalSpaceSmall,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: Container()),
                  // Container(
                  //   decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(14),
                  //       boxShadow: [
                  //         BoxShadow(
                  //           color: Colors.white,
                  //           offset: const Offset(0, 0),
                  //           blurRadius: 1.0,
                  //           spreadRadius: 1.0,
                  //         ),
                  //         BoxShadow(
                  //           color: Colors.white,
                  //           offset: const Offset(0.0, 0.0),
                  //           blurRadius: 0.0,
                  //           spreadRadius: 0.0,
                  //         ),
                  //       ]),
                  //   child: AdultLearnerTabWidget(),
                  // ),
                  Expanded(child: Container()),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Icon(
                      Icons.logout_rounded,
                      color: const Color(0xff00A0F1),
                      size: ScreenHelpers.isMobile ? 40 : 60,
                    ),
                  ),
                ],
              ),
              // ThemeHelper.verticalSpaceSmall,
              ThemeText.headingThree(
                AppStrings.whoIsLearning.tr,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              isMobile
                  ? ThemeHelper.verticalSpaceLargeX
                  : ThemeHelper.verticalSpaceMedium,
              Obx(
                () => GridView.builder(
                  shrinkWrap: true,
                  // physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ScreenHelpers.isMobile ? 4 : 5,
                    crossAxisSpacing: ScreenHelpers.isMobile ? 5.0 : 0,
                    mainAxisSpacing: ScreenHelpers.isMobile ? 5.0 : 0,
                  ),
                  itemCount: controller.allStudents.length,
                  itemBuilder: (context, index) {
                    StudentResponse student = controller.allStudents[index];

                    return GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        controller.studentLogin(username: student.username);
                      },
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: ScreenHelpers.isMobile ? 54 : 85,
                            backgroundColor: const Color(0xff04105A),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                ScreenHelpers.isMobile ? 54 : 85,
                              ),
                              child: CachedNetworkImage(
                                cacheManager:
                                    cacheConfig('student${student.id}', 30),
                                fit: BoxFit.cover,
                                imageUrl: student.avatar!,
                                placeholder: (context, url) => Shimmer(
                                  duration:
                                      const Duration(seconds: 2), //Default value
                                  interval: const Duration(
                                      seconds:
                                          1), //Default value: Duration(seconds: 0)
                                  color: Colors.white, //Default value
                                  colorOpacity: 0, //Default value
                                  enabled: true, //Default value
                                  direction: const ShimmerDirection
                                      .fromLTRB(), //Default Value
                                  child: Container(
                                    color: Colors.grey[400]!,
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error),
                              ),
                              // FadeInImage.assetNetwork(
                              //   placeholder: "assets/images/default_user.png",
                              //   image: student.avatar!,
                              //   fit: BoxFit.cover,
                              // ),
                            ),
                          ),
                          ThemeText.body(
                            student.firstName + " " + student.lastName!,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
