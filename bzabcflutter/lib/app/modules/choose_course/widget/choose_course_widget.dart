// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:bzabcflutter/app/core/widget/book_image_with_green_circle_checkbox.dart';
// import 'package:bzabcflutter/app/modules/answer_list/controllers/answer_list_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:screen_layout/screen_layout.dart';

// class AnswerListChooseCourseWidget extends AppWidgetState {
//   final int crossAxisCount;
//   final double crossAxisSpacing;
//   final AnswerListController controller;

//   AnswerListChooseCourseWidget({
//     Key? key,
//     required this.crossAxisCount,
//     required this.crossAxisSpacing,
//     required this.controller,
//   }) : super(key: key);

//   @override
//   Widget buildMobilePortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     return GridView.builder(
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: crossAxisCount,
//         crossAxisSpacing: crossAxisSpacing,
//         mainAxisSpacing:ScreenHelpers.isMobile ? 28.0 : 35.0,
//         childAspectRatio:ScreenHelpers.isMobile ? 169 / 275 : 167 / 275,
//       ),
//       padding: EdgeInsets.symmetric(
//           vertical: ThemeHelper.smallSpace,
//           horizontal: ThemeHelper.smallerSpace),
//       physics: ClampingScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: controller.courses.length,
//       itemBuilder: (_, index) {
//         return Column(
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             Expanded(
//               child: Container(
//                 height: double.infinity,
//                 // child: BookImageWithGreenCircleCheckbox(
//                 //   imageName: controller.coursesImage[index % 5],
//                 //   radius: 10,
//                 //   course: controller.courses[index],
//                 //   // controller: controller,
//                 // ),
//               ),
//             ),
//             ThemeText.headingOne(
//               'English Workbook',
//               color: Colors.white,
//               fontSize:ScreenHelpers.isMobile ? 13 : 24,
//               fontWeight:ScreenHelpers.isMobile ? FontWeight.w400 : FontWeight.w600,
//             ),
//             ThemeText.headingOne(
//               'Level ${index + 1}',
//               color: Colors.white,
//               fontSize:ScreenHelpers.isMobile ? 12 : 22,
//               fontWeight: FontWeight.w400,
//             ),
//           ],
//         );
//         // );
//       },
//     );
//   }
// }
