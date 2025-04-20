<<<<<<< HEAD
=======
// ignore_for_file: file_names
// import 'package:bzabcflutter/app/core/base/base_view.dart';
// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/widget/questions_widget/info_container.dart';
// import 'package:bzabcflutter/app/core/widget/questions_widget/keypad_layout.dart';
// import 'package:bzabcflutter/app/core/widget/questions_widget/solve_container.dart';
// import 'package:bzabcflutter/app/modules/testing/controllers/testing_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:screen_layout/screen_layout.dart';

// //Question110Body

// class TestingScreen extends BaseView<TestingController> {
//   @override
//   Widget body(BuildContext context) {
//     return Scaffold(
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           return Container(
//             padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
//             color: AppColors.pageBackground,
//             child: Column(
//               children: [
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Expanded(
//                         flex: 3,
//                         child: Obx(
//                           () => SolveContainer(
//                             title: 'Solve',
//                             firstValue: controller.firstValue.value,
//                             secondValue: controller.secondValue.value,
//                             operator: controller.operator.value,
//                             ans: controller.userAnswer.value,
//                             fontSize:
//                                 100.w * (ScreenHelpers.isMobile ? 0.06 : 0.08),
//                             isTrueAns: controller.isTrueAns.value,
//                             actualAns: controller.actualAns.value,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 20),
//                       Expanded(
//                           flex: 1,
//                           child: Column(
//                             children: [
//                               Expanded(
//                                 child: InfoContainer(
//                                   title: 'Divison',
//                                   subTitle: 'by numbers',
//                                   description: 'Practice division',
//                                 ),
//                               ),
//                               SizedBox(height: 10),
//                               Expanded(child: KeypadLayout()),
//                             ],
//                           )),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   @override
//   String? appBarText() {
//     //return AppStrings.testing.tr;
//   }

//   @override
//   bool safeArea() {
//     // TODO: implement safeArea
//     return false;
//   }

//   @override
//   bool resizeToAvoidBottomInset() {
//     return true;
//   }
// }
>>>>>>> review
