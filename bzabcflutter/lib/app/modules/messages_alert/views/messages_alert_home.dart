import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/modules/messages_alert/controllers/messages_alert_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class MessagesAlertHome extends BaseView<MessagesAlertController> {
  MessagesAlertHome({super.key});

  @override
  Widget body(BuildContext context) {
    return Container(
      color: AppColors.offWhiteBgChatMain,
      child: Obx(
        () => controller.alertMessageState.value == MessageUIState.loading
            ? loadingMessages()
<<<<<<< HEAD
            : controller.alertMessageState.value == MessageUIState.ready
=======
            : controller.alertMessageState.value == MessageUIState.READY
>>>>>>> review
                ? controller.alertMessages.isNotEmpty
                    ? ListView.builder(
                        itemCount: controller.alertMessages.length,
                        itemBuilder: (context, index) {
                          return messageDisplayContainer(
                              controller.alertMessages[index]);
                        },
                      )
                    : noMessagesToDisplay()
                : errorDisplay(),
      ),
    );
  }

  Widget messageDisplayContainer(GetMessageResponse message) {
    return Container(
      padding: EdgeInsets.only(
        left: 17,
        right: ScreenHelpers.isMobile ? 3.w : 40,
        top: 10,
      ),
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(10),
              ),
              border: Border.all(color: ThemeColor.redColor, width: 3),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(6),
              ),
              child: CachedNetworkImage(
                cacheManager: cacheConfig('userAvatar${message.user.id}', 30),
                fit: BoxFit.cover,
                imageUrl: message.user.avatarSmall,
                height: ScreenHelpers.isMobile ? 8.6.w : 57,
                width: ScreenHelpers.isMobile ? 8.2.w : 64,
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
              //   placeholder: "assets/images/default_user.png",
              //   image: message.user.avatarSmall,
              //   height:ScreenHelpers.isMobile ? 8.6.w : 57,
              //   width:ScreenHelpers.isMobile ? 8.2.w : 64,
              //   fit: BoxFit.cover,
              // ),
            ),
          ),
          SizedBox(width: ScreenHelpers.isMobile ? 2.w : 16),
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      message.user.role,
                      style: const TextStyle(
                        color: ThemeColor.redColor,
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    Text(
                      message.title ?? "",
                      style: const TextStyle(
                        color: ThemeColor.redColor,
                        fontSize: 12,
                        fontFamily: 'Arial',
                      ),
                    ),
                    SizedBox(width: ScreenHelpers.isMobile ? 1.w : 10),
                    Text(
                      message.created,
                      style: const TextStyle(
                        color: AppColors.tableBlackColor,
                        fontSize: 10,
                        fontFamily: 'Arial',
                      ),
                    ),
                    SizedBox(width: ScreenHelpers.isMobile ? 10 : 40),
                  ],
                ),
                const SizedBox(height: 7),
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: ScreenHelpers.isMobile ? 13 : 19),
                  child: Text(
                    message.body,
                    style: const TextStyle(
                      color: AppColors.tableBlackColor,
                      fontSize: 14,
                      fontFamily: 'Arial',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget loadingMessages() {
    return Shimmer(
      duration: const Duration(seconds: 3), //Default value
      interval: const Duration(seconds: 2), //Default value: Duration(seconds: 0)
      color: AppColors.greyShimmer, //Default value
      colorOpacity: 0, //Default value
      enabled: true, //Default value
      direction: const ShimmerDirection.fromLTRB(), //Default Value
      child: Column(
        children: List.generate(
          4,
          (index) {
            return Container(
              padding: EdgeInsets.only(
                left: 17,
                right: ScreenHelpers.isMobile ? 3.w : 40,
                top: 10,
              ),
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(10),
                      ),
                      color: ThemeColor.greyA4Color,
                      border:
                          Border.all(color: ThemeColor.greyA4Color, width: 3),
                    ),
                    height: ScreenHelpers.isMobile ? 8.6.w : 57,
                    width: ScreenHelpers.isMobile ? 8.2.w : 64,
                  ),
                  SizedBox(width: ScreenHelpers.isMobile ? 2.w : 16),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 10,
                              width: 15.w,
                              color: AppColors.greyShimmer,
                            ),
                            const Expanded(child: SizedBox()),
                            Container(
                              height: 10,
                              width: 30,
                              color: AppColors.greyShimmer,
                            ),
                            SizedBox(width: ScreenHelpers.isMobile ? 1.w : 10),
                            Container(
                              height: 10,
                              width: 60,
                              color: AppColors.greyShimmer,
                            ),
                            SizedBox(width: ScreenHelpers.isMobile ? 10 : 40),
                          ],
                        ),
                        const SizedBox(height: 7),
                        Container(
                          width: double.infinity,
                          color: AppColors.greyShimmer,
                          padding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: ScreenHelpers.isMobile ? 13 : 19),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
          growable: true,
        ),
      ),
    );
  }

  Widget noMessagesToDisplay() {
    return Center(
      child: Container(
        alignment: Alignment.center,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.mail_outline,
              size: 76.0,
              color: ThemeColor.redColor,
            ),
            SizedBox(
              height: 15.0,
            ),
            Text(
              'No New Alert Recieved Yet!',
              style: TextStyle(
                color: ThemeColor.redColor,
                fontSize: 26,
                fontFamily: 'Arial',
                height: 28 / 24,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget errorDisplay() {
    return Center(
      child: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 76.0,
              color: AppColors.colorRedPrimary,
            ),
            const SizedBox(
              height: 15.0,
            ),
            const Text(
              'Alert messages could not be retrieved \nat the moment',
              style: TextStyle(
                color: ThemeColor.redColor,
                fontSize: 28,
                fontFamily: 'Arial',
                height: 28 / 24,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 7.0,
            ),
            BorderedButton(
              width: ScreenHelpers.isMobile ? 25.w : 30.w,
              height: ScreenHelpers.isMobile ? 45 : 50,
              backgroundColor: ThemeColor.redColor,
              borderWidth: 0,
              onTap: () => controller.getAlertMessages(),
              child: ThemeText.subheading(
                'Try Again!',
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: ScreenHelpers.isMobile ? 16 : 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
