// import 'package:bzabcflutter/app/core/utils/datetime_utils.dart';
// import 'package:bzabcflutter/app/core/values/app_colors.dart';
// import 'package:bzabcflutter/app/core/values/app_constants.dart';
// import 'package:bzabcflutter/app/core/values/app_strings.dart';
// import 'package:bzabcflutter/app/core/values/theme_color.dart';
// import 'package:bzabcflutter/app/core/values/theme_helper.dart';
// import 'package:bzabcflutter/app/core/values/theme_text.dart';
// import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';
// import 'package:screen_layout/screen_layout.dart';
// import 'package:step_progress_indicator/step_progress_indicator.dart';
// import 'package:data_table_2/data_table_2.dart';

// class LearnerDetailsNavMenu extends StatefulWidget {
//   const LearnerDetailsNavMenu({Key? key}) : super(key: key);

//   @override
//   State<LearnerDetailsNavMenu> createState() => _LearnerDetailsNavMenuState();
// }

// class _LearnerDetailsNavMenuState
//     extends AppScreenState<LearnerDetailsNavMenu> {
//   int index = 0;
//   @override
//   Widget buildMobilePortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     double firstRowsWidth = 210;
//     return Container(
//       color: AppColors.pageBackground,
//       height: double.infinity,
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(
//         vertical:ScreenHelpers.isMobile ? 8 : 20,
//         horizontal:ScreenHelpers.isMobile ? 15 : 20,
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: firstRowsWidth,
//             child: Column(
//               children: [
//                 Expanded(
//                   child: Container(
//                     width: double.infinity,
//                     height: double.infinity,
//                     child: Stack(
//                       alignment: Alignment.bottomLeft,
//                       children: [
//                         Container(
//                           width: double.infinity,
//                           decoration: BoxDecoration(
//                               borderRadius:
//                                   BorderRadius.all(Radius.circular(20)),
//                               image: DecorationImage(
//                                   image: AssetImage(Images.child),
//                                   fit: BoxFit.cover),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.imageBoxshadowColor,
//                                   blurRadius: 22.0,
//                                   spreadRadius: 22.0,
//                                 ),
//                               ]),
//                         ),
//                         Positioned(
//                           child: Container(
//                             width: double.infinity,
//                             // height: 80,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.only(
//                                 bottomLeft: Radius.circular(20),
//                                 bottomRight: Radius.circular(20),
//                               ),
//                               color: ThemeColor.purpleColor,
//                             ),
//                             padding: EdgeInsets.only(
//                                 top:ScreenHelpers.isMobile ? 4 : 10,
//                                 bottom:ScreenHelpers.isMobile ? 4 : 10),
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 ThemeText.headingOne(
//                                   'Star Hilton',
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w700,
//                                   fontSize:ScreenHelpers.isMobile ? 14 : 28,
//                                 ),
//                                 SizedBox(
//                                   height:ScreenHelpers.isMobile ? 0 : 5,
//                                 ),
//                                 ThemeText.caption(
//                                   AppStrings.homeStudy,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w700,
//                                   fontSize:ScreenHelpers.isMobile ? 10 : 16,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 isMobile
//                     ? ThemeHelper.sizedBoxRegular
//                     : ThemeHelper.sizedBoxMediumX,
//                 Expanded(
//                   child: Container(
//                     width: double.infinity,
//                     height: double.infinity,
//                     padding: EdgeInsets.only(
//                         top:ScreenHelpers.isMobile ? 10 : 30,
//                         bottom: 0,
//                         left:ScreenHelpers.isMobile ? 6 : 40,
//                         right:ScreenHelpers.isMobile ? 6 : 40),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(20)),
//                       color: Colors.white,
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.all(Radius.circular(20)),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 10),
//                             child: ThemeText.headingFour2(
//                               AppStrings.detailedData,
//                               color: AppColors.tableBlackColor,
//                               fontSize:ScreenHelpers.isMobile ? 14 : 22,
//                             ),
//                           ),
//                           isMobile
//                               ? SizedBox()
//                               : ThemeHelper.verticalSpaceMediumX,
//                           Row(
//                             children: [
//                               Expanded(
//                                 flex:ScreenHelpers.isMobile ? 2 : 1,
//                                 child: ThemeText.headingFour2(
//                                   AppStrings.course,
//                                   color: AppColors.tableBlackColor,
//                                   fontSize:ScreenHelpers.isMobile ? 12 : 17,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                               isMobile
//                                   ? ThemeHelper.horizontalSpaceSmallest
//                                   : ThemeHelper.horizontalSpaceMedium,
//                               Expanded(
//                                 child: ThemeText.headingFour2(
//                                   AppStrings.progress,
//                                   color: AppColors.tableBlackColor,
//                                   fontSize:ScreenHelpers.isMobile ? 12 : 17,
//                                   fontWeight: FontWeight.w700,
//                                   align: TextAlign.start,
//                                 ),
//                               ),
//                               isMobile
//                                   ? ThemeHelper.horizontalSpaceSmallest
//                                   : ThemeHelper.horizontalSpaceMedium,
//                               Expanded(
//                                 child: ThemeText.headingFour2(
//                                   AppStrings.courses,
//                                   color: AppColors.tableBlackColor,
//                                   fontSize:ScreenHelpers.isMobile ? 12 : 17,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           isMobile
//                               ? ThemeHelper.verticalSpaceTiny
//                               : ThemeHelper.verticalSpaceMediumX,
//                           Expanded(
//                             child: Container(
//                               child: ListView(
//                                 children: [
//                                   buildDetails1Rows(
//                                       'BZabc Level 1:', 'Sounds', 8, 92),
//                                   buildDetails1Rows(
//                                       'BZabc Level 1:', 'Workbook', 32, 80),
//                                   buildDetails1Rows('Spelling and Phiics:',
//                                       'Short Vowels', 70, 50),
//                                   buildDetails1Rows('Spelling and Phiics:',
//                                       'Short Vowels', 0, 100),
//                                   buildDetails1Rows('Spelling and Phiics:',
//                                       'Short Vowels', 80, 55),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//          ScreenHelpers.isMobile ? ThemeHelper.sizedBoxMediumX : ThemeHelper.sizedBoxLargeX,
//           Expanded(child: buildDetailedDataBox2()),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget buildTabletPortraitLayout(
//       BuildContext context, DeviceUtils deviceUtils) {
//     double topRowsHeight = 385;
//     return Container(
//       color: AppColors.pageBackground,
//       height: double.infinity,
//       width: double.infinity,
//       padding: EdgeInsets.all(isMobile ? 20 : 20),
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               height: topRowsHeight,
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 33.w,
//                     child: Stack(
//                       alignment: Alignment.bottomLeft,
//                       children: [
//                         Container(
//                           width: double.infinity,
//                           decoration: BoxDecoration(
//                               borderRadius:
//                                   BorderRadius.all(Radius.circular(20)),
//                               image: DecorationImage(
//                                   image: AssetImage(Images.child),
//                                   fit: BoxFit.cover),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.imageBoxshadowColor,
//                                   blurRadius: 22.0,
//                                   spreadRadius: 22.0,
//                                 ),
//                               ]),
//                         ),
//                         Positioned(
//                           child: Container(
//                               width: 33.w,
//                               height: 80,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.only(
//                                   bottomLeft: Radius.circular(20),
//                                   bottomRight: Radius.circular(20),
//                                 ),
//                                 color: ThemeColor.purpleColor,
//                               ),
//                               padding: EdgeInsets.only(top: 10),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   ThemeText.headingOne(
//                                     'Star Hilton',
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w500,
//                                     fontSize: 28,
//                                   ),
//                                   SizedBox(
//                                     height: 5,
//                                   ),
//                                   ThemeText.caption(
//                                     AppStrings.homeStudy,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w400,
//                                     fontSize: 16,
//                                   ),
//                                 ],
//                               )),
//                         )
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: 2.5.w),
//                   Expanded(
//                     child: Container(
//                       width: double.infinity,
//                       height: topRowsHeight,
//                       padding: EdgeInsets.only(
//                           top:ScreenHelpers.isMobile ? 20 : 30,
//                           bottom: 0,
//                           left: 40,
//                           right: 40),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.all(Radius.circular(20)),
//                         color: Colors.white,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ThemeText.headingFour2(
//                             AppStrings.detailedData,
//                             color: AppColors.tableBlackColor,
//                             fontSize:ScreenHelpers.isMobile ? 20 : 22,
//                           ),
//                           ThemeHelper.verticalSpaceMediumX,
//                           Row(
//                             children: [
//                               Expanded(
//                                 flex:ScreenHelpers.isMobile ? 2 : 1,
//                                 child: ThemeText.headingFour2(
//                                   AppStrings.course,
//                                   color: AppColors.tableBlackColor,
//                                   fontSize:ScreenHelpers.isMobile ? 10 : 17,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                               ThemeHelper.horizontalSpaceSmall,
//                               Expanded(
//                                 child: ThemeText.headingFour2(
//                                   AppStrings.progress,
//                                   color: AppColors.tableBlackColor,
//                                   fontSize:ScreenHelpers.isMobile ? 10 : 17,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                               ThemeHelper.horizontalSpaceMedium,
//                               Expanded(
//                                 child: ThemeText.headingFour2(
//                                   AppStrings.course,
//                                   color: AppColors.tableBlackColor,
//                                   fontSize:ScreenHelpers.isMobile ? 10 : 17,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           ThemeHelper.verticalSpaceMediumX,
//                           buildDetails1Rows('BZabc Level 1:', 'Sounds', 8, 92),
//                           buildDetails1Rows(
//                               'BZabc Level 1:', 'Workbook', 32, 80),
//                           buildDetails1Rows(
//                               'Spelling and Phiics:', 'Short Vowels', 70, 50),
//                           buildDetails1Rows(
//                               'Spelling and Phiics:', 'Short Vowels', 0, 100),
//                           buildDetails1Rows(
//                               'Spelling and Phiics:', 'Short Vowels', 80, 55),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 30),
//             buildDetailedDataBox2(),
//             SizedBox(
//               height: 25,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildDetailedDataBox2() {
//     return Container(
//       height:ScreenHelpers.isMobile ? double.infinity : 360,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.all(Radius.circular(20)),
//         color: Colors.white,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(
//                 vertical:ScreenHelpers.isMobile ? 12 : 20, horizontal:ScreenHelpers.isMobile ? 16 : 25),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 ThemeText.headingFour2(
//                   AppStrings.detailedData,
//                   color: AppColors.tableBlackColor,
//                   fontSize:ScreenHelpers.isMobile ? 20 : 22,
//                 ),
//                 InkWell(
//                   splashColor: Colors.transparent,
//                   highlightColor: Colors.transparent,
//                   onTap: () {},
//                   child: Container(
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 19, vertical: 6),
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             ThemeColor.purpleLightGradient,
//                             ThemeColor.purpleDarkGradient
//                           ],
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                         ),
//                         borderRadius: BorderRadius.circular(10.0),
//                         border: Border.all(
//                             color: ThemeColor.purpleGradientBorder, width: 1.0),
//                       ),
//                       child: Row(
//                         children: [
//                           ThemeText.headingFour2(
//                             AppStrings.detailedData,
//                             fontSize: 17,
//                             color: Colors.white,
//                             fontWeight: FontWeight.w700,
//                           ),
//                           Icon(
//                             Icons.keyboard_arrow_down,
//                             color: Colors.white,
//                             size: 30,
//                           )
//                         ],
//                       )),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 onSelectAll: (b) {},
//                 sortAscending: true,
//                 showCheckboxColumn: false,
//                 dataRowHeight: 70,
//                 columns: <DataColumn>[
//                   dataColumnWidget("#"),
//                   dataColumnWidget(AppStrings.date.tr),
//                   dataColumnWidget(AppStrings.cLass.tr),
//                   dataColumnWidget(AppStrings.course.tr),
//                   dataColumnWidget(AppStrings.unityLesson.tr),
//                   dataColumnWidget(AppStrings.score.tr),
//                   dataColumnWidget(AppStrings.parcent.tr),
//                   dataColumnWidget(("Pass/Fail").tr),
//                 ],
//                 rows: kantaRecords!.map((item) {
//                   index++;
//                   return DataRow(
//                     onSelectChanged: (b) {},
//                     cells: [
//                       dataCellWidget("${index + 1}"),
//                       dataCellWidget(item.vehicleNumber!),
//                       dataCellWidget(item.vehicleTypeName.toString()),
//                       dataCellWidget(item.supplierName.toString()),
//                       dataCellWidget(item.materialName.toString()),
//                       dataCellWidget(item.remarks.toString()),
//                       dataCellWidget(item.charges.toString()),
//                       dataCellWidget(
//                         item.weightTypeSecond == null
//                             ? 'null'
//                             : item.weightTypeSecond == "Gross Weight"
//                                 ? (item.secondWeight! - item.firstWeight!)
//                                     .toString()
//                                 : (item.firstWeight! - item.secondWeight!)
//                                     .toString(),
//                       ),
//                     ],
//                   );
//                 }).toList(),
//               ),
//             ),
//           ),
//           // Expanded(
//           //   child: DataTable2(
//           //     border: TableBorder(bottom: BorderSide.none),
//           //     dividerThickness: 0,
//           //     showBottomBorder: false,
//           //     columnSpacing: 5,
//           //     lmRatio: 2,
//           //     smRatio: 0.43,
//           //     headingTextStyle: TextStyle(
//           //       fontSize: 17,
//           //       fontFamily: 'Arial',
//           //       fontWeight: FontWeight.w700,
//           //       color: AppColors.tableBlackColor,
//           //       height: 1.2,
//           //     ),
//           //     dataTextStyle: TextStyle(
//           //       fontSize:ScreenHelpers.isMobile ? 12 : 13,
//           //       fontFamily: 'Arial',
//           //       fontWeight: FontWeight.w500,
//           //       color: AppColors.tableBlackColor,
//           //       height: 1.2,
//           //     ),
//           //     columns: [
//           //       DataColumn2(
//           //         label: Container(
//           //           alignment: Alignment.center,
//           //           width: double.infinity,
//           //           child: Text(
//           //             '#',
//           //             textAlign: TextAlign.center,
//           //           ),
//           //         ),
//           //         size: ColumnSize.S,
//           //       ),
//           //       DataColumn2(
//           //           label: Container(
//           //             // padding: EdgeInsets.only(right: 50),
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               AppStrings.data,
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.L),
//           //       DataColumn2(
//           //           label: Container(
//           //             // padding: EdgeInsets.only(right: 40),
//           //             // alignment: Alignment.center,
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               AppStrings.cLass,
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.L),
//           //       DataColumn2(
//           //           label: Container(
//           //             // padding: EdgeInsets.only(right: 40),
//           //             // alignment: Alignment.center,
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               AppStrings.course,
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.L),
//           //       DataColumn2(
//           //           label: Container(
//           //             // padding: EdgeInsets.only(right: 10),
//           //             // alignment: Alignment.center,
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               AppStrings.unityLession.tr,
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.L),
//           //       DataColumn2(
//           //           label: Container(
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               AppStrings.score,
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.M,
//           //           numeric: true),
//           //       DataColumn2(
//           //           label: Container(
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               AppStrings.parcent,
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.M,
//           //           numeric: true),
//           //       DataColumn2(
//           //           label: Container(
//           //             alignment: Alignment.centerLeft,
//           //             width: double.infinity,
//           //             child: Text(
//           //               'Pass/Fail',
//           //               textAlign: TextAlign.center,
//           //             ),
//           //           ),
//           //           size: ColumnSize.M),
//           //     ],
//           //     rows: List<DataRow>.generate(
//           //       5,
//           //       (index) => buildDetailsBox2Row(
//           //           index + 1,
//           //           '2021/16/12 05:31',
//           //           'Spelling and Phonics: Vowels -July 28,2021',
//           //           'Spelling and Phonics: Short Vowels',
//           //           'Spelling with hot.pot.not and cot/Short Vowels O:',
//           //           (index % 2 == 0) ? '0/32' : '32/32',
//           //           (index % 2 == 0) ? '0' : '60',
//           //           (index % 2 == 0) ? true : false),
//           //     ),
//           //   ),
//           // )
//         ],
//       ),
//     );
//   }

//   DataColumn dataColumnWidget(String headingText) {
//     return DataColumn(
//       label: Text(
//         headingText,
//         style: TextStyle(
//             color: const Color(0xFF1F4B6E),
//             fontWeight: FontWeight.w700,
//             fontSize: 20.0),
//       ),
//     );
//   }

//   DataCell dataCellWidget(String text) {
//     return DataCell(
//       Text(
//         text,
//         style: TextStyle(
//           color: Colors.black,
//           fontWeight: FontWeight.w500,
//           fontSize: 16.0,
//         ),
//       ),
//       showEditIcon: false,
//       placeholder: false,
//     );
//   }

//   DataRow buildDetailsBox2Row(
//       int index,
//       String dataVal,
//       String classVal,
//       String courseVal,
//       String unitLession,
//       String scoreVal,
//       String percentVal,
//       bool isPass) {
//     return DataRow(
//       cells: [
//         DataCell(Container(
//             alignment: Alignment.center,
//             width: double.infinity,
//             child: Text('$index'))),
//         DataCell(Text(dataVal)),
//         DataCell(Text(classVal)),
//         DataCell(Text(courseVal)),
//         DataCell(Text(unitLession)),
//         DataCell(Container(
//             alignment: Alignment.center,
//             width: double.infinity,
//             child: Text(scoreVal))),
//         DataCell(Container(
//             alignment: Alignment.center,
//             width: double.infinity,
//             child: Text(percentVal))),
//         DataCell(Container(
//           alignment: Alignment.center,
//           width: double.infinity,
//           padding: EdgeInsets.only(left: 8, right: 8),
//           child: BorderedButton(
//             child: Text(
//               isPass ? 'Pass' : 'Fail',
//               style: TextStyle(
//                   fontSize: 12,
//                   color: AppColors.tableBlackColor,
//                   fontWeight: FontWeight.w700),
//             ),
//             onTap: () {},
//             borderRadius: 50,
//             borderWidth: 0,
//             borderColor: isPass
//                 ? AppColors.colorPrimary.withOpacity(1)
//                 : AppColors.errorColor.withOpacity(1),
//             backgroundColor: isPass
//                 ? AppColors.colorPrimary.withOpacity(0.6)
//                 : AppColors.errorColor.withOpacity(0.6),
//             height: 28,
//           ),
//         )),
//       ],
//     );
//   }

//   Widget buildDetails1Rows(
//       String heading, String subHeading, int processValue, int courseValue) {
//     return Padding(
//       padding: EdgeInsets.only(bottom:ScreenHelpers.isMobile ? 2 : 12),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Expanded(
//             flex:ScreenHelpers.isMobile ? 2 : 1,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 ThemeText.headingFour2(
//                   heading,
//                   color: AppColors.tableBlackColor,
//                   fontSize:ScreenHelpers.isMobile ? 10 : 15,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 ThemeHelper.verticalSpaceTiniest,
//                 ThemeText.headingFour2(
//                   subHeading,
//                   color: AppColors.greySmallColor,
//                   fontSize:ScreenHelpers.isMobile ? 8 : 13,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ],
//             ),
//           ),
//           isMobile
//               ? ThemeHelper.horizontalSpaceSmallest
//               : ThemeHelper.horizontalSpaceMedium,
//           Expanded(
//             child: StepProgressIndicator(
//               totalSteps: 100,
//               currentStep: processValue,
//               size:ScreenHelpers.isMobile ? 5 : 8,
//               padding: 0,
//               selectedColor: AppColors.yellowProgressBarColor,
//               unselectedColor: AppColors.greyProgressBarColor,
//               roundedEdges: Radius.circular(7),
//             ),
//           ),
//           isMobile
//               ? ThemeHelper.horizontalSpaceSmallest
//               : ThemeHelper.horizontalSpaceMedium,
//           Expanded(
//             child: StepProgressIndicator(
//               totalSteps: 100,
//               currentStep: courseValue,
//               size:ScreenHelpers.isMobile ? 5 : 8,
//               padding: 0,
//               selectedColor: AppColors.greenProgressBarColor,
//               unselectedColor: AppColors.redProgressBarColor,
//               roundedEdges: Radius.circular(7),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
