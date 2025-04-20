import 'dart:convert';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class MessagesGroupChatController extends BaseController {
  final pagingController = PagingController();

  final String? groupChatId;
  final String? groupName;

  MessagesGroupChatController({Key? key, this.groupChatId, this.groupName});

  var chats = [].obs;
  var sendingMessage = 0.obs;
  // int id = Get.arguments;
  late TextEditingController sendMsgController;
  late ScrollController scrollController;
  late FocusNode sendMsgFocusNode;
  var msgErrorText = ''.obs;

  var chatGroupName = ''.obs;

  Rx<MessageUIState> groupMessageState = MessageUIState.loading.obs;

  @override
  void onInit() {
    getChats();
    super.onInit();
    ever(pusherCtrl.newMessage, (String event) => newGroupMessage(event));

    chatGroupName.value = groupName.toString();
    sendMsgController = TextEditingController();
    scrollController = ScrollController();
    sendMsgFocusNode = FocusNode();
  }

  @override
  void onHidden() {}

  final MessagesRepository _messagesRepository =
      Get.find(tag: (MessagesRepository).toString());

  void getChats() async {
    groupMessageState.value = MessageUIState.loading;

    if (groupChatId != null) {
      var _chatService =
          _messagesRepository.getAllMessagesInChatByTypeAndID(groupChatId!);

      callDataService(
        _chatService,
        onSuccess: _handleChatsFetchSuccess,
        onError: (e) {
          groupMessageState.value = MessageUIState.error;
        },
      );
    }
  }

  void newGroupMessage(events) {
    var newMessage = jsonDecode(events);
// flutter: {id: 490, userId: 3862, userName: Jonathan Seagul, userAvatar: https://bzabc.s3.ap-southeast-1.amazonaws.com/avatars/16662220317405-sm.jpg, body: Hello again group, isRead: false, isMine: false, created: 2023-05-01 22:50:13, newChat: false, isPrivate: false, chatId: group-16}
    if (newMessage["chatId"] == groupChatId) {
      MessageByType newMessageObject = MessageByType(
        body: newMessage["body"],
        id: newMessage["id"],
        userAvatar: newMessage["userAvatar"],
        userName: newMessage["userName"],
        userId: newMessage["userId"],
        isRead: newMessage["isRead"],
        isMine: newMessage["isMine"],
        created: newMessage["created"],
      );
      chats.add(newMessageObject);
    }
  }

  void _handleChatsFetchSuccess(BaseResponse<MessagesByType> response) async {
    chats.value = [];
    for (var element in response.data.data.reversed) {
      chats.add(element);
    }
<<<<<<< HEAD
    groupMessageState.value = MessageUIState.ready;
=======
    groupMessageState.value = MessageUIState.READY;
>>>>>>> review
  }

  void sendMessage(String message, String msgType) {
    if (!pagingController.canLoadNextPage()) return;

    //display message before server call
    sendMsgController.text = '';
    //debugPrint(message);
    //chats.add(message);
    //message displayed

    pagingController.isLoadingPage = true;
    sendingMessage.value++;
    if (groupChatId != null) {
      var _chatService = _messagesRepository.sendNewMessageToTheChat(
          groupChatId!, message, msgType);

      callDataService(
        _chatService,
        onSuccess: _handleSendChatsFetchSuccess,
<<<<<<< HEAD
        //
=======
        // : handle error
>>>>>>> review
        onError: (e) {
          sendingMessage.value--;
        },
      );
    }

    //getchats -------------
    // var _chatService =
    //     _messagesRepository.getAllMessagesInChatByTypeAndID(groupChatId!);

    // callDataService(
    //   _chatService,
    //   onSuccess: _handleChatsFetchSuccess,
    //   onError: (e) {},
    // );
    //getchats -------------

    pagingController.isLoadingPage = false;
  }

  void _handleSendChatsFetchSuccess(
      BaseResponse<MessageByType> response) async {
    sendMsgController.text = '';
    chats.add(response.data);
    sendingMessage.value--;
  }

  @override
  void onClose() {
    //chats.close();
    msgErrorText.close();
    chatGroupName.close();
    super.onClose();
  }

  @override
  void dispose() {
    sendMsgController.dispose();
    sendMsgFocusNode.dispose();
    scrollController.dispose();
    super.dispose();
  }
}
