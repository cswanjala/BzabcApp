/// course_nav.dart
///
/// Course and Test Selection screen
///
/// This layout is to be replaced by new UI design.
library;

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/config.dart';
import 'package:bzabcflutter/app/data/remote/profile_service.dart';
import 'package:bzabcflutter/app/modules/course_nav/controllers/course_nav_controller.dart';
import 'package:bzabcflutter/app/modules/course_nav/widget/lessonbutton.dart';
import 'package:bzabcflutter/app/modules/course_nav/widget/unitbutton.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/core/widget/core/avatar.dart';
import 'package:bzabcflutter/app/core/widget/core/bzbutton.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseNavScreen extends BaseView<CourseNavController> {
  CourseNavScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _buildLeftPanel(context),
          _buildMainPanel(context),
        ],
      ),
    );
  }

  Widget _buildLeftPanel(BuildContext context) {
    ProfileService profileService = Get.find();

    return Expanded(
      flex: 0,
      child: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: const BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.all(Radius.circular(6.0)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UserAvatar(
                userName: profileService.userName!,
                avatarUrl: profileService.userAvatar,
              ),
              const BzButton(
                size: 56.0,
                asset: StaticAssets.iconCourse,
              ),
              const Row(
                children: [
                  Column(children: [
                    BzButton(
                      size: 48.0,
                      asset: StaticAssets.iconPlay,
                    )
                  ]),
                  Column(
                    children: [
                      BzButton(
                        size: 48.0,
                        asset: StaticAssets.iconStop,
                      ),
                      BzButton(
                        size: 48.0,
                        asset: StaticAssets.iconAUtoGuide,
                      ),
                    ],
                  )
                ],
              )
            ],
          )),
    );
  }

  Widget _buildMainPanel(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Column(
              children: [
      /// Unit list
      _buildSmallUnitList(context),

      _buildUnitList(context),

      Obx(() => Text(
          controller.template!.courseUnits[controller.currentUnit.value].unitName)),

      /// Lesson content list
      _buildLessonList(context),
              ],
            ),
    );
  }

  Widget _buildLessonList(context) {
    return Expanded(
        flex: 1,
        child: Container(
          padding: const EdgeInsets.all(8.0),
          child: Obx(() {
            return GridView.count(
              childAspectRatio: 4.0 / 3.0,
              scrollDirection: Axis.vertical,
              crossAxisCount: 3,
              children: _buildLessonListItems(context),
            );
          }),
        ));
  }

  List<Widget> _buildLessonListItems(BuildContext context) {
    List<Widget> list = [];

    for (var element in controller.template!.courseUnits[controller.currentUnit.value].lessons) {
      list.add(Container(
        padding: const EdgeInsets.all(6.0),
        child: LessonButton(
          lessonName: element.lessonName,
          imageUrl: controller.template!.urlForImage(element.lessonImage),
          onTap: () {
            if (element.presentation != null) {
              // There is a movie, play it.
              Get.toNamed(Routes.movie, arguments: element.presentation);
            } else {
              // No movie, this should be a quiz.
<<<<<<< HEAD
              if (kDebugMode) {
                print('question ');
              }
              Get.toNamed(Routes.question, arguments: element);
=======
              Get.toNamed(Routes.Question, arguments: element);
>>>>>>> review
            }
          },
        ),
      ));
    }
    return list;
  }

  Widget _buildSmallUnitList(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(
        horizontal: 44,
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: _buildUnitListSmallItems(context),
      ),
    );
  }

  Widget _buildUnitList(BuildContext context) {
    return Container(
      height: 100,
      clipBehavior: Clip.none,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        children: [
          _leftArrowButton(),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraint) {
                double w = constraint.maxWidth / 6.0 - 8.0;
                return ListView(
                  scrollDirection: Axis.horizontal,
                  children: _buildUnitListItems(context, w),
                );
              },
            ),
          ),
          _rightArrowButton(),
        ],
      ),
    );
  }

  List<Widget> _buildUnitListItems(BuildContext context, double width) {
    List<Widget> list = [];

    var units = controller.template!.courseUnits;

    units.asMap().forEach((i, c) {
<<<<<<< HEAD
      // var unum = i + 1;
      list.add(Obx(() {
        return UnitButton(
          onTap: () {
            if (kDebugMode) {
              print("tapped ${i + 1}");
            }
=======
      list.add(Obx(() {
        return UnitButton(
          onTap: () {
>>>>>>> review
            controller.toUnit(i);
          },
          unitName: "Unit ${i + 1}",
          thumbnailKey: controller.template!.urlForImage(units[i].unitImage!),
          hilite: controller.currentUnit.value == i,
          //unitName: c['name'],
        );
      }));
    });
    return list;
  }

  List<Widget> _buildUnitListSmallItems(BuildContext context) {
    List<Widget> list = [];

    var units = controller.template!.courseUnits;

    units.asMap().forEach((i, c) {
<<<<<<< HEAD
      // var unum = i + 1;
=======
>>>>>>> review
      list.add(UnitSmallIcon(
        thumbnailKey: controller.template!.urlForImage(units[i].unitImage!),
      ));
    });
    return list;
  }

  Widget _leftArrowButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        constraints: const BoxConstraints(
          minHeight: 64,
          maxWidth: 32,
          minWidth: 32,
        ),
        decoration: const BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(12.0),
            bottomRight: Radius.circular(12.0),
          ),
        ),
        child: const Center(
          child: Icon(
            Icons.keyboard_arrow_left,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _rightArrowButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        constraints: const BoxConstraints(
          minHeight: 64,
          maxWidth: 32,
          minWidth: 32,
        ),
        decoration: const BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(12.0),
            topLeft: Radius.circular(12.0),
          ),
        ),
        child: const Center(
          child: Icon(
            Icons.keyboard_arrow_right,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
