import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/messages/message_by_type_response.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessagesAssignmentController extends BaseController {
  final pagingController = PagingController();

  late final MessagesRepository _messagesRepository =
      Get.find(tag: (MessagesRepository).toString());
  late final MessagesRepository _assignmentMessagesRepository =
      Get.find(tag: (MessagesRepository).toString());

  var alertMessages = [].obs;
  Map<int, List<dynamic>> assignmentMessages = {};

  late TextEditingController sendMsgController;
  late FocusNode sendMsgFocusNode;
  var msgErrorText = ''.obs;

  var openedIndexArrow = [].obs;
  Rx<MessageUIState> assignmentMessageState = MessageUIState.loading.obs;

  void inOpenedIndexArrow(newval) {
    if (openedIndexArrow.contains(newval)) {
      openedIndexArrow.remove(newval);
    } else {
      openedIndexArrow.add(newval);
    }
  }

  @override
  void onInit() {
    getAlertMessages();
    super.onInit();

    sendMsgController = TextEditingController();
    sendMsgFocusNode = FocusNode();
  }

  @override
  void onClose() {
    alertMessages.close();
    msgErrorText.close();
    openedIndexArrow.close();
    super.onClose();
  }

   @override
  void onHidden() {
  }

  @override
  void dispose() {
    sendMsgController.dispose();
    sendMsgFocusNode.dispose();
    super.dispose();
  }

  void getAlertMessages() async {
    assignmentMessageState.value = MessageUIState.loading;

    pagingController.isLoadingPage = true;

    var alertService =
        _messagesRepository.getAllEvents(filterType: "assignment");
    callDataService(
      alertService,
      onSuccess: _handleMessagesFetchSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        }
        assignmentMessageState.value = MessageUIState.error;
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleMessagesFetchSuccess(
      BaseResponse<GetMessagesResponse> response) async {
    for (var messageResponse in response.data.data) {
      alertMessages.add(messageResponse);
      getAssignmentsMessages(messageResponse.id);
<<<<<<< HEAD
      assignmentMessageState.value = MessageUIState.ready;
=======
      assignmentMessageState.value = MessageUIState.READY;
>>>>>>> review
    }
  }

  void getAssignmentsMessages(int messageId) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var assignmentService =
        _assignmentMessagesRepository.getAllMessagesInAssignmentByID(messageId);
    callDataService(
      assignmentService,
      onSuccess: (BaseResponse<MessagesByType> response) {
        return _handleAssignmentMessagesFetchSuccess(response, messageId);
      },
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleAssignmentMessagesFetchSuccess(
      BaseResponse<MessagesByType> response, int messageId) async {
    // assignmentMessages[messageId] = [];
    // update();
    for (var i = 0; i < response.data.data.length; i++) {
      assignmentMessages[messageId] = response.data.data;
      update();
    }
  }

  void sendMessage(String message, int eventId) {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var _chatService =
        _messagesRepository.sendNewMessageToTheEvent(message, eventId);

    callDataService(
      _chatService,
      onSuccess: _handleSendChatsFetchSuccess,
      onError: (e) {},
    );

    //getAssignmentsMessages -----------------
    var assignmentService =
        _assignmentMessagesRepository.getAllMessagesInAssignmentByID(eventId);
    callDataService(
      assignmentService,
      onSuccess: (BaseResponse<MessagesByType> response) {
        return _handleAssignmentMessagesFetchSuccess(response, eventId);
      },
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        }
      },
    );
    //getAssignmentsMessages -----------------
    pagingController.isLoadingPage = false;
  }

  void _handleSendChatsFetchSuccess(
      BaseResponse<MessageByTypeResponse> response) async {
    sendMsgController.text = '';
  }
}
