import 'package:flutter/material.dart';

enum EnumAnswerStatus { none, success, failed }

Color colorsForStatus(EnumAnswerStatus status) {
  switch (status) {
    case EnumAnswerStatus.none:
      return Colors.white;
    case EnumAnswerStatus.success:
      return Colors.orange;
    case EnumAnswerStatus.failed:
      return Colors.blue;
    default:
      return Colors.white;
  }
}

String urlForSound(String sndName) =>
    "https://d3q0sn0d4pn16a.cloudfront.net/sounds/$sndName";
String urlForImage(String imgName) =>
    "https://d3q0sn0d4pn16a.cloudfront.net/images/2048/$imgName";
