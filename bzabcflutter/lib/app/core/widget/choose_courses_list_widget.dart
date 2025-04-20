// ignore_for_file: must_be_immutable

import 'dart:io';
import 'package:bzabcflutter/app/core/utils/functions.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:bzabcflutter/app/core/base/input_decorations.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/widgets/course_sticker.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/modules/enrollments/widget/book_image_with_green_circle_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:rive/rive.dart';

class ChooseCoursesListWidget extends StatelessWidget {
  final bool showCoursesTab;
  final RxList<SearchStoreItemResponse> allCourses;
  final RxList<dynamic> enrolledCourses;
  final bool isRegisterChooseScreen;
  final int? selectedChildIndex;
  final List<RiveAnimationController>? riveAnimationControllers;
  final Function(SearchStoreItemResponse, int) onSelectedAssignCourse;

  bool isMobile = ScreenHelpers.isMobile;
  double filterHeight = 6.h;
  RxBool visibleFilters = false.obs;
  late Rx<RxList<SearchStoreItemResponse>> allCoursesFromWidget =
      allCourses.obs;
  late Rx<RxList<SearchStoreItemResponse>> displayedCourses =
      allCoursesFromWidget;
  TextEditingController titleSearchQueryController = TextEditingController();

  SMITrigger? downTouch;
  SMITrigger? upTouch;

  ChooseCoursesListWidget({
    super.key,
    this.showCoursesTab = true,
    required this.allCourses,
    required this.enrolledCourses,
    this.isRegisterChooseScreen = false,
    this.selectedChildIndex,
    this.riveAnimationControllers,
    required this.onSelectedAssignCourse,
  });

  double spacing = (Platform.isIOS && ScreenHelpers.isTablet) ? 2.w : 3.w;

  void _onRiveInit(Artboard artboard) {
    final controller =
        StateMachineController.fromArtboard(artboard, 'state_machine_filter');
    artboard.addController(controller!);
    // Get a reference to the "bump" state machine input
    downTouch = controller.findInput<bool>('down_touch') as SMITrigger;
    upTouch = controller.findInput<bool>('up_touch') as SMITrigger;
  }

  @override
  Widget build(BuildContext context) {
    FontSizer().init(context);

    return Container(
      color: isRegisterChooseScreen ? Colors.transparent : AppColors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 15 : 20,
        vertical: 2.h,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: (!isRegisterChooseScreen && isHardWareMargins(context))
              ? 4.1.w
              : 2.0,
          right: isHardWareMargins(context) ? 4.1.w : 2.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    isMobile ? 10 : 20,
                  ),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  right: ScreenHelpers.isMobile ? 22 : 30,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    isMobile
                        ? ThemeText.body(
                            AppStrings.chooseCourse.tr,
                            color: AppColors.black,
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5.sp,
                          )
                        : Text(
                            AppStrings.chooseCourse.tr,
                            style: TextStyle(
                              color: AppColors.black,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                    GestureDetector(
                      onTap: () {
                        (visibleFilters.value == true)
                            ? upTouch?.fire()
                            : downTouch?.fire();

                        visibleFilters.value = !visibleFilters.value;
                      },
                      child: SizedBox(
                        height: filterHeight,
                        width: filterHeight,
                        child: RiveAnimation.asset(
                          'assets/rive/icons/filter-icon2.riv',
                          onInit: _onRiveInit,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            isRegisterChooseScreen
                ? Center(
                    child: Container(
                      width: 30.w,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: isMobile ? 10 : 30.0,
                      ),
                      child: _searchFieldWithVisibility(context),
                    ),
                  )
                : Container(),
            Obx(
              () => Visibility(
                visible: visibleFilters.value,
                child: _courseFilterWidgets(context),
              ),
            ),
            showCoursesTab
                ? SizedBox(
                    height: isMobile
                        ? isRegisterChooseScreen
                            ? 70.h
                            : 28.h
                        : isRegisterChooseScreen
                            ? 32.h
                            : 25.h,
                    child: Obx(
                      () => GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isRegisterChooseScreen
                              ? (isMobile
                                  ? isRegisterChooseScreen
                                      ? 4
                                      : 5
                                  : 4)
                              : 1,
                          crossAxisSpacing: 5.0,
                          mainAxisSpacing: spacing,
                          childAspectRatio:
                              isRegisterChooseScreen ? (2.1 / 3.3) : 1.425,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: isMobile
                              ? ThemeHelper.smallestSpace
                              : ThemeHelper.smallSpace,
                          horizontal: isMobile ? 0 : ThemeHelper.smallerSpace,
                        ),
                        physics: isRegisterChooseScreen
                            ? const ClampingScrollPhysics()
                            : const AlwaysScrollableScrollPhysics(),
                        shrinkWrap: isRegisterChooseScreen ? true : false,
                        itemCount: displayedCourses.value.length,
                        scrollDirection: isRegisterChooseScreen
                            ? Axis.vertical
                            : Axis.horizontal,
                        itemBuilder: (_, index) {
                          bool isAssigned = false;
                          if (isRegisterChooseScreen == false) {
                            if (enrolledCourses.isNotEmpty) {
                              SearchStoreItemResponse course =
                                  displayedCourses.value[index];
                              for (var j = 0;
                                  j <
                                      (enrolledCourses[selectedChildIndex!]
                                              .enrollments as List<Enrollments>)
                                          .length;
                                  j++) {
                                Enrollments enrollment =
                                    (enrolledCourses[selectedChildIndex!]
                                        .enrollments as List<Enrollments>)[j];

                                if (enrollment.courseId == course.courseId) {
                                  isAssigned = true;
                                }
                              }
                            }
                          }
                          bool isPremiumVal = false;
                          if ((displayedCourses.value[index]).isPremium !=
                                  null &&
                              (displayedCourses.value[index]).isPremium != 0) {
                            isPremiumVal = true;
                          }

                          return AspectRatio(
                            aspectRatio: 1.425,
                            child: Stack(
                              fit: StackFit.loose,
                              children: <Widget>[
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Obx(
                                    () => Opacity(
                                      opacity: isAssigned ? 0.7 : 1,
                                      child: BookImageWithGreenCircleCheckbox<
                                          SearchStoreItemResponse>(
                                        containerWidth: double.maxFinite,
                                        imageName: "http:${displayedCourses
                                                .value[index].thumbnail}",
                                        radius: 10,
                                        course: displayedCourses.value[index],
                                        onSelectedCourse: (course) {
                                          SearchStoreItemResponse allcourses =
                                              displayedCourses.value[index];
                                          int ispremuimValue =
                                              allcourses.isPremium!;
                                          if (isAssigned == false) {
                                            onSelectedAssignCourse(
                                                course, ispremuimValue);
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                (isRegisterChooseScreen == true)
                                    ? Align(
                                        alignment: Alignment.bottomCenter,
                                        child: InkWell(
                                          onTap: () {
                                            SearchStoreItemResponse allcourses =
                                                displayedCourses.value[index];
                                            int ispremuimValue =
                                                allcourses.isPremium!;
                                            if (isAssigned == false) {
                                              onSelectedAssignCourse(
                                                  allcourses, ispremuimValue);
                                            }
                                          },
                                          child: Container(
                                            height: ScreenHelpers.isMobile
                                                ? ScreenHelpers.isSmallMobile
                                                    ? 24
                                                    : 32
                                                : 45,
                                            width: ScreenHelpers.isMobile
                                                ? ScreenHelpers.isSmallMobile
                                                    ? 24
                                                    : 32
                                                : 45,
                                            margin: EdgeInsets.only(
                                              bottom: ScreenHelpers.isMobile
                                                  ? ScreenHelpers.isSmallMobile
                                                      ? 12.0
                                                      : 16.0
                                                  : 30.0,
                                            ),
                                            decoration: BoxDecoration(
                                                color: isPremiumVal
                                                    ? AppColors
                                                        .colorPrimaryGreen
                                                        .withOpacity(0.9)
                                                    : const Color(0xffffb822),
                                                borderRadius: const BorderRadius.all(
                                                    Radius.circular(50))),
                                            child: Center(
                                              child: Text(
                                                '+',
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        ScreenHelpers.isMobile
                                                            ? 20
                                                            : 35),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    : isAssigned
                                        ? CourseSticker(
                                            containerwidth: containerWidth,
                                            backColor: isPremiumVal
                                                ? AppColors.colorPrimaryGreen
                                                    .withOpacity(0.9)
                                                : isAssigned
                                                    ? const Color(0xffffb822)
                                                    : const Color(0xffebedf2),
                                            text: "Assigned",
                                            borderRadius: isMobile ? 1.5 : 3,
                                            showSticker: true,
                                            textColor: isPremiumVal
                                                ? Colors.white
                                                : isAssigned
                                                    ? Colors.black
                                                        .withOpacity(0.5)
                                                    : Colors.black
                                                        .withOpacity(0.8),
                                          )
                                        : Container(),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: isMobile ? 2 : 7,
                                    horizontal: isMobile ? 5 : 8,
                                  ),
                                  margin: EdgeInsets.all(
                                    isMobile ? 5 : 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isPremiumVal
                                        ? Colors.white
                                        : AppColors.colorAccent,
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(isMobile ? 8 : 12)),
                                  ),
                                  child: Text(
                                    // '${allCoursesFromWidget[index].target}',
                                    isPremiumVal ? 'PREMIUM' : 'FREE',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: isMobile ? 12.sp : 11.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.all(20),
                    child: ThemeText.subheading(
                      "Courses Not Found...",
                      color: ThemeColor.blackColor.withOpacity(.8),
                      fontWeight: FontWeight.w700,
                      fontSize: 15.sp,
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _searchFieldWithVisibility(BuildContext context) {
    return Visibility(
      visible: visibleFilters.value,
      child: SizedBox(
        height: filterHeight,
        // color: Colors.lightGreen,
        child: TextField(
          onTap: () {},
          style: _textStyle,
          focusNode: FocusNode(),
          keyboardType: TextInputType.name,
          textAlign: TextAlign.justify,
          //  textAlignVertical: TextAlignVertical.top,
          controller: titleSearchQueryController,
          decoration: isRegisterChooseScreen
              ? kTextFieldDecoration2
              : kTextFieldDecoration3(context),
        ),
      ),
    );
  }

  Widget _searchField(BuildContext context) {
    return TextField(
      onTap: () {},
      style: _textStyle,
      focusNode: FocusNode(),
      keyboardType: TextInputType.name,
      textAlign: TextAlign.justify,
      //  textAlignVertical: TextAlignVertical.top,
      controller: titleSearchQueryController,
      decoration: kTextFieldDecoration3(context),
    );
  }

  void updateSearchFilter() {
    if (targetValue == '') {
      displayedCourses.value = allCourses;
    } else {
      displayedCourses.value = allCourses
          .where((element) => element.target!.title == targetValue)
          .toList()
          .obs;
    }
  }

  final double containerWidth = 12.w;
  final TextStyle? _textStyle = ScreenHelpers.isMobile
      ? FontSizer.arialNarrow11
      : FontSizer.arialNarrow16;
  String publisherValue = '';
  String subjectValue = '';
  String targetValue = '';

  Widget _courseFilterWidgets(BuildContext context) {
    List<DropdownMenuItem<String>> publisherMenu = [
      DropdownMenuItem(
        value: '',
        child: Text(
          'PUBLISHER',
          style: _textStyle?.copyWith(
            color: isRegisterChooseScreen ? Colors.white : Colors.black,
          ),
        ),
      ),
    ];
    List<DropdownMenuItem<String>> subjectMenu = [
      DropdownMenuItem(
        value: '',
        child: Text(
          'SUBJECT',
          style: _textStyle?.copyWith(
            color: isRegisterChooseScreen ? Colors.white : Colors.black,
          ),
        ),
      ),
    ];
    List<DropdownMenuItem<String>> targetMenu = [
      DropdownMenuItem(
        value: '',
        child: Text('TARGET',
            style: _textStyle?.copyWith(
                color: isRegisterChooseScreen ? Colors.white : Colors.black)),
      ),
    ];
    List<String> publishers = [];
    List<Subject> subjects = [];
    List<int> subjectIDs = [];
    List<Target> targets = [];
    List<int> targetIDs = [];

    for (SearchStoreItemResponse course in allCourses.toList()) {
      if (course.publisher != null && !publishers.contains(course.publisher)) {
        publishers.add(course.publisher!);
        publisherMenu.add(DropdownMenuItem(
          value: course.publisher,
          child: Text('${course.publisher}'),
        ));
      }
      if (course.subject != null && !subjectIDs.contains(course.subject!.id)) {
        subjects.add(course.subject!);
        subjectIDs.add(course.subject!.id);
        subjectMenu.add(DropdownMenuItem(
          value: course.subject!.title,
          child: Text(course.subject!.title),
        ));
      }
      if (course.target != null && !targetIDs.contains(course.target!.id)) {
        targets.add(course.target!);
        targetIDs.add(course.target!.id);
        targetMenu.add(DropdownMenuItem(
          value: course.target!.title,
          child: Text(course.target!.title),
        ));
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
          flex: 1,
          child: SizedBox(
            width: containerWidth,
            // decoration: BoxDecoration(
            //   border: Border.all(
            //     width: 2,
            //   ),
            // ),
            child: Theme(
              data: Theme.of(context).copyWith(
                brightness:
                    isRegisterChooseScreen ? Brightness.dark : Brightness.light,
              ),
              child: ValueBuilder<dynamic>(
                builder: (value, updateFn) => DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                      style: ThemeStyle.body2Style.copyWith(
                        color: isRegisterChooseScreen
                            ? ThemeColor.whiteColor
                            : ThemeColor.blackColor,
                      ),
                      dropdownColor: isRegisterChooseScreen
                          ? ThemeColor.backgroundBlueColor
                          : ThemeColor.whiteColor,
                      value: targetValue,
                      items: targetMenu,
                      onChanged: updateFn,
                      isExpanded: true),
                ),
                onUpdate: (value) {
                  targetValue = value!;
                  updateSearchFilter();
                },
                // onDispose: () => print("Widget unmounted"),
              ),
            ),
          ),
        ),
        SizedBox(width: spacing),
        Expanded(
          flex: 1,
          child: SizedBox(
            // decoration: BoxDecoration(
            //   border: Border.all(
            //     width: 2,
            //   ),
            // ),
            width: containerWidth,
            child: Theme(
              data: Theme.of(context).copyWith(
                brightness:
                    isRegisterChooseScreen ? Brightness.dark : Brightness.light,
              ),
              child: ValueBuilder<dynamic>(
                builder: (value, updateSubjectFn) =>
                    DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    style: ThemeStyle.body2Style.copyWith(
                      color: isRegisterChooseScreen
                          ? ThemeColor.whiteColor
                          : ThemeColor.blackColor,
                    ),
                    dropdownColor: isRegisterChooseScreen
                        ? ThemeColor.backgroundBlueColor
                        : ThemeColor.whiteColor,
                    value: subjectValue,
                    items: subjectMenu,
                    onChanged: updateSubjectFn,
                    isExpanded: true,
                  ),
                ),
                onUpdate: (value) => subjectValue = value!,
                // onDispose: () => print("Widget unmounted"),
              ),
            ),
          ),
        ),
        SizedBox(width: spacing),
        Expanded(
          flex: 1,
          child: SizedBox(
            // decoration: BoxDecoration(
            //   border: Border.all(
            //     width: 2,
            //   ),
            // ),
            width: containerWidth,
            child: Theme(
              data: Theme.of(context).copyWith(
                brightness:
                    isRegisterChooseScreen ? Brightness.dark : Brightness.light,
              ),
              child: ValueBuilder<dynamic>(
                builder: (value, updatePublisherFn) =>
                    DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    style: ThemeStyle.body2Style.copyWith(
                      color: isRegisterChooseScreen
                          ? ThemeColor.whiteColor
                          : ThemeColor.blackColor,
                    ),
                    dropdownColor: isRegisterChooseScreen
                        ? ThemeColor.backgroundBlueColor
                        : ThemeColor.whiteColor,
                    value: publisherValue,
                    items: publisherMenu,
                    onChanged: updatePublisherFn,
                    isExpanded: true,
                  ),
                ),
                onUpdate: (value) => publisherValue = value!,
                // onDispose: () => print("Widget unmounted"),
              ),
            ),
          ),
        ),
        (!isRegisterChooseScreen)
            ? Expanded(
                flex: 4,
                child: Container(
                  // color: Colors.red,
                  //  width: 25.5.w,
                  margin: const EdgeInsets.only(
                    bottom: 7.0,
                  ),
                  padding: EdgeInsets.only(
                    left: 16.w,
                    right: 12.w,
                  ),
                  height: filterHeight - 3,
                  child: _searchField(context),
                ),
              )
            : Container(),
      ],
    );
  }
}
