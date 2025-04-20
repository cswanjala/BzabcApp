// ignore_for_file: must_be_immutable

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:screen_layout/screen_layout.dart';

class TextFormFieldContainer extends AppWidgetState {
  TextFormFieldContainer({
    super.key,
    // this.scrollController,
    this.focusNode,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.obscureText,
    this.maxLines = 1,
    this.formaters,
    this.isDisabled = false,
    this.showHintText = false,
    // required this.onSubmitCallback,
    required this.callback,
    this.fontSize,
    this.timer,
    this.textAlign = TextAlign.start,
  });
  // final ScrollController? scrollController;
  final FocusNode? focusNode;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final int? maxLines;
  final List<TextInputFormatter>? formaters;
  final bool isDisabled;
  final bool showHintText;
  // final onSubmitCallback;
  Function(dynamic) callback;
  final double? fontSize;
  final Timer? timer;
  final TextAlign textAlign;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return TextField(
      onSubmitted: (value) {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      focusNode: focusNode,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: fontSize ?? (isMobile ? 16.8.sp : 17.sp),
          fontWeight: FontWeight.w600,
          color: const Color(0xFFAEAEAE),
        ),
        border: const OutlineInputBorder(borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.all(0.0),
      ),
      onTap: () {
        FocusScope.of(context).requestFocus(focusNode);
        timer;
      },
      style: TextStyle(
        fontSize: fontSize ?? (isMobile ? 16.8.sp : 17.sp),
        fontWeight: FontWeight.w600,
        color: const Color(0xFF979899),
      ),
      textDirection: TextDirection.ltr,
      maxLines: maxLines,
      textAlign: textAlign,
      onChanged: (val) {
        callback(val);
        //updateState();
      },
    );
  }

  // @override
  // Widget buildTabletPortraitLayout(
  //     BuildContext context, DeviceUtils deviceUtils) {
  //   return TextField(
  //     onSubmitted: (value) {
  //       FocusScope.of(context).requestFocus(FocusNode());
  //     },
  //     focusNode: focusNode,
  //     keyboardType: keyboardType,
  //     decoration: InputDecoration(
  //       hintText: hintText,
  //       hintStyle: TextStyle(
  //         fontSize: fontSize ?? 17.sp,
  //         fontWeight: FontWeight.w600,
  //         color: Color(0xFFAEAEAE),
  //       ),
  //       border: const OutlineInputBorder(borderSide: BorderSide.none),
  //       contentPadding: EdgeInsets.all(0.0),
  //     ),
  //     onTap: () {
  //       FocusScope.of(context).requestFocus(focusNode);
  //       timer;
  //     },
  //     style: TextStyle(
  //       fontSize: fontSize ?? 17.sp,
  //       fontWeight: FontWeight.w600,
  //       color: Color(0xFF979899),
  //     ),
  //     textDirection: TextDirection.ltr,
  //     maxLines: maxLines,
  //     textAlign: TextAlign.center,
  //     onChanged: (val) {
  //       callback(val);
  //       //updateState();
  //     },
  //   );
  // }
}
