import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';

class ButtonWidget extends AppWidgetState {
  final String buttonText;
  final Function() onTap;
  final EdgeInsets margin;
  final EdgeInsets? marginTab;
  final double? fontSize;
  final double? fontSizeTab;
  final Color? buttonBgColor;
  final Color? textColor;
  final double borderRadius;
  final double borderRadiusTab;

  const ButtonWidget(
      {required this.buttonText,
      required this.onTap,
      this.margin = const EdgeInsets.only(top: 31),
      this.marginTab,
      this.fontSize = 17,
      this.fontSizeTab,
      this.buttonBgColor = const Color(0xFF1CBA62),
      this.textColor = Colors.white,
      this.borderRadius = 3,
      this.borderRadiusTab = 0.5,
      super.key});

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onTap();
      },
      child: Column(
        children: [
          Container(
            height: 31,
            width: 175,
            margin: margin,
            decoration: BoxDecoration(
                color: buttonBgColor,
                borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
            child: Center(
              child: Text(
                buttonText,
                style: TextStyle(
                  color: textColor,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildTabletPortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onTap();
      },
      child: Container(
        height: 4.5.w,
        width: 26.w,
        margin: marginTab ?? EdgeInsets.only(
                top: 4.5.w,
              ),
        decoration: BoxDecoration(
            color: const Color(0xFF1CBA62),
            borderRadius: BorderRadius.all(Radius.circular(borderRadiusTab))),
        child: Center(
          child: Text(
            AppStrings.next.tr,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSizeTab ?? 2.3.w,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
