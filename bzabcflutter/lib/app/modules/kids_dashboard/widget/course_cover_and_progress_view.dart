import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/course_progress_view.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class CourseCoverAndProgressView extends StatelessWidget {
<<<<<<< HEAD
  const CourseCoverAndProgressView({Key? key, required this.classroom})
      : super(key: key);
=======
  const CourseCoverAndProgressView({super.key, required this.classroom});
>>>>>>> review

  final Classrooms classroom;

  @override
  Widget build(BuildContext context) {
    const double coverAspect = 210 / 300;
    final double coverHeight = ScreenHelpers.isMobile ? 30.h : 20.h;
    final coverWidth = coverHeight * coverAspect;
    return Container(
        padding: EdgeInsets.symmetric(vertical: 0.8.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _coverView(Size(coverWidth, coverHeight)),
            CourseProgressView(
                maxWidth: coverWidth, courseStatus: classroom.courseStatus)
          ],
        ));
  }

  Widget _coverView(Size maxSize) {
    return Container(
      width: maxSize.width,
      height: maxSize.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(
          Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
        ),
        child: CachedNetworkImage(
          width: double.maxFinite,
          imageUrl: classroom.courseImage,
          placeholder: (context, url) => Shimmer(
            duration: const Duration(seconds: 3), //Default value
            interval:
                const Duration(seconds: 1), //Default value: Duration(seconds: 0)
            color: Colors.grey[200]!, //Default value
            colorOpacity: 0, //Default value
            enabled: true, //Default value
            direction: const ShimmerDirection.fromLTRB(), //Default Value
            child: Container(
              color: const Color(0xFF90CDAF),
            ),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
    );
  }
}

class FCourseCoverAndProgressView extends StatelessWidget {
  const FCourseCoverAndProgressView(
<<<<<<< HEAD
      {Key? key,
=======
      {super.key,
>>>>>>> review
      required this.maxSize,
      required this.barHeight,
      this.spaceBetween,
      required this.showCoverBorder,
      required this.classroom});

  final Size maxSize;
  final double barHeight;
  final double? spaceBetween;
  final bool showCoverBorder;
  final Classrooms classroom;

  @override
  Widget build(BuildContext context) {
    final _spaceBetween = spaceBetween ?? maxSize.height * 0.035;
    const double coverAspect = 210 / 300;
    final avHeightForCover = maxSize.height - barHeight - _spaceBetween;
    final avAspect = maxSize.width / avHeightForCover;

    double coverWidth;
    double coverHeight;
    if (coverAspect < avAspect) {
      coverHeight = avHeightForCover;
      coverWidth = coverHeight * coverAspect;
    } else {
      coverWidth = maxSize.width;
      coverHeight = coverWidth / coverAspect;
    }

    return SizedBox(
      width: maxSize.width,
      height: maxSize.height,
      child: Column(
        children: [
          _coverView(Size(coverWidth, coverHeight)),
          SizedBox(
            height: _spaceBetween,
          ),
          FCourseProgressView(
              maxSize: Size(coverWidth, barHeight),
              courseStatus: classroom.courseStatus)
        ],
      ),
    );
  }

  Widget _coverView(Size maxSize) {
    return Container(
      width: maxSize.width,
      height: maxSize.height,
      decoration: BoxDecoration(
        border: Border.all(
            color: Colors.white,
            width: showCoverBorder ? (ScreenHelpers.isMobile ? 2.5 : 3) : 0),
        borderRadius: BorderRadius.all(
          Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(
          Radius.circular(ScreenHelpers.isMobile ? 7 : 10),
        ),
        child: CachedNetworkImage(
          width: maxSize.width,
          height: maxSize.height,
          imageUrl: classroom.courseImage,
          placeholder: (context, url) => Shimmer(
            duration: const Duration(seconds: 3),
            interval: const Duration(seconds: 1),
            color: Colors.grey[200]!,
            colorOpacity: 0,
            enabled: true,
            direction: const ShimmerDirection.fromLTRB(),
            child: Container(
              color: const Color(0xFF90CDAF),
            ),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
    );
  }
}
