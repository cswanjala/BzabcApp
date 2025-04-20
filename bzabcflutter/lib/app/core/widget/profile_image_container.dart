// ignore_for_file: must_be_immutable

import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/widget/custom_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ProfileImageContainer extends AppWidgetState {
  ProfileImageContainer(
      {super.key,
      required this.avatar,
      required this.name,
      this.padding = const EdgeInsets.all(20)});
  String avatar;
  String name;
  EdgeInsetsGeometry padding;
  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return Column(
      children: [
        Container(
          padding: padding,
          child: AspectRatio(
            aspectRatio: 1.0,
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              child: CachedNetworkImage(
                cacheManager: cacheConfig('avatar$name', 30),
                fit: BoxFit.cover,
                imageUrl: avatar,
                placeholder: (context, url) => Shimmer(
                  duration: const Duration(seconds: 2), //Default value
                  interval: const Duration(
                      seconds: 1), //Default value: Duration(seconds: 0)
                  color: Colors.white, //Default value
                  colorOpacity: 0, //Default value
                  enabled: true, //Default value
                  direction: const ShimmerDirection.fromLTRB(), //Default Value
                  child: Container(
                    color: Colors.grey[400]!,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
              // FadeInImage.assetNetwork(
              //   fit: BoxFit.cover,
              //   placeholder: "assets/images/default_user.png",
              //   image: avatar,
              // ),
            ),
          ),
        ),
        // SizedBox(height: 12),
        CustomTextStyles(
          text: name,
          textColor: Colors.white,
          fontSize: ScreenHelpers.isMobile ? 16 : 24,
        ),
      ],
    );
  }
}
