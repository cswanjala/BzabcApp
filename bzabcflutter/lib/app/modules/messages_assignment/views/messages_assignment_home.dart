import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/modules/messages_assignment/controllers/messages_assignment_controller.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/widgets/messages_header.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class MessagesAssignmentHome extends BaseView<MessagesAssignmentController> {
  MessagesAssignmentHome({super.key});

  @override
  Widget body(BuildContext context) {
    return Container(
      color: AppColors.offWhiteBgChatMain,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: Obx(
              () => controller.assignmentMessageState.value ==
                      MessageUIState.loading
                  ? loadingMessages()
                  : controller.assignmentMessageState.value ==
                          MessageUIState.ready
                      ? controller.alertMessages.isEmpty
                          ? noMessagesToDisplay()
                          : ListView.builder(
                              itemCount: controller.alertMessages.length,
                              itemBuilder: (context, index) {
                                return messageDisplayContainer(
                                    context, controller.alertMessages[index]);
                              },
                            )
                      : errorDisplay(),
            ),
          ),
        ],
      ),
    );
  }

  Widget messageDisplayContainer(
      BuildContext context, GetMessageResponse message) {
    return Container(
      padding: const EdgeInsets.only(left: 15, top: 8),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: const BorderRadius.all(Radius.circular(10))),
      margin: EdgeInsets.all(isMobile ? 8 : 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        // mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: MessagesHeader(
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(
                      right: ScreenHelpers.isMobile ? 20 : 30,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                      border: Border.all(
                        color: ThemeColor.greenColor,
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                      child: CachedNetworkImage(
                        cacheManager:
                            cacheConfig('userAvatar${message.user.id}', 30),
                        fit: BoxFit.cover,
                        imageUrl: message.user.avatarSmall,
                        height: ScreenHelpers.isMobile ? 52 : 64,
                        width: ScreenHelpers.isMobile ? 52 : 64,
                        placeholder: (context, url) => Shimmer(
                          duration: const Duration(seconds: 2), //Default value
                          interval: const Duration(
                              seconds: 1), //Default value: Duration(seconds: 0)
                          color: Colors.white, //Default value
                          colorOpacity: 0, //Default value
                          enabled: true, //Default value
                          direction:
                              const ShimmerDirection.fromLTRB(), //Default Value
                          child: Container(
                            color: Colors.grey[400]!,
                          ),
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                      //  FadeInImage.assetNetwork(
                      //     placeholder: "assets/images/default_user.png",
                      //     image: message.user.avatarSmall,
                      //     height:ScreenHelpers.isMobile ? 52 : 64,
                      //     width:ScreenHelpers.isMobile ? 52 : 64,
                      //     fit: BoxFit.cover),
                    ),
                  ),
                  ThemeText.headingOne(message.user.name,
                      color: ThemeColor.greenColor,
                      fontSize: 25,
                      fontWeight: FontWeight.w700)
                ],
              ),
            ),
          ),
          SizedBox(height: ScreenHelpers.isMobile ? 15 : 30),
          SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: EdgeInsets.only(
                      left: ScreenHelpers.isMobile ? 0 : 6, bottom: 16.0),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(10),
                    ),
                    border: Border.all(color: ThemeColor.greenColor, width: 3),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(8.0),
                    ),
                    child: CachedNetworkImage(
                      cacheManager:
                          cacheConfig('userAvatar${message.user.id}', 30),
                      fit: BoxFit.cover,
                      imageUrl: message.user.avatarSmall,
                      height: ScreenHelpers.isMobile ? 52 : 64,
                      width: ScreenHelpers.isMobile ? 52 : 64,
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
                  ),
                ),
                SizedBox(width: ScreenHelpers.isMobile ? 10 : 26),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            message.title!,
                            style: TextStyle(
                              color: ThemeColor.greenColor,
                              fontSize: ScreenHelpers.isMobile ? 13 : 14,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Expanded(child: SizedBox()),
                          const Text(
                            "assigned:",
                            style: TextStyle(
                              color: ThemeColor.greenColor,
                              fontSize: 10,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(width: 1.5),
                          Text(
                            message.assigned!, //"9:30 AM 01.10.22",
                            style: const TextStyle(
                              color: AppColors.tableBlackColor,
                              fontSize: 9,
                              fontFamily: 'Arial',
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Due:",
                            style: TextStyle(
                              color: ThemeColor.greenColor,
                              fontSize: 10,
                              fontFamily: 'Arial',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 20, left: 1.5),
                            child: Text(
                              message.expired!,
                              style: const TextStyle(
                                color: AppColors.tableBlackColor,
                                fontSize: 9,
                                fontFamily: 'Arial',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              message.body,
                              // for samples and follow the procedure.
                              style: TextStyle(
                                color: AppColors.tableBlackColor,
                                fontSize: ScreenHelpers.isMobile ? 12 : 14,
                                fontFamily: 'Arial',
                                fontWeight: FontWeight.w400,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              softWrap: false,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 20, left: 30),
                            child: Text(
                              message.created,
                              style: const TextStyle(
                                color: AppColors.tableBlackColor,
                                fontSize: 8,
                                fontFamily: 'Arial',
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Expanded(
                      message.allowDiscussion
                          ? expansionTileCard(
                              context,
                              message,
                              key: GlobalKey(),
                            )
                          : Container(
                              height: 10.0,
                              padding: const EdgeInsets.symmetric(vertical: 32.0),
                            ),
                      //   // child: ListView.builder(
                      //   //   itemCount: 1,
                      //   //   itemBuilder: (context, i) {
                      //   //     return expansionTileCard(
                      //   //       context,
                      //   //       message,
                      //   //       key: GlobalKey(),
                      //   //     );
                      //   //   },
                      //   // ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenHelpers.isMobile ? 0 : 10),
        ],
      ),
    );
  }

  Widget expansionTileCard(
    BuildContext context,
    GetMessageResponse message, {
    required GlobalKey<ExpansionTileCardState> key,
  }) {
    return ExpansionTileCard(
      baseColor: Colors.transparent,
      expandedColor: Colors.transparent,
      elevation: 0,
      contentPadding: const EdgeInsets.all(0),
      finalPadding: const EdgeInsets.all(0),
      initialPadding: const EdgeInsets.all(0),
      key: key,
      onExpansionChanged: (value) {
        controller.inOpenedIndexArrow(message.id);
        // if (!controller.assignmentMessages.containsKey(message.id)) {
        //   controller.getAssignmentsMessages(message.id);
        // }
      },
      trailing: const SizedBox(),
      title: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Obx(
              () => Container(
                alignment: Alignment.centerLeft,
                child: Icon(
                  controller.openedIndexArrow.contains(message.id)
                      ? Icons.arrow_drop_down
                      : Icons.arrow_right,
                  color: ThemeColor.greenColor,
                  size: 30.0,
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(width: 3, color: ThemeColor.greenColor),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      children: message.allowDiscussion
          ? <Widget>[
              GetBuilder<MessagesAssignmentController>(
                  builder: (messageGxController) {
                return collapseChildren(message.id, messageGxController);
              }),
            ]
          : [],
    );
  }

  Widget collapseChildren(
      int msgID, MessagesAssignmentController messageGxController) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(right: 35, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          messageGxController.assignmentMessages[msgID] != null
              ? Column(
                  children: messageGxController.assignmentMessages[msgID]!
                      .map((msgMap) {
                  var assignedMessages =
                      messageGxController.assignmentMessages[msgID]!;
                  return buildReplies(
                    message: msgMap,
                    isLast: ((assignedMessages[assignedMessages.length - 1]
                                    as MessageByType)
                                .id ==
                            msgMap.id)
                        ? true
                        : false,
                  );
                }).toList())
              : Container(),
          SizedBox(height: ScreenHelpers.isMobile ? 0 : 10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: ThemeColor.greenColor, width: 1),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Column(
              children: [
                Container(
                  alignment: Alignment.center,
                  child: FormInputFieldContainer(
                    focusNode: controller.sendMsgFocusNode,
                    controller: controller.sendMsgController,
                    borderColor: const Color(0xff8B8B8B).withOpacity(0.2),
                    cursorColor: AppColors.black,
                    backgroundColor:
                        AppColors.greyprogressBar2Color.withOpacity(0.2),
                    borderWidth: 0,
                    borderRadius: 0,
                    underlineBorder: false,
                    labelTextStyle:
                        ThemeStyle.bodyStyle.copyWith(color: Colors.black),
                    textStyle:
                        ThemeStyle.bodyStyle.copyWith(color: Colors.black),
                    textAlign: TextAlign.center,
                    onFieldSubmitted: (value) {},
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.text,
                    hintText: 'Message:',
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: ScreenHelpers.isMobile ? 5 : 25.w),
                  ),
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                  child: Container(
                    padding: const EdgeInsets.only(right: 20),
                    decoration: const BoxDecoration(
                      color: Color(0xffC4E8AB),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8.0),
                        bottomRight: Radius.circular(8.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Icon(
                            Icons.attach_file,
                            color: ThemeColor.greenColor,
                            size: ScreenHelpers.isMobile ? 15 : 22.0,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          height: ScreenHelpers.isMobile ? 20 : 27,
                          decoration: const BoxDecoration(
                            border: Border(
                              right: BorderSide(
                                color: ThemeColor.greenColor,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            controller.sendMessage(
                                controller.sendMsgController.text, msgID);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Icon(
                              Icons.send,
                              color: ThemeColor.greenColor,
                              size: ScreenHelpers.isMobile ? 15 : 22.0,
                            ),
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
    );
  }

  Widget buildReplies({required MessageByType message, bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.only(left: 2, top: 5, bottom: 12, right: 15),
      color: Colors.white,
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(8),
              ),
              border: Border.all(color: const Color(0xff656565), width: 1),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(8),
              ),
              child: CachedNetworkImage(
                cacheManager: cacheConfig('userAvatar${message.userId}', 30),
                fit: BoxFit.cover,
                imageUrl: message.userAvatar,
                height: ScreenHelpers.isMobile ? 38 : 42,
                width: ScreenHelpers.isMobile ? 38 : 42,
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
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    ThemeText.headingOne(
                      message.userName,
                      color: AppColors.tableBlackColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                    const SizedBox(
                      width: 35,
                    ),
                    ThemeText.headingOne(
                      message.created,
                      color: AppColors.tableBlackColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 8.5, top: 3),
                  decoration: isLast
                      ? null
                      : const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xffC9E2A3),
                              width: 1,
                            ),
                          ),
                        ),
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
              color: ThemeColor.greenColor,
            ),
            SizedBox(
              height: 15.0,
            ),
            Text(
              'No New Assignment Recieved Yet!',
              style: TextStyle(
                color: ThemeColor.greenColor,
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
              color: ThemeColor.greenColor,
            ),
            const SizedBox(
              height: 15.0,
            ),
            const Text(
              'Assignment messages could not be retrieved \nat the moment',
              style: TextStyle(
                color: ThemeColor.greenColor,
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
              backgroundColor: ThemeColor.greenColor,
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
