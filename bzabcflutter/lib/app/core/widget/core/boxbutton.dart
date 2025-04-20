import 'package:flutter/material.dart';

class BzRoundBox extends StatelessWidget {
  static const double borderWidth = 6.0;
  static const double borderRadius = 12.0;

  final Color fillColor;
  final Color? borderColor;
  final Widget? child;

  const BzRoundBox({super.key,
    required this.fillColor,
    this.borderColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        color: fillColor,
        border: Border.all(
          color: borderColor?? Colors.transparent,
          width: borderWidth,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: child?? const Text("null"),
    );
  }
}