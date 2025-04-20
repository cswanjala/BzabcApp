<<<<<<< HEAD
=======
// ignore_for_file: file_names
// import 'dart:math';

// import 'package:bzabcflutter/app/core/base/base_view.dart';
// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/values/app_strings.dart';
// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:bzabcflutter/app/modules/testing/controllers/testing_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';

// class TestingScreen extends BaseView<TestingController> {
//   List<int> fit = [14, 3, 4, 4, 10];

//   var border = Border(
//     right:
//         BorderSide(width: 0.6, color: AppColors.lightGreyColor.withOpacity(.5)),
//     bottom:
//         BorderSide(width: 0.6, color: AppColors.lightGreyColor.withOpacity(.5)),
//   );
//   Widget cell(int rowX, int colY) {
//     return Flexible(
//       flex: fit[colY],
//       child: colY == 0
//           ? Container(
//               width: double.infinity,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: border,
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//                     decoration: BoxDecoration(
//                       color: AppColors.colorAccent,
//                       borderRadius: BorderRadius.circular(50),
//                     ),
//                     child: ThemeText.caption(
//                       "Unit 1.Lesson 1",
//                       color: AppColors.colorDark,
//                     ),
//                   ),
//                   ThemeHelper.verticalSpaceSmall,
//                   ThemeText.caption(
//                     "The Albhabet song",
//                     color: AppColors.colorDark,
//                   ),
//                   ThemeHelper.verticalSpaceTiny,
//                   FractionallySizedBox(
//                     widthFactor: .9,
//                     child: ThemeText.caption(
//                       "This is an introduction to the alphabet. We learn about correct order and letter groupings and have a whole lot of fun. ",
//                       align: TextAlign.center,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   )
//                 ],
//               ))
//           : Container(
//               width: double.infinity,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: Container(
//                         width: double.infinity,
//                         decoration: BoxDecoration(border: border),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             ThemeText.caption(
//                               "1",
//                               align: TextAlign.center,
//                               color: AppColors.textColorGreyDark,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ],
//                         )),
//                   ),
//                   Expanded(
//                     child: Container(
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(border: border),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             ThemeText.caption(
//                               "2020/03/27",
//                               align: TextAlign.center,
//                               color: AppColors.textColorGreyDark,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ],
//                         )),
//                   ),
//                   Expanded(
//                     child: Container(
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           border: border,
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             ThemeText.subheading("1"),
//                           ],
//                         )),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }

//   @override
//   Widget body(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       child: Column(
//         children: [
//           Container(
//             height: 52,
//             width: double.infinity,
//             color: AppColors.lightGreyColor.withOpacity(.5),
//             child: Row(
//               children: _getTitleWidget(),
//             ),
//           ),
//           Expanded(
//             child: Container(
//               height: double.infinity,
//               width: double.infinity,
//               child: InteractiveViewer(
//                 // Interactive viewer can be removed
//                 child: SingleChildScrollView(
//                   scrollDirection: Axis.vertical,
//                   child: Column(
//                     children: List.generate(
//                         4,
//                         (indexX) => IntrinsicHeight(
//                               child: Row(
//                                   crossAxisAlignment:
//                                       CrossAxisAlignment.stretch,
//                                   mainAxisSize: MainAxisSize.max,
//                                   children: [
//                                     Flexible(
//                                       flex: 2,
//                                       child: Container(
//                                         width: double.infinity,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           color: AppColors.colorPrimarySwatch,
//                                           border: border,
//                                         ),
//                                         child: RotatedBox(
//                                             quarterTurns: -1,
//                                             child: Container(
//                                               height: 80.0,
//                                               width: double.infinity,
//                                               alignment: Alignment.center,
//                                               child: ThemeText.headingThree(
//                                                 "Unit ${indexX + 1}",
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.w700,
//                                               ),
//                                             )),
//                                       ),
//                                     ),
//                                     Flexible(
//                                       flex: 35,
//                                       child: Container(
//                                         width: double.infinity,
//                                         child: Column(
//                                           children: List.generate(
//                                               5,
//                                               (indexX) => IntrinsicHeight(
//                                                     child: Row(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .stretch,
//                                                         mainAxisSize:
//                                                             MainAxisSize.max,
//                                                         children: List.generate(
//                                                             5,
//                                                             (indexY) => cell(
//                                                                 indexX,
//                                                                 indexY))),
//                                                   )),
//                                         ),
//                                       ),
//                                     )
//                                   ]),
//                             )),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );

//     // return Container(
//     //   color: Colors.pink,
//     //   child: HorizontalDataTable(
//     //     leftHandSideColumnWidth: 100,
//     //     rightHandSideColumnWidth: 600,
//     //     isFixedHeader: true,
//     //     headerWidgets: _getTitleWidget(),
//     //     leftSideItemBuilder: _generateFirstColumnRow,
//     //     rightSideItemBuilder: _generateRightHandSideColumnRow,
//     //     itemCount: controller.user.userInfo.length,
//     //     rowSeparatorWidget: const Divider(
//     //       color: Colors.black54,
//     //       height: 1.0,
//     //       thickness: 0.0,
//     //     ),
//     //     leftHandSideColBackgroundColor: Color(0xFFFFFFFF),
//     //     rightHandSideColBackgroundColor: Color(0xFFFFFFFF),
//     //     verticalScrollbarStyle: const ScrollbarStyle(
//     //       thumbColor: Colors.yellow,
//     //       isAlwaysShown: true,
//     //       thickness: 4.0,
//     //       radius: Radius.circular(5.0),
//     //     ),
//     //     horizontalScrollbarStyle: const ScrollbarStyle(
//     //       thumbColor: Colors.red,
//     //       isAlwaysShown: true,
//     //       thickness: 4.0,
//     //       radius: Radius.circular(5.0),
//     //     ),
//     //     enablePullToRefresh: true,
//     //     refreshIndicator: const WaterDropHeader(),
//     //     refreshIndicatorHeight: 60,
//     //     onRefresh: () async {
//     //       //Do sth
//     //       await Future.delayed(const Duration(milliseconds: 500));
//     //       controller.hdtRefreshController.refreshCompleted();
//     //     },
//     //     enablePullToLoadNewData: false,
//     //     loadIndicator: const ClassicFooter(),
//     //     onLoad: () async {
//     //       //Do sth
//     //       await Future.delayed(const Duration(milliseconds: 500));
//     //       controller.hdtRefreshController.loadComplete();
//     //     },
//     //     htdRefreshController: controller.hdtRefreshController,
//     //   ),
//     //   height: MediaQuery.of(context).size.height,
//     // );
//   }

//   List<Widget> _getTitleWidget() {
//     return [
//       _getTitleItemWidget('Unit', 2),
//       _getTitleItemWidget('Lesson Information', 14, fit: FlexFit.loose),
//       _getTitleItemWidget('Lesson Attempt', 3),
//       _getTitleItemWidget('Attempt Date', 4),
//       _getTitleItemWidget('Score / Percent', 4),
//       _getTitleItemWidget('Comments', 10, fit: FlexFit.loose),
//     ];
//   }

//   Widget _getTitleItemWidget(String label, int flex,
//       {FlexFit fit = FlexFit.tight}) {
//     return Flexible(
//       fit: fit,
//       flex: flex,
//       child: Container(
//         child: Text(label,
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//         width: double.infinity,
//         height: 52,
//         alignment: Alignment.center,
//       ),
//     );
//   }

//   @override
//   String? appBarText() {
//     return AppStrings.testing.tr;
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

// class User {
//   List<UserInfo> userInfo = [];

//   void initData(int size) {
//     for (int i = 0; i < size; i++) {
//       userInfo.add(UserInfo(
//           "User_$i", i % 3 == 0, '+001 9999 9999', '2019-01-01', 'N/A'));
//     }
//   }

//   ///
//   /// Single sort, sort Name's id
//   void sortName(bool isAscending) {
//     userInfo.sort((a, b) {
//       int aId = int.tryParse(a.name.replaceFirst('User_', '')) ?? 0;
//       int bId = int.tryParse(b.name.replaceFirst('User_', '')) ?? 0;
//       return (aId - bId) * (isAscending ? 1 : -1);
//     });
//   }

//   ///
//   /// sort with Status and Name as the 2nd Sort
//   void sortStatus(bool isAscending) {
//     userInfo.sort((a, b) {
//       if (a.status == b.status) {
//         int aId = int.tryParse(a.name.replaceFirst('User_', '')) ?? 0;
//         int bId = int.tryParse(b.name.replaceFirst('User_', '')) ?? 0;
//         return (aId - bId);
//       } else if (a.status) {
//         return isAscending ? 1 : -1;
//       } else {
//         return isAscending ? -1 : 1;
//       }
//     });
//   }
// }

// class UserInfo {
//   String name;
//   bool status;
//   String phone;
//   String registerDate;
//   String terminationDate;

//   UserInfo(this.name, this.status, this.phone, this.registerDate,
//       this.terminationDate);
// }
>>>>>>> review
