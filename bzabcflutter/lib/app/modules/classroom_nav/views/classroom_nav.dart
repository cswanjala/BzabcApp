import 'package:bzabcflutter/app/core/base/base_view.dart';

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/classroom_nav/controllers/classroom_nav_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:bzabcflutter/app/data/remote/profile_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:bzabcflutter/app/core/widget/core/bzbutton.dart';
import 'package:bzabcflutter/app/core/widget/core/bzimage.dart';

class ClassroomNavScreen extends BaseView<ClassroomNavController> {
  ClassroomNavScreen({super.key});

  @override
  Widget body(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: DefaultTabController(
        length: 2,
        child: Container(
          constraints: const BoxConstraints.expand(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTabBar(context),
              _buildView(context),
              _buildBottom(context),
            ],
          ),
        ),
      ),
    );
  }

  /// Middle section of the view.
  /// Contains list of classrooms
  Widget _buildView(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildCoursesView(),
              _buildTestsView(),
            ],
          ),
        ),
      ),
    );
  }

  /// List of courses
  Widget _buildCoursesView() {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: _buildCourseList(),
    );
  }

  List<Widget> _buildCourseList() {
    ProfileService profileService = Get.find();

    List<Widget> list = [];

    for (var c in profileService.classrooms) {
      Classroom course = c;
      list.add(
        GestureDetector(
          onTap: () {
            Get.toNamed(Routes.course, arguments: c);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            child: BzImage(
              uri: course.courseImage,
            ),
          ),
        ),
      );
    }
    return list;
  }

  /// Bottom row of buttons
  Widget _buildBottom(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.1),
      ),
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            BzButton(
              onTap: () {},
              asset: "assets/static/stop.png",
              size: 44.0,
            ),
            BzButton(
              onTap: () {},
              asset: "assets/static/autoguide.png",
              size: 44.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestsView() {
    return Text(AppStrings.empty.tr);
  }

  Widget _makeTab(text) {
    return Tab(
        child: Text(
      text,
      style: const TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.bold,
      ),
    ));
  }

  Widget _buildTabBar(BuildContext context) {
    return TabBar(
      tabs: [
        _makeTab(AppStrings.course.tr),
        _makeTab(AppStrings.tests.tr),
      ],
    );
  }

  // @override
  // String? appBarText() {
  //   return '';
  // }

  @override
  bool safeArea() {
    return false;
  }

  // @override
  // bool resizeToAvoidBottomInset() {
  //   return true;
  // }
}
