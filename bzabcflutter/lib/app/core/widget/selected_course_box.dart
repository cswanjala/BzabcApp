// import 'package:flutter/material.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';
// import 'package:screen_layout/screen_layout.dart';

// class SelectedCourseBox extends AppWidgetState {
//   const SelectedCourseBox({Key? key}) : super(key: key);


//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       alignment: Alignment.bottomCenter,
//       children: [
//         Container(
//           width: 7.6.w,
//           height: 19.0.h,
//           margin: EdgeInsets.symmetric(
//             horizontal:ScreenHelpers.isMobile ? 10 : 15,
//           ),
//           decoration: const BoxDecoration(
//             color: Color(0xFF7D7D7D),
//           ),
//           child: Icon(
//             Icons.add,
//             color: Colors.white,
//             size: 4.3.w,
//           ),
//         ),
//         index % 2 == 0
//             ? SizedBox()
//             : Positioned(
//                 child: Container(
//                   width: 8.1.w,
//                   child: Center(
//                     child: Text(
//                       'get_premium'.tr.toUpperCase(),
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 11.5.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                   ),
//                   height: 2.5.h,
//                   decoration: const BoxDecoration(
//                       color: Colors.red,
//                       borderRadius: BorderRadius.all(Radius.circular(1.5))),
//                 ),
//                 bottom: 5.9.h,
//               )
//       ],
//     );
//   }
// }
