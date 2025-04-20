import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class CourseLearnerInfo extends AppWidgetState {
  const CourseLearnerInfo({super.key, required this.child});

  final Assigned child;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    FontSizer().init(context);
    return Container(
      width: ScreenHelpers.isMobile ? double.infinity : double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF6C66BE),
      ),
      padding: const EdgeInsets.only(
        bottom: 10.0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ThemeHelper.verticalSpaceSmall,
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: ScreenHelpers.isMobile ? 5 : 10,
              vertical: ScreenHelpers.isMobile ? 5 : 15,
            ),
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.all(
                  Radius.circular(2.h),
                ),
                child: SizedBox(
                  width: 25.5.h,
                  height: 25.5.h,
                  child: Stack(
                    children: [
                      CachedNetworkImage(
                        width: double.maxFinite,
                        height: double.maxFinite,
                        cacheManager:
<<<<<<< HEAD
                            cacheConfig('childAvatar${child.id}', 30),
=======
                            CacheConfig('childAvatar${child.id}', 30),
>>>>>>> review
                        fit: BoxFit.cover,
                        imageUrl: child.avatarSmall!,
                        placeholder: (context, url) => Shimmer(
                          duration: const Duration(seconds: 3), //Default value
                          interval: const Duration(
                              seconds:
                                  1), //Default value: Duration(seconds: 0)
                          color: Colors.white, //Default value
                          colorOpacity: 0, //Default value
                          enabled: true, //Default value
                          direction:
                              const ShimmerDirection.fromLTRB(), //Default Value
                          child: Container(
                            color: Colors.grey[400]!,
                          ),
                        ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        height: (25.5.h * 0.2),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xFF514FF6),
                          ),
                          width: 25.5.h,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(
                                child.name!,
                                style: ScreenHelpers.isMobile
<<<<<<< HEAD
                                    ? FontSizer.arialBold18?.copyWith(
                                        color: Colors.white,
                                        fontSize: 13.0.sp,
                                      )
                                    : FontSizer.arialBold22?.copyWith(
=======
                                    ? fontSizer.arialBold18?.copyWith(
                                        color: Colors.white,
                                        fontSize: 11.0.sp,
                                      )
                                    : fontSizer.arialBold22?.copyWith(
>>>>>>> review
                                        color: Colors.white,
                                        fontSize: 13.0.sp,
                                      ),
                              ),
                              SizedBox(
<<<<<<< HEAD
                                height: 1.0.hMob,
                              ),
                              Text(
                                AppStrings.homeStudy.tr,
                                style: FontSizer.arialNarrow14?.copyWith(
=======
                                height: 0.1.hMob,
                              ),
                              Text(
                                AppStrings.homeStudy.tr,
                                style: fontSizer.arialNarrow14?.copyWith(
>>>>>>> review
                                  color: Colors.white,
                                  fontSize: 10.0.sp,
                                ),
                              ),
                              // CustomTextStyles(
                              //   text: child.name!,
                              //   textColor: Colors.white,
                              //   fontSize: ScreenHelpers.isMobile ? 24 : 25,
                              // ),
                              // isMobile
                              //     ? ThemeHelper.verticalSpaceTiniest
                              //     : ThemeHelper.verticalSpaceSmallest,
                              // ThemeText.body(
                              //   AppStrings.homeStudy.tr,
                              //   color: ThemeColor.greenColor,
                              //   fontWeight: FontWeight.w500,
                              //   fontSize: ScreenHelpers.isMobile ? 12 : 18,
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // isMobile
          //     ? ThemeHelper.verticalSpaceRegular
          //     : ThemeHelper.verticalSpaceMedium,
        ],
      ),
    );
  }
}
