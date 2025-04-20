import 'dart:ui';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class CourseDetailsWidget extends StatefulWidget {
  // final double itemCount;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final Classrooms classroom;
  const CourseDetailsWidget(
    this.crossAxisCount,
    this.crossAxisSpacing, {
    required this.classroom,
    super.key,
  });

  @override
  State<CourseDetailsWidget> createState() => _CourseDetailsWidgetState();
}

class _CourseDetailsWidgetState extends AppScreenState<CourseDetailsWidget> {
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      padding:
          EdgeInsets.only(left:ScreenHelpers.isMobile ? 15 : 25, right:ScreenHelpers.isMobile ? 15 : 25),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.loose,
              alignment: Alignment.bottomRight,
              children: [
                InkWell(
                  onTap: () {
<<<<<<< HEAD
                    Get.toNamed(Routes.chooseUnit,
=======
                    Get.toNamed(Routes.ChooseUnit,
>>>>>>> review
                        arguments: {'classroom': widget.classroom});
                  },
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    child: Container(
                      decoration: BoxDecoration(
                        color: ThemeColor.skyBlueColor.withOpacity(0.32),
                        borderRadius: const BorderRadius.all(Radius.circular(20)),
                      ),
                      padding: const EdgeInsets.all(30),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 40.0,
                          sigmaY: 40.0,
                        ),
                        child: Container(
                          padding: EdgeInsets.only(right:ScreenHelpers.isMobile ? 15 : 25),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: 3.8 / 5,
                                child: Container(
                                  height: double.infinity,
                                  width: double.infinity,
                                  margin: EdgeInsets.only(
                                      right:ScreenHelpers.isMobile ? 15 : 30),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.white,
                                          width:ScreenHelpers.isMobile ? 2.5 : 4),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10))),
                                  child: ClipRRect(
                                    borderRadius:
                                        const BorderRadius.all(Radius.circular(10)),
                                    child: CachedNetworkImage(
                                      fit: BoxFit.cover,
<<<<<<< HEAD
                                      imageUrl: widget.classroom.courseImage,
=======
                                      imageUrl: widget.classroom.course_image,
>>>>>>> review
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ThemeText.headingOne(
                                        widget.classroom
                                            .getCourseTemplate()
                                            .courseName,
                                        color: Colors.white,
                                        fontSize:ScreenHelpers.isMobile ? 17 : 24,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      SizedBox(height:ScreenHelpers.isMobile ? 3 : 8),
                                      ThemeText.body(
                                        'Level 1',
                                        color: Colors.white,
                                        fontSize:ScreenHelpers.isMobile ? 15 : 17,
                                        fontWeight: FontWeight.normal,
                                      ),
                                      SizedBox(height:ScreenHelpers.isMobile ? 10 : 20),
                                      Expanded(
                                        child: Container(
                                          height: double.infinity,
                                          margin: const EdgeInsets.only(right: 30),
                                          // width: 23.w,
                                          child: Text(
                                            widget.classroom
                                                .getCourseTemplate()
                                                .courseDescription,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize:ScreenHelpers.isMobile ? 12 : 20,
                                              fontWeight: FontWeight.normal,
                                              height: 1.2,
                                              fontFamily: 'Arial',
                                            ),
                                            // overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
<<<<<<< HEAD
=======
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  bottom: 20,
                  child: InkWell(
                    onTap: () {
                      Get.toNamed(Routes.ChooseUnit,
                          arguments: {'classroom': widget.classroom});
                    },
                    child: Container(
                      padding: const EdgeInsets.all(0),
                      height:ScreenHelpers.isMobile ? 50 : 92,
                      width:ScreenHelpers.isMobile ? 50 : 92,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            ThemeColor.greenColor,
                            ThemeColor.yellowGradientColor
                          ],
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.imageBoxshadowColor,
                            offset: Offset(0, 3),
                            blurRadius: 6.0,
                            spreadRadius: 6.0,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size:ScreenHelpers.isMobile ? 30 : 60,
>>>>>>> review
                      ),
                    ),
                  ),
                ),
<<<<<<< HEAD
                Positioned(
                  right: 20,
                  bottom: 20,
                  child: InkWell(
                    onTap: () {
                      Get.toNamed(Routes.chooseUnit,
                          arguments: {'classroom': widget.classroom});
                    },
                    child: Container(
                      padding: const EdgeInsets.all(0),
                      height:ScreenHelpers.isMobile ? 50 : 92,
                      width:ScreenHelpers.isMobile ? 50 : 92,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            ThemeColor.greenColor,
                            ThemeColor.yellowGradientColor
                          ],
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.imageBoxshadowColor,
                            offset: Offset(0, 3),
                            blurRadius: 6.0,
                            spreadRadius: 6.0,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size:ScreenHelpers.isMobile ? 30 : 60,
                      ),
                    ),
                  ),
                ),
=======
>>>>>>> review
              ],
            ),
          ),
        ],
      ),
    );
  }
}
