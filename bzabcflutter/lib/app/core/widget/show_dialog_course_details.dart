import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_helper.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/views/register_choose_course.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

Future<void> showChooseCourseDialog(
  BuildContext context, {
  required SearchStoreItemResponse item,
  int? isPremium,
  void Function()? onTapAssignStudent,
  int? viewOptionNavigateIndex,
}) async {
  return showDialog<void>(
    context: context,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        contentPadding: const EdgeInsets.only(right: 10, top: 10, bottom: 0),
        content: SizedBox(
          width: ScreenHelpers.isMobile ? 570 : 770,
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 25, left: 20),
                        child: CachedNetworkImage(
                          useOldImageOnUrlChange: false,
                          cacheManager:
                              cacheConfig('courseThumb${item.id}', 30),
                          imageUrl: "http:" + item.thumbnail,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Shimmer(
                            duration: const Duration(seconds: 1), //Default value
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
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          AlertListTileContainer(
                            title: AppStrings.course.tr,
                            subtitle: item.title,
                          ),
                          AlertListTileContainer(
                            title: AppStrings.subject.tr,
                            subtitle: item.subject!.title,
                          ),
                          AlertListTileContainer(
                            title: AppStrings.level.tr,
                            subtitle: item.target!.title,
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: RichText(
                              maxLines: 10,
                              overflow: TextOverflow.fade,
                              textAlign: TextAlign.left,
                              text: TextSpan(
                                text: AppStrings.type.tr + ': ',
                                style: TextStyle(
                                    color: AppColors.black.withOpacity(0.9),
                                    fontFamily: ThemeStyle.arialFontFamily,
                                    fontSize: ScreenHelpers.isMobile ? 13 : 20,
                                    fontWeight: FontWeight.w600),
                                children: [
                                  TextSpan(
                                    text: item.isPremium == 0
                                        ? "FREE"
                                        : "PREMIUM",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                      height: 1.3,
                                      color: AppColors.greenBorderColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          ScreenHelpers.isMobile
                              ? ThemeHelper.verticalSpaceSmaller
                              : ThemeHelper.verticalSpaceRegular,
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.only(right: 10),
                            child: RichText(
                              maxLines: 10,
                              overflow: TextOverflow.fade,
                              textAlign: TextAlign.left,
                              text: TextSpan(
                                text: 'Description: ',
                                style: TextStyle(
                                    color: AppColors.black.withOpacity(0.9),
                                    fontFamily: ThemeStyle.arialFontFamily,
                                    fontSize: ScreenHelpers.isMobile ? 13 : 20,
                                    fontWeight: FontWeight.w600),
                                children: [
                                  TextSpan(
                                    text: item.description,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.normal,
                                      letterSpacing: 0.2,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
        actionsPadding: EdgeInsets.only(
            left: 16, top: isPremium == 1 ? 0 : 10, right: 10, bottom: 10),
        actions: isPremium == 1
            ? <Widget>[
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.disabledButtonBgColor.withOpacity(0.4),
                      border: Border.all(
                          color: AppColors.imageBorderColorYellow, width: 2)),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 10, top: 5, bottom: 10),
                            child: Text(
                                'Premium courses are accessible with subscription only.\nPlease confirm your account in your email to view purchase options.\nFor now, choose any FREE course and your child can start using BZabc right away.',
                                style: TextStyle(
                                  color: AppColors.black.withOpacity(0.9),
                                  fontFamily: ThemeStyle.arialFontFamily,
                                  fontSize: ScreenHelpers.isMobile ? 13 : 20,
                                  fontWeight: FontWeight.normal,
                                  letterSpacing: 0.2,
                                  height: 1.3,
                                )),
                          ),
                        ),
                        const SizedBox(
                          width: 30,
                        ),
                        InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                                color: ThemeColor.green00Color,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5))),
                            margin: const EdgeInsets.only(right: 10, bottom: 10),
                            padding: const EdgeInsets.only(
                                left: 18, right: 18, top: 7, bottom: 7),
                            child: Text(
                              'OK',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: ScreenHelpers.isMobile ? 15 : 22,
                              ),
                            ),
                          ),
                        ),
                      ]),
                ),
              ]
            : <Widget>[
                InkWell(
                  onTap: onTapAssignStudent,
                  child: Container(
                    decoration: const BoxDecoration(
                        color: ThemeColor.green00Color,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    padding:
                        const EdgeInsets.only(left: 10, right: 10, top: 7, bottom: 7),
                    child: Text(
                      'Assign Student', // Approve
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: ScreenHelpers.isMobile ? 15 : 22,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    decoration: const BoxDecoration(
                        color: AppColors.gradientStartColor,
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    padding:
                        const EdgeInsets.only(left: 10, right: 10, top: 7, bottom: 7),
                    child: Text(
                      AppStrings.cancel.tr,
                      style: TextStyle(
                        color: const Color(0xff515151),
                        fontSize: ScreenHelpers.isMobile ? 15 : 22,
                      ),
                    ),
                  ),
                ),
              ],
      );
    },
  );
}

Future<void> showDialogAssignedCourse(
    BuildContext context, Enrollments item) async {
  return showDialog<void>(
    context: context,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        contentPadding: const EdgeInsets.all(10),
        content: SizedBox(
          width: ScreenHelpers.isMobile ? 500 : 700,
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: EdgeInsets.only(
                          right: ScreenHelpers.isMobile ? 0 : 20,
                        ),
                        child: CachedNetworkImage(
                          useOldImageOnUrlChange: false,
                          cacheManager:
                              cacheConfig('courseAvatar${item.id}', 30),
                          imageUrl: item.courseAvatar!,
                          width: ScreenHelpers.isMobile ? 200 : 300,
                          fit: ScreenHelpers.isMobile ? null : BoxFit.contain,
                          placeholder: (context, url) => Shimmer(
                            duration: const Duration(seconds: 1), //Default value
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
                        //  Image.network(
                        //   item.courseAvatar!,
                        //   width: ScreenHelpers.isMobile ? 200 : 300,
                        //   fit: ScreenHelpers.isMobile ? null : BoxFit.contain,
                        // ),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.only(right: 10),
                            child: RichText(
                              maxLines: 10,
                              overflow: TextOverflow.fade,
                              textAlign: TextAlign.left,
                              text: TextSpan(
                                text: AppStrings.course.tr + ': ',
                                style: TextStyle(
                                    color: AppColors.black.withOpacity(0.9),
                                    fontFamily: ThemeStyle.arialFontFamily,
                                    fontSize: ScreenHelpers.isMobile ? 13 : 20,
                                    fontWeight: FontWeight.w600),
                                children: [
                                  TextSpan(
                                    text: item.courseTitle,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.normal,
                                      letterSpacing: 0.2,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.only(right: 10, top: 20),
                            child: RichText(
                              maxLines: 10,
                              overflow: TextOverflow.fade,
                              textAlign: TextAlign.left,
                              text: TextSpan(
                                text: 'Description: ',
                                style: TextStyle(
                                    color: AppColors.black.withOpacity(0.9),
                                    fontFamily: ThemeStyle.arialFontFamily,
                                    fontSize: ScreenHelpers.isMobile ? 13 : 20,
                                    fontWeight: FontWeight.w600),
                                children: [
                                  TextSpan(
                                    text: item.courseDescription!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.normal,
                                      letterSpacing: 0.2,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: <Widget>[
          InkWell(
            onTap: () {
              Get.back();
            },
            child: Container(
              decoration: const BoxDecoration(
                  color: ThemeColor.green00Color,
                  borderRadius: BorderRadius.all(Radius.circular(5))),
              padding: const EdgeInsets.only(left: 10, right: 10, top: 7, bottom: 7),
              child: Text(
                AppStrings.ok.tr,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenHelpers.isMobile ? 15 : 20),
              ),
            ),
          ),
        ],
      );
    },
  );
}
