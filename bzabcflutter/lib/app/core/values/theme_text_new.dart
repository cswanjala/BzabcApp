import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';

class ThemeTextNew extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign alignment;

  const ThemeTextNew(
      {super.key,
      required this.text,
      required this.style,
      required this.alignment});

  ThemeTextNew.headingOne(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.heading1Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;
  ThemeTextNew.headingTwo(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.heading2Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;
  ThemeTextNew.headingThree(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.heading3Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;
  ThemeTextNew.headingFour(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.heading4Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;
  ThemeTextNew.headline(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.headlineStyle
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;
  ThemeTextNew.subheading(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.subheadingStyle.copyWith(
          color: color,
          fontWeight: fontWeight,
        ),
        alignment = align;
  ThemeTextNew.body2Text(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.body2Style
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;
  ThemeTextNew.caption(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.captionStyle
            .copyWith(color: color, fontWeight: fontWeight),
        alignment = align;

  ThemeTextNew.captionItalic(this.text,
      {super.key,
      Color? color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.captionStyle.copyWith(
            color: color, fontWeight: fontWeight, fontStyle: FontStyle.italic),
        alignment = align;

  ThemeTextNew.body(this.text,
      {super.key,
      Color color = ThemeColor.greyA4Color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
      : style = ThemeStyle.bodyStyle.copyWith(
          color: color,
          fontWeight: fontWeight,
        ),
        alignment = align;

  ThemeTextNew.bodyUnderline(this.text,
      {super.key,
      Color color = ThemeColor.greyA4Color,
      FontWeight? fontWeight,
      TextAlign align = TextAlign.start})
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
    );
  }
}
