import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/widget/lessons_tab.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:bzabcflutter/app/modules/course_details/controllers/course_details_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class ChooseUnitSliderTop extends StatefulWidget {
  const ChooseUnitSliderTop({
<<<<<<< HEAD
    Key? key,
=======
    super.key,
>>>>>>> review
    required this.classroom,
    required this.selectedIndex,
    required this.unitChanged,
  });

  final Classrooms classroom;
  final int selectedIndex;
  final Function(int index) unitChanged;

  @override
  State<ChooseUnitSliderTop> createState() => _ChooseUnitSliderTopState();
}

class _ChooseUnitSliderTopState extends AppScreenState<ChooseUnitSliderTop> {
  final CarouselController _controller = CarouselController();
  late final List<Unit> _courseUnits =
      widget.classroom.getCourseTemplate().courseUnits;

  int _currentIndex = 0;
  late final double _cellsMargin = ScreenHelpers.isMobile ? 8 : 10;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.selectedIndex;
  }

  @override
  void didUpdateWidget(covariant ChooseUnitSliderTop oldWidget) {
    if (_currentIndex != widget.selectedIndex) {
      setState(() {
        _currentIndex = widget.selectedIndex;
        _controller.jumpToPage(_currentIndex);
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return SizedBox(
      height: double.infinity,
      child: Column(
        children: [
          SizedBox(
            height: deviceUtils.screenSize.height,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      bottom: ScreenHelpers.isMobile ? 10.0 : 0.0),
                  child: LessonsTab(false, '', false, previous2,
                      isIcon: true, icon: Icons.arrow_back_ios_new),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CarouselSlider.builder(
                    carouselController: _controller,
                    options: CarouselOptions(
                      initialPage: _currentIndex,
                      disableCenter: true,
                      //clipBehavior: Clip.antiAliasWithSaveLayer,
                      pageSnapping: true,
                      padEnds: false,
                      autoPlay: false,
                      enableInfiniteScroll: false,
                      enlargeCenterPage: false,
                      viewportFraction: (100.h <= 375) ? 0.25 : 0.2,
                      scrollPhysics: const ClampingScrollPhysics(),
                      onPageChanged: (index, reason) {
                        if (reason != CarouselPageChangedReason.controller) {
                          _setPage(index);
                        }
                      },
                    ),
                    itemCount:
                        widget.classroom.getCourseTemplate().courseUnits.length,
                    itemBuilder: (BuildContext context, int itemIndex,
                        int pageViewIndex) {
                      return InkWell(
                        splashColor: Colors.transparent,
                        onTap: () {
                          _setPage(itemIndex);
                        },
                        child: _buildSliderHeading(
                            deviceUtils,
                            widget.classroom
                                .getCourseTemplate()
                                .courseUnits[itemIndex],
                            itemIndex),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Padding(
                  padding: EdgeInsets.only(
                      bottom: ScreenHelpers.isMobile ? 10.0 : 0.0),
                  child: LessonsTab(false, '', false, next2,
                      isIcon: true, icon: Icons.arrow_forward_ios),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderHeading(DeviceUtils deviceUtils, Unit unit, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: _cellsMargin),
      child: Stack(
        fit: StackFit.loose,
        alignment: Alignment.topCenter,
        children: [
          _currentIndex == index
              ? AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(
                    Images.selectedBgSliderImg,
                  ),
                )
              : const SizedBox(),
          GetX<CourseDetailsController>(builder: (controller) {
            final unitData = controller.unitsData[unit.unitId];
            return _buildCellContent(deviceUtils, unit, unitData, index);
          }),
          _currentIndex == index
              ? Positioned(
                  bottom: ScreenHelpers.isMobile ? 15 : 10,
                  child: Container(
                    height: ScreenHelpers.isMobile ? 5 : 8,
                    width: ScreenHelpers.isMobile ? 5 : 8,
                    decoration: const BoxDecoration(
                      color: ThemeColor.greenColor,
                      borderRadius: BorderRadius.all(Radius.circular(100)),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget _buildCellContent(
      DeviceUtils deviceUtils, Unit unit, Units? unitData, int index) {
    final gradientColors = _unitStatusGradientColors(unitData);
    final borderColor = _unitStatusBorderColor(unitData);

    return Container(
      alignment: Alignment.topCenter,
      child: AspectRatio(
        aspectRatio: 1.22,
        child: Center(
          child: AspectRatio(
            aspectRatio: 1,
            child: FractionallySizedBox(
              heightFactor: 0.8,
              widthFactor: 0.8,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: gradientColors),
                  border: Border.all(
                      color: borderColor,
                      width: ScreenHelpers.isMobile ? 1.7 : 2),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      spreadRadius: 1,
                      color: Colors.white.withOpacity(0.8),
                    )
                  ],
                  borderRadius: const BorderRadius.all(Radius.circular(100)),
                ),
                child: Container(
                  margin: const EdgeInsets.all(5),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: CachedNetworkImage(
                      imageUrl: unit.unitImage != null && unit.unitImage != ""
                          ? widget.classroom
                              .getCourseTemplate()
                              .urlForImage(unit.unitImage!)
<<<<<<< HEAD
                          : widget.classroom.courseImage,
=======
                          : widget.classroom.course_image,
>>>>>>> review
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _setPage(int index) {
    if (_currentIndex == index) {
      return;
    }

    setState(() {
      _currentIndex = index;
      widget.unitChanged(_currentIndex);
    });
  }

  void previous2() {
    _controller.previousPage();

    if (_currentIndex == 0) {
      return;
    }
    setState(() {
      _currentIndex = _currentIndex - 1;
      widget.unitChanged(_currentIndex);
    });
  }

  void next2() {
    if (_currentIndex >= _courseUnits.length - 1) {
      return;
    }
    _controller.nextPage();
    setState(() {
      _currentIndex = _currentIndex + 1;
      widget.unitChanged(_currentIndex);
    });
  }

  List<Color> _unitStatusGradientColors(Units? unitData) {
    if (unitData?.status == 1) {
      return [AppColors.colorYellow, AppColors.progressOrange];
    }

    if (unitData?.status == 2) {
      return [AppColors.greenLinearGradientColor, ThemeColor.greenColor];
    }

    return [AppColors.greyProgressBarColor, AppColors.greySmallColor];
  }

  Color _unitStatusBorderColor(unitData) {
    if (unitData?.status == 1) {
      return AppColors.starYellow;
    }

    if (unitData?.status == 2) {
      return AppColors.greenBorderColor;
    }

    return AppColors.progressGrey;
  }
}
