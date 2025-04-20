import 'dart:convert';

import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessagesChatController extends BaseController {
  final String? privateChatId;

  MessagesChatController({Key? key, this.privateChatId});

  Rx<MessageUIState> privateMessageState = MessageUIState.loading.obs;

  final pagingController = PagingController();
  var sendingMessage = 0.obs;
  var chats = [].obs;
  // int id = Get.arguments;

  final MessagesRepository _messagesRepository =
      Get.find(tag: (MessagesRepository).toString());

  late TextEditingController sendMsgController;
  late FocusNode sendMsgFocusNode;
  var msgErrorText = ''.obs;

  @override
  void onInit() {
    getChats();
    super.onInit();
    ever(pusherCtrl.newMessage, (String event) => newChat(event));
    ever(pusherCtrl.deleteMessage, (String event) => deleteChat(event));
    sendMsgController = TextEditingController();
    sendMsgFocusNode = FocusNode();
  }

  @override
  void onHidden() {}

  void newChat(events) {
    var newMessage = jsonDecode(events);
    if (newMessage["chatId"] == privateChatId) {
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

  void deleteChat(events) {
    var deleteMessage = jsonDecode(events);
    if (deleteMessage["chatId"] == privateChatId) {
      int index = chats.indexWhere((chat) => chat.id == deleteMessage["id"]);
      chats.removeAt(index);
    }
  }

  @override
  void dispose() {
    sendMsgController.dispose();
    sendMsgFocusNode.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    //chats.close();
    msgErrorText.close();
    super.onClose();
  }

  void getChats() async {
    privateMessageState.value = MessageUIState.loading;

    if (privateChatId != null) {
      var _chatService =
          _messagesRepository.getAllMessagesInChatByTypeAndID(privateChatId!);

      callDataService(
        _chatService,
        onSuccess: _handleChatsFetchSuccess,
        onError: (e) {
          privateMessageState.value = MessageUIState.error;
        },
      );
    }

    pagingController.isLoadingPage = false;
  }

  void _handleChatsFetchSuccess(BaseResponse<MessagesByType> response) async {
    chats.value = [];
    for (var element in response.data.data.reversed) {
      chats.add(element);
    }
<<<<<<< HEAD
    privateMessageState.value = MessageUIState.ready;
=======
    privateMessageState.value = MessageUIState.READY;
>>>>>>> review
  }

  void sendMessage(String message, String msgType) {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;
    sendingMessage.value++;
    if (privateChatId != null) {
      var _chatService = _messagesRepository.sendNewMessageToTheChat(
          privateChatId!, message, msgType);

      callDataService(
        _chatService,
        onSuccess: _handleSendChatsFetchSuccess,
        onError: (e) {
          sendingMessage.value--;
        },
      );
    }

    // getchats--------
    // var _chatService =
    //     _messagesRepository.getAllMessagesInChatByTypeAndID(privateChatId!);

    // callDataService(
    //   _chatService,
    //   onSuccess: _handleChatsFetchSuccess,
    //   onError: (e) {},
    // );
    // getchats--------
    pagingController.isLoadingPage = false;
  }

  void _handleSendChatsFetchSuccess(
      BaseResponse<MessageByType> response) async {
    sendMsgController.text = '';
    chats.add(response.data);
    sendingMessage.value--;
  }
}
