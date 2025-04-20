import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class BookImageWithGreenCircleCheckbox<E> extends StatelessWidget {
  const BookImageWithGreenCircleCheckbox({
    super.key,
    required this.imageName,
    this.gradientColors = const [ThemeColor.greenColor, ThemeColor.yellowGradientColor],
    this.checkboxSize,
    this.radius,
    required this.course,
    required this.courses,
    required this.onSelectedCourse,
    this.padding,
    this.isDashboardScreen = false,
  });

  final String imageName;
  final List<Color> gradientColors;
  final double? checkboxSize;
  final double? radius;
  final E course;
  final List<E> courses;
  final ValueChanged<E> onSelectedCourse;
  final double? padding;
  final bool isDashboardScreen;

  @override
  Widget build(BuildContext context) {
    bool isMobile = ScreenHelpers.isMobile;

    double defaultPadding = isMobile ? 4 : 7;
    double defaultHorizontalPadding = isMobile ? 3 : 4;

    return Stack(
      fit: StackFit.loose,
      alignment: Alignment.topRight,
      children: [
        InkWell(
          onTap: () {
            onSelectedCourse(course);
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: padding ?? defaultPadding, horizontal: padding ?? defaultHorizontalPadding),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: isDashboardScreen ? 0 : (isMobile ? 2.5 : 3)),
              borderRadius: BorderRadius.circular(radius ?? (isMobile ? 7 : 10)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(radius ?? (isMobile ? 7 : 10)),
              child: CachedNetworkImage(imageUrl: imageName),
            ),
          ),
        ),
        if (courses.contains(course))
          Positioned(
            right: 0,
            child: Container(
              height: checkboxSize ?? (isMobile ? 24 : 30),
              width: checkboxSize ?? (isMobile ? 24 : 30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: gradientColors,
                ),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.imageBoxshadowColor,
                    blurRadius: isMobile ? 6 : 22,
                    spreadRadius: isMobile ? 3 : 22,
                  ),
                ],
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 18),
            ),
          ),
      ],
    );
  }
}
