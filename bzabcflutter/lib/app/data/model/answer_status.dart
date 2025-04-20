import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

enum AnswerStatus {
  none,
  success,
  failed,
}

Color colorsForStatus(AnswerStatus status) {
  switch (status) {
    case AnswerStatus.none:
      return Colors.white;
    case AnswerStatus.success:
      return Colors.orange;
    case AnswerStatus.failed:
      return Colors.blue;
    default:
      return Colors.white;
  }
}

String imageSizeFolder = getNearestImageSize(100.h);

String urlForSound(String sndName) =>
    "https://d3q0sn0d4pn16a.cloudfront.net/sounds/$sndName";
String urlForImage(String imgName) =>
    "https://d3q0sn0d4pn16a.cloudfront.net/images/$imageSizeFolder/$imgName";

List<int> imageSizeAvailibality = [
  480,
  540,
  600,
  640,
  720,
  750,
  768,
  800,
  1080,
  1200,
  1440,
  1536,
  1600,
  2048
];

getNearestImageSize(double height, {List<int>? imageSizes}) {
  return (imageSizes ?? imageSizeAvailibality)
      .where((imageSize) => imageSize >= height.toInt() || imageSize == 2048)
      .first;
}

// 2048
// 1024
// 512
// 256
// 128
// 64
