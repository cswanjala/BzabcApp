import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/messages/message_by_type_response.dart';
import 'package:bzabcflutter/app/data/model/messages/update_message_response.dart';
import 'package:bzabcflutter/app/data/model/messages/unread_messages_count_response.dart';
import 'package:bzabcflutter/app/data/model/messages/recipients_groups_response.dart';
import 'package:bzabcflutter/app/data/model/messages/recipients_group_response.dart';
import 'package:bzabcflutter/app/data/model/messages/private_chat_response.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/data/model/messages/message_as_read_response.dart';
import 'package:bzabcflutter/app/data/model/messages/group_chats_response.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/remote/message_remote_data_source/message_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:get/get.dart';

class MessagesRepositoryImpl implements MessagesRepository {
  final MessageRemoteDataSource _messageRemoteSource =
      Get.find(tag: (MessageRemoteDataSource).toString());

  @override
  Future<BaseResponse<StudentHistoryResponse>> createRecipientsGroups(
      String name, String recipients, List<int> ids, List<String> roles) {
    return _messageRemoteSource.createRecipientsGroups(
        name, recipients, ids, roles);
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> deleteMessageById(int id) {
    return _messageRemoteSource.deleteMessageById(id);
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> deleteRecipientsGroups() {
    return _messageRemoteSource.deleteRecipientsGroups();
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> sendNewMaintenanceMessage(
      String type, String message, int group, String expired) {
    return _messageRemoteSource.sendNewMaintenanceMessage(
        type, message, group, expired);
  }

  @override
  Future<BaseResponse<MessageByType>> sendNewMessageToTheChat(
      String chatId, String message, String type) {
    return _messageRemoteSource.sendNewMessageToTheChat(chatId, message, type);
  }

  @override
  Future<BaseResponse<MessageByTypeResponse>> sendNewMessageToTheEvent(
      String message, int eventId) {
    return _messageRemoteSource.sendNewMessageToTheEvent(message, eventId);
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> updateRecipientsGroups(
      String name, String recipients, List<int> ids, List<String> roles) {
    return _messageRemoteSource.updateRecipientsGroups(
        name, recipients, ids, roles);
  }

  @override
  Future<BaseResponse<GroupChatsResponse>> getAllGroupMessages() {
    return _messageRemoteSource.getAllGroupMessages();
  }

  @override
  Future<BaseResponse<GetMessagesResponse>> getAllMessages(
      {String? filterType}) {
    return _messageRemoteSource.getAllMessages(filterType: filterType);
  }

  @override
  Future<BaseResponse<GetMessagesResponse>> getAllEvents({String? filterType}) {
    return _messageRemoteSource.getAllEvents(filterType: filterType);
  }

  @override
  Future<BaseResponse<MessagesByType>> getAllMessagesInChatByTypeAndID(
      String typeId) {
    return _messageRemoteSource.getAllMessagesInChatByTypeAndID(typeId);
  }

  @override
  Future<BaseResponse<UnreadMessagesResponse>> getCountOfUnreadMessages() {
    return _messageRemoteSource.getCountOfUnreadMessages();
  }

  @override
  Future<BaseResponse<GetMessageResponse>> getMessage(int id) {
    return _messageRemoteSource.getMessage(id);
  }

  @override
  Future<BaseResponse<PrivateChatsResponse>> getPrivateChats() {
    return _messageRemoteSource.getPrivateChats();
  }

  @override
  Future<BaseResponse<recipientsGroupResponse>> getRecipientsGroupById(int id) {
    return _messageRemoteSource.getRecipientsGroupById(id);
  }

  @override
  Future<BaseResponse<RecipientsGroupsResponse>> getRecipientsGroups() {
    return _messageRemoteSource.getRecipientsGroups();
  }

  @override
  Future<BaseResponse<MarkMessagesReadResponse>> markMessageAsRead(
      int ids0, int ids1) {
    return _messageRemoteSource.markMessageAsRead(ids0, ids1);
  }

  @override
  Future<BaseResponse<UpdateMessageResponse>> updateMessages(
      String message, String expired) {
    return _messageRemoteSource.updateMessages(message, expired);
  }

  @override
  Future<dynamic> createNewAssignment(bool allowDiscussion, String assigned,
      String expired, int group, String message, String title, String type) {
    return _messageRemoteSource.createNewAssignment(
        allowDiscussion, assigned, expired, group, message, title, type);
  }

  @override
  Future<BaseResponse<MessagesByType>> getAllMessagesInAssignmentByID(
      int messageId) {
    return _messageRemoteSource.getAllMessagesInAssignmentByID(messageId);
  }
}
