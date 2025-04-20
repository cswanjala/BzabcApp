import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class ImageTextContainer extends AppWidgetState {
  const ImageTextContainer({
    super.key,
    required this.text,
    this.textColor = const Color(0xFF0087D0),
    this.isCircular = true,
    this.imageHeight,
    required this.image,
  });

  final String text;
  final Color textColor;
  final double? imageHeight;
  final bool isCircular;
  final String image;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    double imageDimension = imageHeight != null
        ? imageHeight!
        : isMobile
            ? 90
            : 170;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(!isCircular ? 0 : imageDimension),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            height: imageDimension,
          ),
        ),
        isMobile
            ? ThemeHelper.verticalSpaceTiniest
            : ThemeHelper.verticalSpaceTiny,
        ThemeText.headingFour(
          text,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}
