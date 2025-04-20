// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/values/app_constants.dart';
// import 'package:bzabcflutter/app/core/values/app_strings.dart';
// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:bzabcflutter/app/core/widget/fliping_switch.dart';
// import 'package:bzabcflutter/app/core/widget/widgets/adult_learner_tab_widget.dart';
// import 'package:bzabcflutter/app/routes/app_pages.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:get/get.dart';
// import 'package:screen_layout/screen_layout.dart';
// import 'package:flutter/material.dart';

// class ZoneContainer extends AppWidgetState {
//   const ZoneContainer({Key? key}) : super(key: key);

//   @override
//   Widget buildMobilePortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     return Container(
//       height: double.infinity,
//       child: Center(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Container(
//             //   child: Image.asset(
//             //     Images.bzabcLogo,
//             //     height:ScreenHelpers.isMobile ? 56.0 : 70,
//             //     alignment: Alignment.center,
//             //     fit: BoxFit.cover,
//             //   ),
//             // ),
//             // ThemeHelper.verticalSpaceLargeX,
//             // ThemeText.headingFive(
//             //   AppStrings.WhereWouldYouLikeToGo.tr,
//             //   color: Colors.white,
//             //   fontSize:ScreenHelpers.isMobile ? 32 : 45,
//             //   fontWeight: FontWeight.w400,
//             // ),
//             // ThemeHelper.verticalSpaceLarge,
//             // AdultLearnerTabWidget(),

//             FlippingSwitch(
//               color: AppColors.colorPrimary,
//               backgroundColor: AppColors.darkBlue,
//               leftLabel: AppStrings.adultZone.tr,
//               rightLabel: AppStrings.learnerZone.tr,
//               width:ScreenHelpers.isMobile ? 50.w : 60.w,
//               height:ScreenHelpers.isMobile ? 54 : 64,
//               onChanged: (value) {
//                 if (value) {
//                   Future.delayed(Duration(milliseconds: 1000)).then((value) {
//                     Get.toNamed(Routes.ParentDashboard);
//                   });
//                 } else {
//                   // Future.delayed(Duration(milliseconds: 1000)).then((value) {
//                   //   Get.toNamed(Routes.WhoIsLearning);
//                   // });
//                 }
//               },
//             ),
//             Expanded(
//                 child: Container(
//               height: double.infinity,
//               width: double.infinity,
//               child: Obx(
//                 () => GridView.builder(
//                   shrinkWrap: true,
//                   physics: BouncingScrollPhysics(),
//                   scrollDirection: Axis.vertical,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount:ScreenHelpers.isMobile ? 4 : 5,
//                     crossAxisSpacing:ScreenHelpers.isMobile ? 5.0 : 0,
//                     mainAxisSpacing:ScreenHelpers.isMobile ? 5.0 : 0,
//                   ),
//                   itemCount: controller.allStudents.length,
//                   itemBuilder: (context, index) {
//                     StudentResponse student = controller.allStudents[index];

//                     return GestureDetector(
//                       behavior: HitTestBehavior.translucent,
//                       onTap: () {
//                         controller.studentLogin(username: student.username);
//                       },
//                       child: Column(
//                         children: [
//                           CircleAvatar(
//                             radius:ScreenHelpers.isMobile ? 54 : 85,
//                             backgroundColor: Color(0xff04105A),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(
//                                ScreenHelpers.isMobile ? 54 : 85,
//                               ),
//                               child: CachedNetworkImage(
//                                 imageUrl: student.avatar!,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           ThemeText.body(
//                             student.firstName + " " + student.lastName!,
//                             color: Colors.white,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ))
//           ],
//         ),
//       ),
//     );
//   }
// }
