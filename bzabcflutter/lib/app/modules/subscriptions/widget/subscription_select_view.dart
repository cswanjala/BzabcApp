// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/values/theme_color.dart';
// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:bzabcflutter/app/core/widget/circle_neumorphic_button.dart';
// import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
// import 'package:bzabcflutter/app/core/widget/neumorphic_button.dart';
// import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
// import 'package:bzabcflutter/app/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:screen_layout/screen_layout.dart';

// class SubscriptionSelectView extends AppWidgetState {
//   const SubscriptionSelectView({Key? key}) : super(key: key);

//   @override
//   Widget buildMobilePortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               border: Border(
//                   bottom: BorderSide(
//                 color: AppColors.gradientEndColor.withOpacity(0.5),
//               )),
//             ),
//             padding: EdgeInsets.only(bottom:ScreenHelpers.isMobile ? 10 : 20),
//             margin: EdgeInsets.only(bottom:ScreenHelpers.isMobile ? 15 : 20),
//             child: Row(
//               children: [
//                 Icon(
//                   Icons.ondemand_video_sharp,
//                   color: Colors.black,
//                   size: 27,
//                 ),
//                 SizedBox(width: 15),
//                 CustomTextStyles(
//                   text: 'Buy Subscriptions',
//                   textColor: AppColors.tableBlackColor,
//                   fontSize:ScreenHelpers.isMobile ? 22.sp : 22.sp,
//                 ),
//               ],
//             ),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 5.0),
//                 child: ThemeText.headingThree(
//                   'Select Number',
//                   color: Colors.black,
//                   fontSize:ScreenHelpers.isMobile ? 19.sp : 22.sp,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 5.0),
//                 child: ThemeText.headingThree(
//                   ' of learners',
//                   color: Colors.black,
//                   fontSize:ScreenHelpers.isMobile ? 19.sp : 22.sp,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               Expanded(child: SizedBox()),
//               buildCircleLearnerColumn(number: '1', isSelected: ),
//               SizedBox(width:ScreenHelpers.isMobile ? 1.6.w : 5.w),
//               buildCircleLearnerColumn(number: '2'),
//               SizedBox(width:ScreenHelpers.isMobile ? 1.6.w : 5.w),
//               buildCircleLearnerColumn(number: '3'),
//               SizedBox(width:ScreenHelpers.isMobile ? 1.6.w : 5.w),
//               buildCircleLearnerColumn(number: '4'),
//               SizedBox(width:ScreenHelpers.isMobile ? 1.6.w : 5.w),
//               buildCircleLearnerColumn(number: '5'),
//               Expanded(child: SizedBox()),
//             ],
//           ),
//           isMobile
//               ? ThemeHelper.verticalSpaceRegular
//               : ThemeHelper.verticalSpaceMedium,
//           Row(
//             children: [
//               buildSubscriptionBox(title: 'One Month', price: '5.99'),
//               SizedBox(width: 20),
//               buildSubscriptionBox(title: 'One Year', price: '58.99'),
//             ],
//           ),
//           isMobile
//               ? ThemeHelper.verticalSpaceMedium
//               : ThemeHelper.verticalSpaceMediumX,
//           BorderedButton(
//             width:ScreenHelpers.isMobile ? 55.w : 55.w,
//             height:ScreenHelpers.isMobile ? 50 : 65,
//             child: ThemeText.subheading(
//               'BUY',
//               color: Colors.white,
//               fontWeight: FontWeight.w600,
//             ),
//             backgroundColor: AppColors.colorPrimary,
//             borderWidth: 0,
//             onTap: () {
//               Get.toNamed(Routes.AddLearnerInside);
//             },
//           ),
//           ThemeHelper.verticalSpaceExtraLarge,
//         ],
//       ),
//     );
//   }

//   Widget buildCircleLearnerColumn(
//       {required String number, bool isSelected = false}) {
//     return Column(
//       children: [
//         Container(
//           decoration: BoxDecoration(
//             border: Border.all(
//               color: ThemeColor.yellowF2Color,
//             ),
//             shape: BoxShape.circle,
//             gradient: LinearGradient(
//               colors: [
//                 Colors.white.withOpacity(0.5),
//                 Color(0xffE3E3E3),
//               ],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               stops: [0.0, 6.4],
//               tileMode: TileMode.clamp,
//             ),
//           ),
//           height: 30,
//           width: 30,
//           child: isSelected
//               ? Padding(
//                   padding: const EdgeInsets.all(2.0),
//                   child: CircleNeumorphicButton(
//                     backgroundColor: AppColors.colorPrimary,
//                     padding: EdgeInsets.all(0),
//                     icon: Icon(
//                       Icons.ac_unit,
//                       size: 0,
//                     ),
//                   ),
//                 )
//               : NeumorphicButton(),
//         ),
//         SizedBox(height:ScreenHelpers.isMobile ? 3 : 8),
//         ThemeText.headingThree(
//           number,
//           color: Colors.black,
//           fontSize:ScreenHelpers.isMobile ? 16.sp : 15.sp,
//           fontWeight: FontWeight.w400,
//         ),
//       ],
//     );
//   }

//   Widget buildSubscriptionBox({
//     required String title,
//     required String price,
//   }) {
//     return Expanded(
//       child: Container(
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.white, width: 5),
//           borderRadius: BorderRadius.all(Radius.circular(17.0)),
//           color: AppColors.colorLightBlue,
//         ),
//         padding: EdgeInsets.only(
//             top:ScreenHelpers.isMobile ? 7.h : 20,
//             bottom:ScreenHelpers.isMobile ? 9.h : 40,
//             left:ScreenHelpers.isMobile ? 0 : 25,
//             right:ScreenHelpers.isMobile ? 0 : 20),
//         child: Column(
//           children: [
//             CustomTextStyles(
//               text: title,
//               textColor: Colors.white,
//               fontSize:ScreenHelpers.isMobile ? 21.sp : 22.sp,
//             ),
//             SizedBox(height:ScreenHelpers.isMobile ? 10 : 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ThemeText.headingThree(
//                   'CAD',
//                   color: Colors.white,
//                   fontSize:ScreenHelpers.isMobile ? 16.sp : 17.sp,
//                   fontWeight: FontWeight.w400,
//                 ),
//                 SizedBox(width: 5),
//                 ThemeText.headingThree(
//                   '$price',
//                   color: Colors.white,
//                   fontSize:ScreenHelpers.isMobile ? 25.sp : 30.sp,
//                   fontWeight: FontWeight.w700,
//                 ),
//                 SizedBox(width: 5),
//                 ThemeText.headingThree(
//                   '\$ / month',
//                   color: Colors.white,
//                   fontSize:ScreenHelpers.isMobile ? 16.sp : 17.sp,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ],
//             ),
//             SizedBox(height:ScreenHelpers.isMobile ? 3.4.h : 18),
//             buildSubscriptionText(),
//             SizedBox(height:ScreenHelpers.isMobile ? 2.h : 10),
//             buildSubscriptionText(),
//             SizedBox(height:ScreenHelpers.isMobile ? 2.h : 10),
//             buildSubscriptionText(),
//             SizedBox(height:ScreenHelpers.isMobile ? 2.h : 10),
//             buildSubscriptionText(),
//           ],
//         ),
//       ),
//     );
//   }

//   Row buildSubscriptionText() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Icon(
//           Icons.check_circle,
//           color: ThemeColor.greenColor,
//           size: 18,
//         ),
//         SizedBox(width: 5),
//         ThemeText.headingThree(
//           'A unique account for each learner',
//           color: Colors.white,
//           fontSize:ScreenHelpers.isMobile ? 15.sp : 13.sp,
//           fontWeight: FontWeight.w400,
//         ),
//       ],
//     );
//   }
// }
