// ignore_for_file: prefer_const_constructors_in_immutables

import 'dart:async';

import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/widgets/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class RegisterParentPasswordField extends AppWidgetState {
  final ScrollController scrollController;
  late final String password;
  final FocusNode passwordNode;
  RegisterParentPasswordField(
      this.scrollController, this.password, this.passwordNode,
      {super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal:ScreenHelpers.isMobile ? 12.w : 20.5.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height:ScreenHelpers.isMobile ? 15 : 2.5.w,
          ),
          InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              FocusScope.of(context).requestFocus(passwordNode);
              Timer(const Duration(milliseconds: 800), () {
                scrollController.animateTo(
                    scrollController.position.maxScrollExtent -
                        (isMobile
                            ? (4.2.w + 5.9.w + 2.5.w)
                            : (4.5.w + 6.5.w + 5.9.w)),
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeIn);
              });
            },
            child: Container(
                height:ScreenHelpers.isMobile ? 11.0.h : 5.9.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(isMobile ? 15.0 : 1.5.w),
                  border: Border.all(
                      color: const Color(0xFF1CBA62), width:ScreenHelpers.isMobile ? 5 : 0.53.w),
                  color: Colors.white,
                ),
                padding:
                    EdgeInsets.symmetric(horizontal:ScreenHelpers.isMobile ? 15.0 : 1.w),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: TextFormFieldContainer(
                        // scrollController: scrollController,
                        focusNode: passwordNode,
                        hintText: AppStrings.chooseAPassword.tr,
                        keyboardType: TextInputType.text,
                        callback: (val) {
                          password = val;
                        },
                        obscureText: true,
                        timer: Timer(const Duration(milliseconds: 800), () {
                          scrollController.animateTo(
                              scrollController.position.maxScrollExtent -
                                  (isMobile
                                      ? (4.2.w + 5.9.w)
                                      : (4.5.w + 6.5.w)),
                              duration: const Duration(milliseconds: 150),
                              curve: Curves.easeIn);
                        }),
                        textAlign: TextAlign.center,
                      ),
                      // child: TextField(
                      //   onSubmitted: (value) {
                      //     FocusScope.of(context).requestFocus(FocusNode());
                      //   },
                      //   focusNode: passwordNode,
                      //   keyboardType: TextInputType.text,
                      //   decoration: InputDecoration(
                      //     hintText: 'choose_a_password'.tr,
                      //     hintStyle: TextStyle(
                      //       fontSize:isMobile? 16.8.sp:17.sp,
                      //       fontWeight: FontWeight.w600,
                      //       color: Color(0xFFAEAEAE),
                      //     ),
                      //     border: const OutlineInputBorder(
                      //         borderSide: BorderSide.none),
                      //     contentPadding: EdgeInsets.all(0.0),
                      //   ),
                      //   style: TextStyle(
                      //     fontSize:isMobile? 16.8.sp:17.sp,
                      //     fontWeight: FontWeight.w600,
                      //     color: Color(0xFF979899),
                      //   ),
                      //   onTap: () {
                      //     FocusScope.of(context).requestFocus(passwordNode);
                      //     Timer(Duration(milliseconds: 800), () {
                      //       scrollController.animateTo(
                      //           scrollController.position.maxScrollExtent -
                      //               (4.2.w + 5.9.w),
                      //           duration: Duration(milliseconds: 150),
                      //           curve: Curves.easeIn);
                      //     });
                      //   },
                      //   textDirection: TextDirection.ltr,
                      //   maxLines: 1,
                      //   textAlign: TextAlign.center,
                      //   obscureText: true,
                      //   onChanged: (value) {
                      //     password = value;
                      //     //updateState();
                      //   },
                      // ),
                    ),
                  ],
                )),
          ),
        ],
      ),
    );
  }

  // @override
  // Widget buildTabletPortraitLayout(
  //     BuildContext context, DeviceUtils deviceUtils) {
  //   return Container(
  //     margin: EdgeInsets.symmetric(
  //       horizontal: 20.5.w,
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: <Widget>[
  //         SizedBox(
  //           height: 2.5.w,
  //         ),
  //         InkWell(
  //           splashColor: Colors.transparent,
  //           highlightColor: Colors.transparent,
  //           onTap: () {
  //             FocusScope.of(context).requestFocus(passwordNode);
  //             Timer(Duration(milliseconds: 800), () {
  //               scrollController.animateTo(
  //                   scrollController.position.maxScrollExtent -
  //                       (4.5.w + 6.5.w + 5.9.w),
  //                   duration: Duration(milliseconds: 150),
  //                   curve: Curves.easeIn);
  //             });
  //           },
  //           child: Container(
  //               height: 5.9.w,
  //               decoration: BoxDecoration(
  //                 borderRadius: BorderRadius.circular(1.5.w),
  //                 border: Border.all(color: Color(0xFF1CBA62), width: 0.53.w),
  //                 color: Colors.white,
  //               ),
  //               padding: EdgeInsets.symmetric(horizontal: 1.w),
  //               child: Row(
  //                 children: <Widget>[
  //                   Expanded(
  //                     child: TextFormFieldContainer(
  //                       // scrollController: scrollController,
  //                       focusNode: passwordNode,
  //                       hintText: 'choose_a_password'.tr,
  //                       keyboardType: TextInputType.text,
  //                       callback: (val) {
  //                         password = val;
  //                       },
  //                       obscureText: true,
  //                       timer: Timer(Duration(milliseconds: 800), () {
  //                         scrollController.animateTo(
  //                             scrollController.position.maxScrollExtent -
  //                                 (4.5.w + 6.5.w),
  //                             duration: Duration(milliseconds: 150),
  //                             curve: Curves.easeIn);
  //                       }),
  //                       textAlign: TextAlign.center,
  //                     ),
  //                     // child: TextField(
  //                     //   onSubmitted: (value) {
  //                     //     FocusScope.of(context).requestFocus(FocusNode());
  //                     //   },
  //                     //   focusNode: passwordNode,
  //                     //   keyboardType: TextInputType.text,
  //                     //   decoration: InputDecoration(
  //                     //     hintText: 'choose_a_password'.tr,
  //                     //     hintStyle: TextStyle(
  //                     //       fontSize: 17.sp,
  //                     //       fontWeight: FontWeight.w600,
  //                     //       color: Color(0xFFAEAEAE),
  //                     //     ),
  //                     //     border: const OutlineInputBorder(
  //                     //         borderSide: BorderSide.none),
  //                     //     contentPadding: EdgeInsets.all(0.0),
  //                     //   ),
  //                     //   style: TextStyle(
  //                     //     fontSize: 17.sp,
  //                     //     fontWeight: FontWeight.w600,
  //                     //     color: Color(0xFF979899),
  //                     //   ),
  //                     //   textDirection: TextDirection.ltr,
  //                     //   maxLines: 1,
  //                     //   textAlign: TextAlign.center,
  //                     //   obscureText: true,
  //                     //   onChanged: (value) {
  //                     //     password = value;
  //                     //     //updateState();
  //                     //   },
  //                     //   onTap: () {
  //                     //     FocusScope.of(context).requestFocus(passwordNode);
  //                     //     Timer(Duration(milliseconds: 800), () {
  //                     //       scrollController.animateTo(
  //                     //           scrollController.position.maxScrollExtent -
  //                     //               (4.5.w + 6.5.w),
  //                     //           duration: Duration(milliseconds: 150),
  //                     //           curve: Curves.easeIn);
  //                     //     });
  //                     //   },
  //                     // ),
  //                   ),
  //                 ],
  //               )),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
