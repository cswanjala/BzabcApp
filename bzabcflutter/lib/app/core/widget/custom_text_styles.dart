import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';

class CustomTextStyles extends StatelessWidget {
  const CustomTextStyles({
    super.key,
    required this.text,
    this.fontSize = 13,
    this.fontFamily = ThemeStyle.arialFontFamily,
    this.textColor = AppColors.white,
    this.maxLines = 1,
    this.textAlign = TextAlign.start,
    this.fontStyle = FontStyle.normal,
  });

  final String text;
  final double fontSize;
  final String fontFamily;
  final FontStyle fontStyle;
  final Color textColor;
  final int maxLines;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    var parts = text.split(' ');
    var suffix = parts[parts.length - 1].trim(); // prefix: "date"
    var preffix = parts.sublist(0, parts.length - 1).join(' ').trim();
    return RichText(
      maxLines: maxLines,
      overflow: TextOverflow.fade,
      textAlign: textAlign,
      text: TextSpan(
        text: preffix,
        style: TextStyle(
          color: textColor,
          fontFamily: fontFamily,
          fontSize: fontSize,
          fontStyle: fontStyle,
          fontWeight: FontWeight.normal,
        ),
        children: [
          TextSpan(
            text: preffix != "" ? " " + suffix : suffix,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
