import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class CourseSticker extends StatelessWidget {
  const CourseSticker(
      {super.key,
      this.showSticker = true,
      required this.text,
      required this.backColor,
      this.borderRadius = 3,
      this.textColor = Colors.white,
      this.containerwidth,
      this.bottomMargin = 30,
      this.padding = 4});

  final bool showSticker;
  final String text;
  final Color textColor;

  final Color backColor;
  final double borderRadius;
  final double? containerwidth;
  final double bottomMargin;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return showSticker == false
        ? const SizedBox()
        : Align(
            alignment: Alignment.bottomCenter,
            // right: ScreenHelpers.isMobile ? 6 : 6,
            // bottom: ScreenHelpers.isMobile
            //     ? 4.2.h
            //     : 4.2.h,
            child: Container(
              margin: EdgeInsets.only(
                bottom:
                    ScreenHelpers.isMobile ? bottomMargin : bottomMargin * 2,
              ),
              padding: EdgeInsets.symmetric(
                  vertical: ScreenHelpers.isMobile ? padding : padding * 1.5),
              width: double.infinity,
              decoration: BoxDecoration(
                color: backColor,
                borderRadius: BorderRadius.all(
                  Radius.circular(borderRadius),
                ),
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: ScreenHelpers.isMobile ? 13.sp : 14.sp,
                  fontWeight: FontWeight.normal,
                  fontFamily: ThemeStyle.arialFontFamily,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }
}
