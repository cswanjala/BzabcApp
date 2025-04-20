import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/lessons_tab.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/choose_unit/controllers/choose_unit_controller.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class ChooseUnitSliderBottom extends StatefulWidget {
  const ChooseUnitSliderBottom(
<<<<<<< HEAD
      {Key? key, required this.classroom, required this.unitIndex})
      : super(key: key);
=======
      {super.key, required this.classroom, required this.unitIndex});
>>>>>>> review
  final Classrooms classroom;
  final int unitIndex;

  @override
  State<ChooseUnitSliderBottom> createState() => _ChooseUnitSliderBottomState();
}

class _ChooseUnitSliderBottomState
    extends AppScreenState<ChooseUnitSliderBottom> {
  final controller = CarouselController();
  int activeIndex = 0;
  int unitIndex = 0;

  @override
  void initState() {
    super.initState();
    unitIndex = widget.unitIndex;
  }

  @override
  void didUpdateWidget(covariant ChooseUnitSliderBottom oldWidget) {
    if (oldWidget.unitIndex != widget.unitIndex) {
      setState(() {
        unitIndex = widget.unitIndex;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return CustomScrollView(slivers: <Widget>[
      SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 0,
          mainAxisSpacing: ScreenHelpers.isMobile ? 18.0 : 25.0,
          childAspectRatio: 1.225,
        ),
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            final image = widget.classroom
                .getCourseTemplate()
                .courseUnits[unitIndex]
                .lessons[index]
                .lessonImage;

            final lessonId = widget.classroom
                .getCourseTemplate()
                .courseUnits[unitIndex]
                .lessons[index]
                .lessonId;

            return buildSlider(image, index, lessonId);
          },
          childCount: widget.classroom
              .getCourseTemplate()
              .courseUnits[unitIndex]
              .lessons
              .length,
        ),
      ),
    ]);
  }

  Widget buildSlider(String? image, int index, String lessonId) {
    return LessonsTab(
      false,
      '',
      false,
      () {
        Unit unit = widget.classroom
            .getCourseTemplate()
            .courseUnits[widget.unitIndex];
        Get.toNamed(Routes.lessonScreen, arguments: {
          "classroom": widget.classroom,
          "unit": unit,
          "lesson": unit.lessons[index]
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 40,
            decoration: const BoxDecoration(
                color: ThemeColor.blueLotusColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 10),
              child: Row(
                children: [
                  ThemeText.headingOne(
                    '${index + 1}',
                    color: Colors.white,
                    fontSize: ScreenHelpers.isMobile ? 16 : 24,
                    fontWeight: FontWeight.w900,
                  ),
                  ThemeHelper.emptyExpanded(), ...List<Widget>.generate(
                    3,
                    (int index) => Obx(
                          () => Container(
                            height: 24,
                            width: 24,
                            margin: const EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Get.find<ChooseUnitController>()
                                    .attemptStatusColor(lessonId, index),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(.5),
                                    offset: const Offset(0, 0),
                                    blurRadius: 10,
                                  )
                                ]),
                          ),
<<<<<<< HEAD
                        )).toList()
=======
                        ))
>>>>>>> review
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20))),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                child: CachedNetworkImage(
                  imageUrl: image != null && image != ""
                      ? widget.classroom
                          .getCourseTemplate()
                          .urlForImage(image)
<<<<<<< HEAD
                      : widget.classroom.courseImage,
=======
                      : widget.classroom.course_image,
>>>>>>> review
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void previous() => controller.previousPage();
  void next() => controller.nextPage();
}
