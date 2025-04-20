import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';

class ThemeText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign alignment;
  final int? maxLines;

  const ThemeText(
      {super.key,
      required this.text,
      required this.style,
      required this.alignment,
      this.maxLines});

  ThemeText.headingOne(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      double? fontSize,
      TextAlign align = TextAlign.start,
      double? height,
      this.maxLines})
      : style = ThemeStyle.heading1Style.copyWith(
          color: color,
          fontWeight: fontWeight,
          fontSize: fontSize,
          height: height,
        ),
        alignment = align;

  ThemeText.headingTwo(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.heading2Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;

  ThemeText.headingThree(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      double? fontSize,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.heading3Style
            .copyWith(color: color, fontWeight: fontWeight, fontSize: fontSize),
        alignment = align;

  ThemeText.headingFour(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.heading4Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;

  ThemeText.headingFive(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      double? fontSize,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.heading1Style_2
            .copyWith(color: color, fontWeight: fontWeight, fontSize: fontSize),
        alignment = align;

  ThemeText.headingFour2(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextDecoration? decoration,
      double? height,
      double? fontSize,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.heading4StyleArial.copyWith(
            color: color,
            fontWeight: fontWeight,
            fontSize: fontSize,
            decoration: decoration,
            decorationColor:color,
            height: height),
        alignment = align;

  ThemeText.headline(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.headlineStyle
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;

  ThemeText.subheading(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      String? fontFamily,
      double? fontSize,
      TextAlign align = TextAlign.start,
      this.maxLines,
      TextDecoration? textDecoration})
      : style = ThemeStyle.subheadingStyle.copyWith(
            color: color,
            fontWeight: fontWeight,
            fontFamily: fontFamily,
            fontSize: fontSize,
            decoration: textDecoration),
        alignment = align;

  ThemeText.body2Text(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.body2Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;

  ThemeText.caption(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      double? fontSize,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.captionStyle
            .copyWith(color: color, fontWeight: fontWeight, fontSize: fontSize),
        alignment = align;

  ThemeText.captionItalic(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.captionStyle.copyWith(
            color: color, fontWeight: fontWeight, fontStyle: FontStyle.italic),
        alignment = align;

  ThemeText.body(this.text,
      {super.key,
      Color color = ThemeColor.greyA4Color,
      FontWeight? fontWeight,
      double? fontSize,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.bodyStyle.copyWith(
          color: color,
          fontWeight: fontWeight,
          fontSize: fontSize,
        ),
        alignment = align;

  ThemeText.bodyUnderline(this.text,
      {super.key,
      Color color = ThemeColor.greyA4Color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start,
      this.maxLines})
      : style = ThemeStyle.bodyStyle.copyWith(
          color: color,
          fontWeight: fontWeight,
          decoration: TextDecoration.underline,
        ),
        alignment = align;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style,
      textAlign: alignment,
      maxLines: maxLines,
    );
  }
}
