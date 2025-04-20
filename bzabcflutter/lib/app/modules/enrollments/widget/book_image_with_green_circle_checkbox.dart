import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class BookImageWithGreenCircleCheckbox<E> extends AppWidgetState {
  const BookImageWithGreenCircleCheckbox(
      {required this.imageName,
      this.gradientColors = const [
        ThemeColor.redColor,
        ThemeColor.redGradientColor
      ],
      this.checkboxHeightWidth,
      this.radius,
      required this.course,
      // required this.courses,
      required this.onSelectedCourse,
      this.onUnAssignStudent,
      this.padding,
      this.isChooseCorse = true,
      this.boxFit = BoxFit.cover,
      this.containerWidth,
      super.key});
  final String imageName;
  final List<Color> gradientColors;
  final double? checkboxHeightWidth;
  final double? radius;
  final E course;
  final BoxFit boxFit;
  final double? containerWidth;
  // final List<E> courses;
  final ValueChanged<E> onSelectedCourse;
  final ValueChanged<E>? onUnAssignStudent;
  final double? padding;
  final dynamic isChooseCorse;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.topRight,
      children: [
        InkWell(
          onTap: () {
            onSelectedCourse(course);
          },
          child: Container(
            decoration: BoxDecoration(
              // border:
              //     Border.all(color: Colors.white, width:ScreenHelpers.isMobile ? 2.5 : 3),
              borderRadius: BorderRadius.all(
                Radius.circular(radius != null
                    ? radius!
                    : isMobile
                        ? 7
                        : 10),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.all(
                Radius.circular(radius != null
                    ? radius!
                    : isMobile
                        ? 7
                        : 10),
              ),
              child: CachedNetworkImage(
                imageUrl: imageName,
                fit: boxFit,
                placeholder: (context, url) => Shimmer(
                  duration: const Duration(seconds: 3), //Default value
                  interval: const Duration(
                      seconds: 5), //Default value: Duration(seconds: 0)
                  color: Colors.white, //Default value
                  colorOpacity: 0, //Default value
                  enabled: true, //Default value
                  direction: const ShimmerDirection.fromLTRB(), //Default Value
                  child: Container(
                    color: Colors.deepPurple,
                  ),
                ),
                cacheManager: CacheManager(Config(
                  "key${basename(imageName)}",
                  stalePeriod: const Duration(days: 30),
                  maxNrOfCacheObjects: 200,
                  repo: JsonCacheInfoRepository(
                      databaseName: "key${basename(imageName)}"),
                  fileService: HttpFileService(),
                )),
              ),
            ),
          ),
        ),
        isChooseCorse
            ? Container()
            : Positioned(
                right: 0,
                child: InkWell(
                  onTap: () {
                    // Are you sure want to cancel this course? ok canel
                    //https://api.gravitybrain.com/1.0/subscriptions/unassign-student/717

                    onUnAssignStudent!(course);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(0),
                    height: checkboxHeightWidth ?? (isMobile
                            ? 18
                            : 30),
                    width: checkboxHeightWidth ?? (isMobile
                            ? 18
                            : 30),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: gradientColors,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(50),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.imageBoxshadowColor,
                          blurRadius: ScreenHelpers.isMobile ? 6 : 22.0,
                          spreadRadius: ScreenHelpers.isMobile ? 3 : 22.0,
                        ),
                      ],
                    ),
                    child: Icon(Icons.close,
                        color: Colors.white,
                        size: ScreenHelpers.isMobile ? 12 : 18),
                  ),
                ),
              ),
      ],
    );
  }
}
