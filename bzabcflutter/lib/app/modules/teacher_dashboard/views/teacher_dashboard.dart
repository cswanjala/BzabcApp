import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';

import 'package:bzabcflutter/app/modules/teacher_dashboard/controllers/teacher_dashboard_controller.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class TeacherDashboard extends BaseView<TeacherDashboardController> {
  TeacherDashboard({super.key});

  @override
  dynamic bottomNavigationBar(context) {
    return ScreenHelpers.isMobile ? null : controller.bottomNavBar();
  }

  @override
  dynamic appBarText() {
    return AppStrings.dashboard.tr;
  }

  @override
  bool safeArea() {
<<<<<<< HEAD
=======
    // : implement safeArea
>>>>>>> review
    return true;
  }

  @override
  Widget body(BuildContext context) {
    return ClipRect(
      child: Obx(
        () => Column(
          children: <Widget>[
            Expanded(
              child: Container(
                color: AppColors.pageBackground,
                child: Row(
                  children: <Widget>[
                    if (isMobile == true)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          controller.navBarAssets.length,
                          (index) => GestureDetector(
                            child: controller.riveWidgets()[index],
                            onTap: () {
                              controller.onNavWidgetTapped(index);
                            },
                          ),
                        ),
                      ),
                    Expanded(
                      child: ClipRect(
                        child: Container(
                            decoration: const BoxDecoration(
                              color: Color(0xb8ffffff),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(22),
                                topRight: Radius.circular(22),
                              ),
                            ),
                            child: controller.iconScreenMap2.values
                                .toList()[controller.selectedIndex.value]

                            // TabBarView(
                            //   controller: controller.parentTabController,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   children: controller.iconScreenMap2.values.toList(),
                            // ),
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  List<Widget>? appBarActions(BuildContext context) {
<<<<<<< HEAD
=======
    // : implement appBarActions
>>>>>>> review
    return [
      IconButton(
          onPressed: () => controller.logout(context), icon: const Icon(Icons.logout))
    ];
  }
}
//
// class ParentsNavWidgets extends StatefulWidget {
//   const ParentsNavWidgets({this.isMobile, this.controller, Key? key})
//       : super(key: key);
//   final bool? isMobile;
//   final ParentDashboardController? controller;
//   @override
//   State<ParentsNavWidgets> createState() => _ParentsNavWidgetsState();
// }
//
// class _ParentsNavWidgetsState extends State<ParentsNavWidgets> {
//   List<String> assetNames = [
//     "enrollments",
//     "messages",
//     "subscriptions",
//     "transactions",
//     "downloads",
//     "magiclogin",
//   ];
//
//   List<RiveAnimationController> navTouchControllers = [];
//   List<RiveAnimationController> navLoadControllers = [];
//
//   loadRiveControllers() {
//     for (int index = 0; index < assetNames.length; index++) {
//       navLoadControllers
//           .add(OneShotAnimation('Anim_load_${assetNames[index]}'));
//       navTouchControllers
//           .add(OneShotAnimation('Anim_touch_${assetNames[index]}'));
//     }
//   }
//
//   @override
//   void initState() {
//     // : implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: widget.isMobile == true ? 8.w : double.infinity,
//       height: widget.isMobile == true ? double.infinity : 14.h,
//       // padding: widget.isMobile  == true ? EdgeInsets.only(right: 5) : EdgeInsets.zero,
//       color: AppColors.appBarColor,
//       child: Wrap(
//         alignment: WrapAlignment.spaceAround,
//         crossAxisAlignment: widget.isMobile == true
//             ? WrapCrossAlignment.center
//             : WrapCrossAlignment.center,
//         direction: widget.isMobile == true ? Axis.vertical : Axis.horizontal,
//         children: List.generate(
//           assetNames.length,
//           (index) {
//             return InkWell(
//               onTap: () async {
//                 navTouchControllers[index].isActive = true;
//                 await Future.delayed(Duration(seconds: 1));
//
//                 // widget.controller!.forwardActionToPage(index + 1,
//                 //     widget.controller!.iconScreenMap.values.toList()[index]);
//               },
//               child: Container(
//                 alignment: Alignment.center,
//                 //  padding: EdgeInsets.only(top: 5),
//                 height: 12.h,
//                 width: 17.h,
//                 child: Column(
//                   children: [
//                     Expanded(
//                       child: RiveAnimation.asset(
//                         'assets/rive/icons/${assetNames[index]}.riv',
//                       ),
//                     ),
//                     if (!ScreenHelpers.isMobile)
//                       Text(
//                         '${assetNames[index][0].toUpperCase()}${assetNames[index].substring(1)}',
//                         style: titleText_2_white,
//                         maxLines: 1,
//                       )
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
