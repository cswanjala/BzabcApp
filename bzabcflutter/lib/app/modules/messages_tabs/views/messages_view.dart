import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/data/model/messages/group_chats_response.dart';
import 'package:bzabcflutter/app/data/model/messages/private_chat_response.dart';
import 'package:bzabcflutter/app/modules/messages_chat/controllers/messages_chat_controller.dart';
import 'package:bzabcflutter/app/modules/messages_chat/views/messages_chat_home.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/controllers/messages_group_chat_controller.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/views/messages_group_chat_home.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/widgets/expanded_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:rive/rive.dart' as rive;
import 'package:screen_layout/screen_layout.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/controllers/messages_tabs_controller.dart';

class MessagesView extends BaseView<MessagesTabsController> {
  MessagesView({super.key});

  @override
  Widget body(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        messagesSidePanel(
          showDialog: () {
            showNewAssignmentDialog(context);
          },
        ),
        Expanded(
          child: Obx(
<<<<<<< HEAD
            () => controller.messageUIState.value == MessageUIState.loading
=======
            () => controller.messageUIState.value == MessageUIState.LOADING
>>>>>>> review
                ? Container(
                    color: AppColors.offWhiteBgChatMain,
                  )
                : TabBarView(
                  controller: controller.tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: controller.tabViews.map((element) {
                    var widget = element as Widget;
                    return widget;
                  }).toList(),
                ),
          ),
        ),
      ],
    );
  }

  @override
  dynamic appBarText() {
    return AppStrings.messages.tr;
  }

  messagesSidePanel({Function()? showDialog}) {
    return Container(
      width: 18.w,
      height: double.infinity,
      padding: EdgeInsets.only(
          top: ScreenHelpers.isMobile ? 0 : 50,
          left: ScreenHelpers.isMobile ? 0 : 10,
          right: ScreenHelpers.isMobile ? 0 : 10),
      color: AppColors.pageBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
              child: ExpandedWidgetList.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: controller.iconScreenMap.keys.toList().length,
            itemBuilder: (BuildContext context, int index,
                ExpandedWidgetController ctrl) {
              return _buildListViewTwo(
                context,
                notificationColor: controller.notificationColor[index],
                notificationNumber: controller.notificationNumber[index],
                onTap: (index, int? subIndex, chatroomInfo) {
                  if (controller.tabController!.index != subIndex) {
                    var pageView = controller.tabViews.toList()[subIndex!];
                    if (pageView.runtimeType == MessagesChatHome) {
                      var value = pageView as MessagesChatHome;
                      Get.delete<MessagesChatController>();
                      Get.lazyPut<MessagesChatController>(
                        () => MessagesChatController(
                            privateChatId: value.chatTypeId),
                      );
                    } else if (pageView.runtimeType == MessagesGroupChatHome) {
                      var value = pageView as MessagesGroupChatHome;

                      Get.delete<MessagesGroupChatController>();
                      Get.lazyPut<MessagesGroupChatController>(() =>
                          MessagesGroupChatController(
                              groupChatId: value.groupTypeId,
                              groupName: value.groupName!));
                    }

                    controller.forwardActionToPage(
                        subIndex, controller.tabViews.toList()[subIndex]);
                  }
                },
                showDialog: showDialog,
                index: index,
                ctrl: ctrl,
              );
            },
          )),
          const SizedBox(height: 1.0),
        ],
      ),
    );
  }

  ExpandedWidget _buildListViewTwo(
    BuildContext context, {
    Color? notificationColor,
    required RxInt notificationNumber,
    required Function(int, int?, dynamic chatRoomInfo) onTap,
    required ExpandedWidgetController ctrl,
    required int index,
    Function()? showDialog,
  }) {
    if (index == 5) {
      return ExpandedWidget(
        title: showDialog != null
            ? Container(
                width: 10.5.w,
                margin: const EdgeInsets.only(
                  left: 25.0,
                ),
                child: InkWell(
                  onTap: () {
                    showDialog();
                  },
                  child: Text(
                    String.fromCharCode(Icons.add.codePoint),
                    style: TextStyle(
                      inherit: false,
                      color: AppColors.white,
                      fontSize: 48.0,
                      fontWeight: FontWeight.w900,
                      fontFamily: Icons.add.fontFamily,
                      package: Icons.add.fontPackage,
                    ),
                  ),
                ),
              )
            : const SizedBox(),
        content: Container(),
        controller: ctrl,
      );
    } else {
      final itemSize = Size(12.5.w, 12.5.h);
      const itemLeftMargin = 6.0;
      return ExpandedWidget(
        title: Obx(
<<<<<<< HEAD
          () => controller.messageUIState.value == MessageUIState.ready
=======
          () => controller.messageUIState.value == MessageUIState.READY
>>>>>>> review
              ? SizedBox(
                  width: double.maxFinite,
                  child: Stack(
                    children: [
                      Container(
                          margin: const EdgeInsets.only(left: itemLeftMargin),
                          height: itemSize.height,
                          width: itemSize.width,
                          alignment: Alignment.centerLeft,
                          child: InkWell(
                              onTap: (index == 2 || index == 3 || index == 4)
                                  ? () => onTap(index,
                                      controller.getTabViewIndex(index), 0)
                                  : null,
                              child: controller.messageRiveWidgets()[index])),
                      if (controller.notificationNumber[index].value != 0)
                        Container(
                          width: itemSize.width,
                          height: itemSize.height,
                          margin: const EdgeInsets.only(left: itemLeftMargin),
                          child: controller.counterPositioned(index,
                              controller.notificationNumber[index], itemSize),
                        )
                      else
                        const SizedBox()
                    ],
                  ),
                )
              : SizedBox(
                  width: double.maxFinite,
                  child: Stack(
                    children: [showMenuLoader(context)],
                  ),
                ),
        ),
        content: (index == 2 || index == 3 || index == 4)
            ? Container()
            : Obx(
                () => Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: index == 0
                      ? controller.groupChatRooms
                          .asMap()
                          .entries
                          .map((roomMap) {
                          int groupIndex = roomMap.key;
                          var room = roomMap.value as GroupChat;

                          return messagesSubMenu(
                            iconImage: room.userAvatar,
                            name: room.name,
                            notificationColor:
                                controller.notificationColor[index],
                            isOnline: false,
                            highlightIcon: 'messaging_group_up_highlight',
                            width: itemSize.width,
                            isSelected: controller.selectedIndex.value ==
                                groupIndex + index,
                            onTap: () => onTap(index, groupIndex + index, room),
                            textColor: controller.iconColors[index],
                            chatId: room.chatId,
                            newMessagesCount: room.newMessages,
                          );
                        }).toList()
                      : index == 1
                          ? controller.privateChatRooms
                              .asMap()
                              .entries
                              .map((roomMap) {
                              int chatIndex = roomMap.key;

                              var room = roomMap.value as PrivateChatResponse;
                              int groupIndex = chatIndex +
                                  controller.groupChatRooms.length +
                                  index -
                                  1;

                              return messagesSubMenu(
                                iconImage: room.userAvatar,
                                name: room.userName,
                                chatId: room.chatId,
                                highlightIcon: 'messaging_dm_up_highlight',
                                width: itemSize.width,
                                newMessagesCount: room.newMessages,
                                notificationColor:
                                    controller.notificationColor[index],
                                textColor: controller.iconColors[index],
                                isOnline: false,
                                isSelected: controller.selectedIndex.value ==
                                    groupIndex,
                                onTap: () => onTap(index, groupIndex, room),
                              );
                            }).toList()
                          : <Widget>[],
                ),
              ),
        controller: ctrl,
      );
    }
  }

  Widget messagesSubMenu({
    required String iconImage,
    required String name,
    required Color notificationColor,
    required Color textColor,
    required String chatId,
    required String highlightIcon,
    required double width,
    bool isOnline = false,
    bool isSelected = false,
    dynamic newMessagesCount,
    required Function()? onTap,
  }) {
    if (controller.messageHighlights.isNotEmpty) {
      controller.messageHighlights[chatId]?.value = (isSelected) ? true : false;
    }

    if (newMessagesCount as int > 0) {
      controller.messageCounts[chatId]?.value =
          newMessagesCount.toString().length.toDouble();
    }

    const riveAspect = 174 / 60;
    final riveHeight = ScreenHelpers.isMobile ? 9.25.h : 7.h;
    final riveWidth = riveHeight * riveAspect;
    const rightMargin = 15.0;
    return InkWell(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: ThemeColor.greenColor),
                          borderRadius: const BorderRadius.all(Radius.circular(6))),
                      height: 20,
                      width: 20,
                      margin: const EdgeInsets.only(
                        left: 16.0,
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(6)),
                        child: CachedNetworkImage(
                          imageUrl: iconImage,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    isOnline
                        ? Positioned(
                            left: 28,
                            top: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: ThemeColor.greenColor,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(40),
                                ),
                                border: Border.all(color: const Color(0xffC9E2A3)),
                              ),
                              height: 9,
                              width: 9,
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
                SizedBox(width: ScreenHelpers.isMobile ? 6 : 12),
                Container(
                  alignment: Alignment.centerLeft,
                  width: 11.w,
                  child: Text(
                    name,
                    style: TextStyle(
                      color: textColor,
                      fontSize: ScreenHelpers.isMobile ? 13.5.sp : 14.25.sp,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                )
              ],
            ),
          ),
          Container(
            height: riveHeight,
            width: riveWidth,
            margin: const EdgeInsets.only(right: rightMargin),
            child: rive.RiveAnimation.asset(
              'assets/rive/icons/$highlightIcon.riv',
              onInit: (rive.Artboard artboard) {
                final iconCtrl = rive.StateMachineController.fromArtboard(
                    artboard, controller.stateMachineFromIcon(highlightIcon));
                artboard.addController(iconCtrl!);
                rive.SMIBool messageTrigger =
                    iconCtrl.findInput<bool>('isSelected') as rive.SMIBool;
                messageTrigger.value = false;
                controller.messageHighlights[chatId] = messageTrigger;
                rive.SMINumber messageCounter =
                    iconCtrl.findInput<double>('counter10s') as rive.SMINumber;
                controller.messageCounts[chatId] = messageCounter;
              },
              fit: BoxFit.fitHeight,
            ),
          ),
          // ignore: unrelated_type_equality_checks
          newMessagesCount == 0 || newMessagesCount == ""
              ? Container()
              : Container(
                  height: riveHeight,
                  width: riveWidth,
                  margin: const EdgeInsets.only(right: rightMargin),
                  padding: EdgeInsets.only(
                      top: riveHeight * 0.21,
                      right: riveWidth *
                          ('$newMessagesCount'.length == 1 ? 0.031 : 0.036)),
                  alignment: Alignment.topRight,
                  child: Text(
                    '$newMessagesCount',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: riveHeight * 0.28,
                      fontFamily: "Arial",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget cancelButton(BuildContext context) {
    return SizedBox(
      height: 26,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 25),
            backgroundColor: AppColors.lightGreyColor,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(
            AppStrings.cancel.tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textColorGreyDark.withOpacity(0.8),
              fontSize: 16,
              fontFamily: 'Arial',
            ),
          )),
    );
  }

  showNewAssignmentDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: const EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            elevation: 0,
            content: Material(
              color: Colors.transparent,
              child: Container(
                margin: const EdgeInsets.only(left: 170),
                width: (MediaQuery.of(context).size.width - 170) / 1.2,
                height: MediaQuery.of(context).size.height / 0.5,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(color: ThemeColor.blueColor, width: 2),
                  color: AppColors.purpleBgChatMain,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/svgs/assignments.svg',
                            fit: BoxFit.contain,
                            width: ScreenHelpers.isMobile ? 28 : 33),
                        SizedBox(width: ScreenHelpers.isMobile ? 35 : 45),
                        Text(
                          AppStrings.newAssigment.tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 24,
                            fontFamily: 'Arial',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "For:",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontSize: 15,
                            fontFamily: 'Arial',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(Radius.circular(8)),
                            border: Border.all(
                                color: const Color(0xff726B76), width: 0.5),
                            color: AppColors.colorPrimaryGreen,
                          ),
                          padding:
                              const EdgeInsets.symmetric(vertical: 7, horizontal: 12),
                          child: Text(
                            AppStrings.chooseLearners.tr,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xff726B76),
                              fontSize: 15,
                              fontFamily: 'Arial',
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Checkbox(
                          value: controller.allowDiscussionValue,
                          onChanged: (bool? value) {
                            controller.allowDiscussionValue = value!;
                          },
                        ),
                        Text(
                          AppStrings.allowDiscussion.tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontSize: 15,
                            fontFamily: 'Arial',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          height: 55,
                          width: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(5)),
                              border: Border.all(
                                  color: const Color(0xffCCCCCC), width: 2),
                              color: Colors.white),
                          child: const Center(
                            child: Text(
                              '+',
                              style: TextStyle(
                                  color: Color(0xffCCCCCC), fontSize: 40),
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      AppStrings.dataAssigned.tr,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontFamily: 'Arial',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(6)),
                                          border: Border.all(
                                              color: const Color(0xff70707E),
                                              width: 0.5),
                                          color: Colors.white),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 12),
                                      child: Text(
                                        AppStrings.choose.tr,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xffCCCCCC),
                                          fontSize: 15,
                                          fontFamily: 'Arial',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      AppStrings.dataData.tr,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontFamily: 'Arial',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(6)),
                                          border: Border.all(
                                              color: const Color(0xff70707E),
                                              width: 0.5),
                                          color: Colors.white),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 12),
                                      child: Text(
                                        AppStrings.choose.tr,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xffCCCCCC),
                                          fontSize: 15,
                                          fontFamily: 'Arial',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Text(
                                    AppStrings.title.tr,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontFamily: 'Arial',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: SizedBox(
                                      height: 28,
                                      child: TextFormField(
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              vertical: 0, horizontal: 8),
                                          filled: true,
                                          hintText:
                                              'This is a title. It needs to be stored on the server',
                                          hintStyle: TextStyle(
                                              color: Color(0xffCCCCCC),
                                              fontSize: 12),
                                          fillColor: Colors.white,
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xff70707E),
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xff70707E),
                                              width: 1.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      AppStrings.assignmentDescription.tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 15,
                        fontFamily: 'Arial',
                      ),
                    ),
                    const SizedBox(width: 5),
                    TextFormField(
                      decoration: const InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                        filled: true,
                        hintText:
                            'This is a text inpur box to describe the assignments the kids will hate. This needs to be stored on the server.',
                        hintStyle:
                            TextStyle(color: Color(0xffCCCCCC), fontSize: 11),
                        fillColor: Colors.white,
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xff70707E),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xff70707E),
                            width: 1.0,
                          ),
                        ),
                      ),
<<<<<<< HEAD
                      maxLines: 3,
=======
                      maxLines: 1,
>>>>>>> review
                    ),
                    const Expanded(child: SizedBox()),
                    Center(child: cancelButton(context)),
                  ],
                ),
              ),
            ),
          );
        });
  }

//----------------------------------------------------
  showWhatWouldYouLikeDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: const EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            elevation: 0,
            content: Material(
              color: Colors.transparent,
              child: Container(
                margin: const EdgeInsets.only(left: 170),
                width: (MediaQuery.of(context).size.width - 170) / 1.2,
                height: MediaQuery.of(context).size.height / 0.5,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(color: ThemeColor.blueColor, width: 2),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                child: Column(
                  children: [
                    const Text(
                      "What would you like to do?",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.colorDark,
                        fontSize: 24,
                        fontFamily: 'Arial',
                      ),
                    ),
                    const SizedBox(height: 30),
                    buildDialogButton(
                      context: context,
                      text: AppStrings.createMessage.tr,
                      color: ThemeColor.sortPurpleColor.withOpacity(0.5),
                      ontap: () {},
                    ),
                    const SizedBox(height: 12),
                    Text(
                      AppStrings.or.tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.colorDark,
                        fontSize: 24,
                        fontFamily: 'Arial',
                      ),
                    ),
                    const SizedBox(height: 12),
                    buildDialogButton(
                      context: context,
                      text: AppStrings.inviteFriends.tr,
                      color: ThemeColor.skyBlueLightColor,
                      ontap: () {},
                    ),
                    const Expanded(child: SizedBox()),
                    cancelButton(context),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget showMenuLoader(context) {
    return SizedBox(
      width: double.maxFinite,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 8.0,
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Container(
            margin: const EdgeInsets.only(
              left: 6.0,
            ),
            height: 8.5.h,
            width: 8.5.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.greyShimmer,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDialogButton(
      {required BuildContext context,
      required String text,
      required Color color,
      required Function() ontap}) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      padding: const EdgeInsets.only(left: 20, right: 15, top: 18, bottom: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            flex: 1,
            child: Icon(
              Icons.add,
              color: AppColors.imageBorderColorPurple,
              size: ScreenHelpers.isMobile ? 35 : 45,
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                text,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: ScreenHelpers.isMobile ? 22 : 24,
                  fontFamily: 'Arial',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  //----------------------------

  showWhichTypeDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: const EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            elevation: 0,
            content: Material(
              color: Colors.transparent,
              child: Container(
                margin: const EdgeInsets.only(left: 170),
                width: (MediaQuery.of(context).size.width - 170) / 1.2,
                height: MediaQuery.of(context).size.height / 0.5,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(color: ThemeColor.blueColor, width: 2),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                child: Column(
                  children: [
                    Text(
                      AppStrings.whichType.tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.tableBlackColor,
                        fontSize: 24,
                        fontFamily: 'Arial',
                      ),
                    ),
                    const SizedBox(height: 10),
                    buildDialogPurpleButton(
                      context: context,
                      text: AppStrings.createNewGroup.tr,
                      svgIconName: 'group-messages.svg',
                      ontap: () {},
                    ),
                    const SizedBox(height: 8),
                    buildDialogPurpleButton(
                      context: context,
                      text: AppStrings.newAssigment.tr,
                      svgIconName: 'assignments.svg',
                      ontap: () {},
                    ),
                    const SizedBox(height: 8),
                    buildDialogPurpleButton(
                      context: context,
                      text: AppStrings.newAlert.tr,
                      svgIconName: 'alert_messages.svg',
                      ontap: () {},
                    ),
                    const SizedBox(height: 8),
                    buildDialogPurpleButton(
                      context: context,
                      text: AppStrings.newAnnoucement.tr,
                      svgIconName: 'annoucement.svg',
                      ontap: () {},
                    ),
                    const Expanded(child: SizedBox()),
                    cancelButton(context),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget buildDialogPurpleButton(
      {required BuildContext context,
      required String text,
      required String svgIconName,
      required Function() ontap}) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.purpleBgChatMain,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      padding: const EdgeInsets.only(left: 20, right: 15, top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/svgs/$svgIconName',
              fit: BoxFit.contain, width: ScreenHelpers.isMobile ? 28 : 33),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                text,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: ScreenHelpers.isMobile ? 22 : 24,
                  fontFamily: 'Arial',
                ),
              ),
            ),
          ),
          Icon(
            Icons.add,
            color: Colors.white,
            size: ScreenHelpers.isMobile ? 35 : 45,
          ),
        ],
      ),
    );
  }
  //-----------------------

  showDashboardDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: const EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            elevation: 0,
            content: Material(
              color: Colors.transparent,
              child: Container(
                margin: const EdgeInsets.only(left: 170),
                width: (MediaQuery.of(context).size.width - 170) / 1.2,
                height: MediaQuery.of(context).size.width / 2,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  color: AppColors.purpleBgChatMain,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 55,
                          child: SvgPicture.asset(
                            'assets/svgs/group-messages.svg',
                            fit: BoxFit.contain,
                            width: 33,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 22),
                          child: Text(
                            AppStrings.createNewGroup.tr,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 24,
                              fontFamily: 'Arial',
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 55,
                          child: Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        width: double.infinity,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 50),
                        child: const Text(
                          "Copy functionality in website \nteacher credentials \n blairy/test123",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.lightGreyColor,
                              fontSize: 12,
                              fontFamily: 'Arial',
                              height: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    cancelButton(context),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
