import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/widget/core/switch.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/modules/enrollments/controllers/enrollments_controller.dart';
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class CourseLearnerInfo extends AppWidgetState {
  const CourseLearnerInfo(
      {super.key,
      required this.child,
      this.isWhiteBackground = false,
      this.height,
      this.icon});
  final double? height;
  final Assigned child;
  final bool isWhiteBackground;
  final String? icon;

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    Radius radius = Radius.circular(2.w);
    double widgetHeight =
        height ?? (ScreenHelpers.isMobile == true ? 25.h : 20.h);
    FontSizer().init(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        SizedBox(height: height! / 7),
        Container(
          decoration: BoxDecoration(
            color: AppColors.appBarColorAlt,
            border: Border.all(color: AppColors.imageBorderColorPurple),
            borderRadius: BorderRadius.all(radius),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.all(radius),
                child: CachedNetworkImage(
                  cacheManager: cacheConfig('childAvatar${child.id}', 30),
                  fit: BoxFit.cover,
                  imageUrl: child.avatarSmall!,
                  placeholder: (context, url) => ShimmerAnimationWidget(
                    height: widgetHeight,
                    width: widgetHeight,
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                  height: widgetHeight,
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.appBarColorAlt,
                      borderRadius: BorderRadius.only(
                          bottomLeft: radius, bottomRight: radius)),
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(
                      vertical: ScreenHelpers.isMobile ? 3 : 5),
                  child: Text(
                    child.name!,
                    style: titleText2White,
                  ),
                ),
              ),
              _iconView(),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            RichText(
                text: TextSpan(
                    text: 'Auto ',
<<<<<<< HEAD
                    style: FontSizer.arialNarrow14,
                    children: [
                  TextSpan(text: 'Guide', style: FontSizer.arialBold14)
=======
                    style: fontSizer.arialNarrow14,
                    children: [
                  TextSpan(text: 'Guide', style: fontSizer.arialBold14)
>>>>>>> review
                ])),
            GetBuilder<EnrollmentsController>(builder: (controller) {
              bool isAutoguide =
                  controller.selectedChild?.isAutoguide ?? false;
              return CustomSwitch(
                onChanged: (value) {
                  controller.changeAutoGuide(value, child.id);
                },
                switchValue: isAutoguide,
              );
            }),
          ],
        )
      ],
    );
  }

  Widget _iconView() {
    if (icon == null) return Container();

    final double offset = ScreenHelpers.isMobile ? -4 : -5;
    return Positioned(
      left: offset,
      top: offset,
      child: Image.asset(
        icon!,
        height: ScreenHelpers.isMobile ? 20 : 26,
        alignment: Alignment.topCenter,
        fit: BoxFit.contain,
      ),
    );
  }
}
