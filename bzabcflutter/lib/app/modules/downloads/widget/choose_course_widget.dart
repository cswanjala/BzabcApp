// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/values/app_constants.dart';
// import 'package:bzabcflutter/app/core/values/app_strings.dart';
// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:bzabcflutter/app/core/widget/book_image_with_green_circle_checkbox.dart';
// import 'package:bzabcflutter/app/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';
// import 'package:screen_layout/screen_layout.dart';

// class ChooseCourseWidget extends AppWidgetState {
//   const ChooseCourseWidget({Key? key}) : super(key: key);

//   @override
//   Widget buildMobilePortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     return GridView.builder(
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount:ScreenHelpers.isMobile ? 6 : 6,
//         crossAxisSpacing: 16.0,
//         mainAxisSpacing: 16.0,
//         childAspectRatio: 215 / 300,
//       ),
//       padding: EdgeInsets.symmetric(
//           vertical: ThemeHelper.smallSpace,
//           horizontal: ThemeHelper.smallerSpace),
//       physics: ClampingScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: 14,
//       itemBuilder: (_, index) {
//         return Stack(
//           fit: StackFit.loose,
//           alignment: Alignment.center,
//           children: [
//             Container(
//               height: double.infinity,
//               child: Obx(
//                 () => BookImageWithGreenCircleCheckbox(
//                   imageName: controller.coursesImage[index % 5],
//                   radius: 10,
//                   course: controller.courses[index],
//                   courses: controller.selectedCourses.value
//                       .map((e) => e.toString())
//                       .toList(),
//                   onSelectedCourse: (course) {
//                     controller.selectCourse(course);
//                   },
//                 ),
//               ),
//             ),
//             // InkWell(
//             //   onTap: () {
//             //     Get.toNamed(Routes.AddLearnerInside);
//             //   },
//             //   child: Container(
//             //     width: double.infinity,
//             //     height: double.infinity,
//             //     decoration: BoxDecoration(
//             //         border: Border.all(
//             //             color: Colors.white, width:ScreenHelpers.isMobile ? 2.5 : 3),
//             //         borderRadius:
//             //             BorderRadius.all(Radius.circular(isMobile ? 2 : 10))),
//             //     child: ClipRRect(
//             //       borderRadius:
//             //           BorderRadius.all(Radius.circular(isMobile ? 2 : 10)),
//             //       child: Image.asset(
//             //         courses[index % 5],
//             //         fit: BoxFit.contain,
//             //       ),
//             //     ),
//             //   ),
//             // ),
//             index % 2 == 0
//                 ? Container(
//                     width: double.infinity,
//                     color: AppColors.colorPrimary.withOpacity(0.9),
//                     padding: EdgeInsets.symmetric(
//                       vertical: ThemeHelper.tiniestSpace,
//                       horizontal: ThemeHelper.smallSpace,
//                     ),
//                     child: ThemeText.caption(
//                       AppStrings.premium.tr,
//                       color: Colors.white,
//                       align: TextAlign.center,
//                     ))
//                 : Container(),
//           ],
//         );
//         // );
//       },
//     );
//   }
// }
