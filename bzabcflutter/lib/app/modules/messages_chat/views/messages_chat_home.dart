import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/chat_footer.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/modules/messages_chat/controllers/messages_chat_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class MessagesChatHome extends BaseView<MessagesChatController> {
  final String? chatTypeId;
  final ScrollController _scrollController = ScrollController();

  MessagesChatHome({super.key, this.chatTypeId});

  @override
  Widget body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: rightDisplayContainer(context),
        ),
      ],
    );
  }

  Widget rightDisplayContainer(BuildContext context) {
    return Container(
      color: AppColors.offWhiteBgChatMain,
      padding: const EdgeInsets.only(
        left: 17,
        right: 15,
      ),
      height: double.infinity,
      width: double.infinity,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  SizedBox(height: ScreenHelpers.isMobile ? 20 : 40),
                  Obx(
                    () => controller.privateMessageState.value ==
                            MessageUIState.loading
                        ? loadingMessages()
                        : controller.privateMessageState.value ==
                                MessageUIState.ready
                            ? controller.chats.isEmpty
                                ? noMessagesToDisplay()
                                : Column(
                                    children: controller.chats.map((chat) {
                                    var privateChat = chat as MessageByType;
                                    return buildChatContainer(
                                      username: privateChat.userName,
                                      time: privateChat.created,
                                      message: privateChat.body,
                                      image: privateChat.userAvatar,
                                      color: privateChat.isMine
                                          ? ThemeColor.skyBlueColor
                                          : AppColors.imageBorderColorPurple,
                                      isSender: privateChat.isMine,
                                    );
                                  }).toList())
                            : errorDisplay(),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => Align(
                alignment: Alignment.centerLeft,
                child: controller.sendingMessage.value > 0
                    ? const Text("Sending...")
                    : Container(),
              )),
          SendMessagesFooter(
            focusNode: controller.sendMsgFocusNode,
            controller: controller.sendMsgController,
            darkColor: ThemeColor.skyBlueColor,
            lightColor: ThemeColor.skyBlueLightColor,
            onTap: () {
              controller.sendMessage(controller.sendMsgController.text, 'chat');
              controller.sendMsgController.clear();
            },
          ),
        ],
      ),
    );
  }

  scrollToBottom() {
    _scrollController.animateTo(_scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200), curve: Curves.easeInOut);
  }

  Widget buildChatContainer(
      {required String username,
      required String time,
      required String message,
      required String image,
      required Color color,
      bool isSender = false}) {
    Future.delayed(const Duration(seconds: 1)).then((value) => scrollToBottom());
    return Container(
      margin:
          EdgeInsets.only(bottom: ScreenHelpers.isMobile ? 15 : 26, left: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(8),
              ),
              border: Border.all(color: color, width: isSender ? 3 : 1),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(10),
              ),
              child: CachedNetworkImage(
<<<<<<< HEAD
                cacheManager: cacheConfig('chat$username', 30),
=======
                cacheManager: CacheConfig('chat$username', 30),
>>>>>>> review
                fit: BoxFit.cover,
                imageUrl: image,
                height: isSender ? 38 : 40,
                width: isSender ? 38 : 40,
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
              //  FadeInImage.assetNetwork(
              //   placeholder: "assets/images/default_user.png",
              //   image: '$image',
              //   height: isSender ? 38 : 40,
              //   width: isSender ? 38 : 40,
              //   fit: BoxFit.cover,
              // ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: TextStyle(
                        color: color,
                        fontSize: 14,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      time,
                      style: const TextStyle(
                        color: AppColors.tableBlackColor,
                        fontSize: 10,
                        fontFamily: 'Arial',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    message,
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
      interval: const Duration(seconds: 1), //Default value: Duration(seconds: 0)
      color: AppColors.white, //Default value
      colorOpacity: 0, //Default value
      enabled: true, //Default value
      direction: const ShimmerDirection.fromLTRB(), //Default Value
      child: Column(
        children: List.generate(
          5,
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
                    height: ScreenHelpers.isMobile ? 38 : 40,
                    width: ScreenHelpers.isMobile ? 38 : 40,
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
              color: ThemeColor.skyBlueColor,
            ),
            SizedBox(
              height: 15.0,
            ),
            Text(
              'No New Private Messages Recieved Yet!',
              style: TextStyle(
                color: ThemeColor.skyBlueColor,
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
              color: ThemeColor.skyBlueColor,
            ),
            const SizedBox(
              height: 15.0,
            ),
            const Text(
              'Private Messages could not be retrieved \nat the moment',
              style: TextStyle(
                color: ThemeColor.redBorderColor,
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
              onTap: () => controller.getChats(),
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
