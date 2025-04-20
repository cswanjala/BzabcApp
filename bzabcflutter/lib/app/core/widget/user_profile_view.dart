import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/utils/font_styles.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:screen_layout/screen_layout.dart';

class UserProfileView extends StatelessWidget {
  const UserProfileView(
      {super.key,
      required this.userId,
      required this.avatarUrl,
      required this.name,
      required this.info,
      required this.bgColor,
      this.borderColor,
      this.nameTextStyle,
      this.infoTextStyle});

  final int userId;
  final String avatarUrl;
  final String name;
  final String info;
  final Color bgColor;
  final Color? borderColor;
  final TextStyle? nameTextStyle;
  final TextStyle? infoTextStyle;

  @override
  Widget build(BuildContext context) {
    FontSizer().init(context);

    return AspectRatio(
      aspectRatio: 1,
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              border: Border.all(color: borderColor ?? Colors.transparent),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.imageBoxshadowColor,
                  blurRadius: 22.0,
                  spreadRadius: 22.0,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              child: CachedNetworkImage(
                useOldImageOnUrlChange: false,
                cacheManager: cacheConfig('studentAvatar$userId', 7),
                imageUrl: avatarUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              color: bgColor,
            ),
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: nameTextStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 2.hMob,
                ),
                Text(
                  info,
                  style: infoTextStyle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
