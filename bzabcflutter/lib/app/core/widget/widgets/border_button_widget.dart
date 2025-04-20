import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class BorderButtonWidget extends AppWidgetState {
  const BorderButtonWidget({
    super.key,
    required this.onTap,
    this.padding,
    this.margin,
    required this.text,
  });

  final Function()? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final String text;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 65.0,
        padding: padding,
        margin: margin,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(2.3.w),
          border: Border.all(color: const Color(0xFF1CBA62), width: 0.8.w),
        ),
        child: Center(
          child: Text(
            text.tr,
            style: TextStyle(
              color: const Color(0xFF1CBA62),
              fontSize: 2.2.w,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
