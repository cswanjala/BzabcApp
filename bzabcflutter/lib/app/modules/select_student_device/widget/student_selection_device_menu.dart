import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/modules/select_student_device/controllers/select_student_device_controller.dart';
import 'package:bzabcflutter/app/modules/select_student_device/widget/child_image_name_school_container.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class SelectStudentDeviceMenu extends StatefulWidget {
  const SelectStudentDeviceMenu({super.key});

  @override
  State<SelectStudentDeviceMenu> createState() =>
      _SelectStudentDeviceMenuState();
}

class _SelectStudentDeviceMenuState
    extends AppScreenState<SelectStudentDeviceMenu> {
  // static const int _count = 10;
  // final List<bool> _checks = List.generate(_count, (_) => false);
  // List<String> courses = [
  //   Images.course1,
  //   Images.course2,
  //   Images.course3,
  //   Images.course4,
  //   Images.course5
  // ];
  // List<String> selectedCourses = [];
  // void selectCourse(String course) {
  //   final isSelected = selectedCourses.contains(course);
  //   setState(() => isSelected
  //       ? selectedCourses.remove(course)
  //       : selectedCourses.add(course));
  // }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    double horizontalPadding =ScreenHelpers.isMobile ? 20 : 60;

    double crossAxisSpacing =ScreenHelpers.isMobile ? 20 : 60;
    double mainAxisSpacing =ScreenHelpers.isMobile ? 25 : 25;
    int crossAxisCount = 4;

    double leftSideBarWidth = isMobile
        ? 90 + ThemeHelper.regularSpace
        : 105 + ThemeHelper.mediumSpace;

    double mainAxisExtent = ((100.w -
                leftSideBarWidth -
                ThemeHelper.regularSpace -
                (horizontalPadding * 2) -
                (crossAxisSpacing * (crossAxisCount - 1))) /
            crossAxisCount) +
        (isMobile ? 74 : 136);

    return SingleChildScrollView(
      child: Column(
        children: [
          ThemeHelper.verticalSpaceMediumX,
          Container(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: ThemeText.headingThree(
              AppStrings.chooseStudentsForThisDevice.tr,
              color: Colors.white,
            ),
          ),
          isMobile
              ? ThemeHelper.verticalSpaceLargeX
              : ThemeHelper.verticalSpaceMedium,
          Container(
            margin: EdgeInsets.symmetric(
              horizontal:ScreenHelpers.isMobile ? 30 : 60,
            ),
            child: GetBuilder<SelectStudentDeviceController>(
              builder: (controller) {
                return GridView.builder(
                  shrinkWrap: true,
                  // physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: crossAxisSpacing,
                    mainAxisSpacing: mainAxisSpacing,
                    mainAxisExtent: mainAxisExtent,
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
                          StudentChildImageNameContainer(
                            studentId: student.id,
                            studentImage: student.avatar!,
                            studentName: student.name,
                            studentSchoolName: student.schoolName.toString(),
                            imageHeightWidth: 160,
                            onTap: () {
                              Get.toNamed(
<<<<<<< HEAD
                                Routes.learnersDetailsNav,
=======
                                Routes.LearnerDetailsNav,
>>>>>>> review
                                arguments: {
                                  "id": student.id,
                                  "name": student.name,
                                  "image": student.avatar
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );

                // Container(
                //   margin: EdgeInsets.only(left: 70, right: 70, bottom: 10, top: 20),
                //   child: GridView.builder(
                //     shrinkWrap: true,
                //     // physics: BouncingScrollPhysics(),
                //     scrollDirection: Axis.vertical,
                //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                //         crossAxisCount:ScreenHelpers.isMobile ? 4 : 4,
                //         mainAxisSpacing: 40,
                //         crossAxisSpacing: 55,
                //         childAspectRatio: 2.6 / 3.5),
                //     itemCount: courses.length,
                //     itemBuilder: (context, index) {
                //       final isSelected = selectedCourses.contains(courses[index]);
                //       return Column(
                //         children: [
                //           // BookImageWithGreenCircleCheckbox(
                //           //   imageName: Images.child,
                //           //   radius: 20,
                //           //   course: courses[index],
                //           //   isSelected: isSelected,
                //           //   onSelectedCourse: selectCourse,
                //           //   // value: _checks[index],
                //           //   // callback: (newvalue) {
                //           //   //   setState(() => _checks[index] = newvalue);
                //           //   // },
                //           // ),
                //           // Stack(
                //           //   alignment: Alignment.topRight,
                //           //   children: [
                //           //     Container(
                //           //       height: 190,
                //           //       width: double.infinity,
                //           //       margin:
                //           //           EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                //           //       decoration: BoxDecoration(
                //           //           borderRadius:
                //           //               BorderRadius.all(Radius.circular(20)),
                //           //           border: Border.all(
                //           //             color: AppColors.imageBorderColorPurple,
                //           //           ),
                //           //           image: DecorationImage(
                //           //               image: AssetImage(Images.child),
                //           //               fit: BoxFit.cover),
                //           //           boxShadow: [
                //           //             BoxShadow(
                //           //               color: AppColors.imageBoxshadowColor,
                //           //               blurRadius: 22.0,
                //           //               spreadRadius: 22.0,
                //           //             ),
                //           //           ]),
                //           //     ),
                //           //     Positioned(
                //           //       right: 0,
                //           //       child: Container(
                //           //         decoration: BoxDecoration(
                //           //             color: ThemeColor.yellowColor,
                //           //             borderRadius:
                //           //                 BorderRadius.all(Radius.circular(50)),
                //           //             boxShadow: [
                //           //               BoxShadow(
                //           //                 color: AppColors.imageBoxshadowColor,
                //           //                 blurRadius: 22.0,
                //           //                 spreadRadius: 22.0,
                //           //               ),
                //           //             ]),
                //           //         child: Checkbox(
                //           //           fillColor: MaterialStateProperty.all<Color>(
                //           //               ThemeColor.yellowColor),
                //           //           shape: CircleBorder(),
                //           //           checkColor: Colors.black,
                //           //           activeColor: AppColors.tableBlackColor,
                //           //           value: _checks[index],
                //           //           onChanged: (newValue) =>
                //           //               setState(() => _checks[index] = newValue!),
                //           //         ),
                //           //       ),
                //           //     )
                //           //   ],
                //           // ),
                //           ThemeHelper.verticalSpaceSmallest,
                //           ThemeText.headingOne(
                //             'Star Hilton',
                //             color: Colors.white,
                //             fontWeight: FontWeight.w500,
                //             fontSize: 30,
                //           ),
                //         ],
                //       );
                //     },
                //   ),
                // ),
              },
            ),
          ),
        ],
      ),
    );
  }
}
