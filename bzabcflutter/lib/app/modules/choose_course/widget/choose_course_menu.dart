// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/values/app_strings.dart';
// import 'package:bzabcflutter/app/core/widget/fliping_switch.dart';
// import 'package:bzabcflutter/app/core/widget/lessons_tab_header.dart';
// import 'package:bzabcflutter/app/modules/answer_list/controllers/answer_list_controller.dart';
// import 'package:bzabcflutter/app/modules/answer_list/widget/answer_list_choose_course_widget.dart';
// import 'package:bzabcflutter/app/modules/answer_list/widget/answer_list_side_image.dart';
// import 'package:bzabcflutter/app/routes/app_pages.dart';
// import 'package:get/get.dart';
// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';
// import 'package:screen_layout/screen_layout.dart';
// import 'package:flutter/material.dart';

// class AnswerListMenu extends AppWidgetState {
//   const AnswerListMenu({Key? key, required this.controller}) : super(key: key);

//   final AnswerListController controller;

//   @override
//   Widget buildMobilePortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     return Container(
//       height: double.infinity,
//       color: AppColors.appBarColor,
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           LessonsTabHeader(),
//           Expanded(
//             child: Container(
//               color: AppColors.pageBackground,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   isMobile
//                       ? ThemeHelper.verticalSpaceSmall
//                       : ThemeHelper.verticalSpaceMedium,
//                   Center(
//                     child: FlippingSwitch(
//                       color: AppColors.colorPrimary,
//                       backgroundColor: AppColors.darkBlue,
//                       leftLabel: AppStrings.courses.tr,
//                       rightLabel: AppStrings.exams.tr,
//                       width:ScreenHelpers.isMobile ? 50.w : 60.w,
//                       height:ScreenHelpers.isMobile ? 54 : 64,
//                       onChanged: (value) {
//                         Future.delayed(Duration(milliseconds: 1000))
//                             .then((value) {
//                           Get.toNamed(Routes.DashboardNav);
//                         });
//                       },
//                     ),
//                   ),
//                   isMobile
//                       ? ThemeHelper.verticalSpaceRegular
//                       : ThemeHelper.verticalSpaceLargeX,
//                   Expanded(
//                     child: Container(
//                         padding:
//                             EdgeInsets.only(bottom: 20, left: 40, right: 30),
//                         child: AnswerListChooseCourseWidget(
//                           crossAxisCount:ScreenHelpers.isMobile ? 4 : 3,
//                           crossAxisSpacing: 30,
//                           controller: controller,
//                         )),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget buildTabletPortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     return Container(
//       height: double.infinity,
//       color: AppColors.appBarColor,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           LessonsTabHeader(),
//           Expanded(
//             child: Container(
//               // padding:
//               //     EdgeInsets.only(top: 40, bottom: 20, left: 30, right: 30),
//               child: Row(
//                 children: [
//                   ThemeHelper.horizontalSpaceMedium,
//                   AnswerListSideImage(),
//                   ThemeHelper.horizontalSpaceMedium,
//                   Expanded(
//                     child: Column(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             padding: EdgeInsets.only(
//                                 bottom: 20, left: 40, right: 30),
//                             color: AppColors.pageBackground,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 ThemeHelper.verticalSpaceMedium,
//                                 FlippingSwitch(
//                                   color: AppColors.colorPrimary,
//                                   backgroundColor: AppColors.darkBlue,
//                                   leftLabel: AppStrings.courses.tr,
//                                   rightLabel: AppStrings.exams.tr,
//                                   width:ScreenHelpers.isMobile ? 50.w : 60.w,
//                                   height:ScreenHelpers.isMobile ? 54 : 64,
//                                   onChanged: (value) {
//                                     Future.delayed(Duration(milliseconds: 1000))
//                                         .then((value) {
//                                       Get.toNamed(Routes.DashboardNav);
//                                     });
//                                   },
//                                 ),
//                                 isMobile
//                                     ? ThemeHelper.verticalSpaceSmallest
//                                     : ThemeHelper.verticalSpaceLargeX,
//                                 ThemeText.headingOne(
//                                   AppStrings.chooseCourse.tr,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                                 ThemeHelper.verticalSpaceSmallest,
//                                 Expanded(
//                                     child: AnswerListChooseCourseWidget(
//                                   crossAxisCount:ScreenHelpers.isMobile ? 6 : 3,
//                                   crossAxisSpacing: 30,
//                                   controller: controller,
//                                 )),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
