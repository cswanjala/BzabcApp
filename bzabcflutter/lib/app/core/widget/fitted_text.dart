import 'package:flutter/material.dart';

class FittedText extends StatelessWidget {
  const FittedText(
      {super.key, required this.text, required this.textStyle, this.padding});
  final String text;
  final TextStyle textStyle;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      child: FittedBox(
        fit: BoxFit.fitWidth,
        child: Text(text, style: textStyle),
      ),
    );
  }
}
