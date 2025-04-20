import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/history/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/messages/message_by_type_response.dart';
import 'package:bzabcflutter/app/data/model/messages/private_chat_response.dart';
import 'package:bzabcflutter/app/data/model/messages/group_chats_response.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/data/model/messages/update_message_response.dart';
import 'package:bzabcflutter/app/data/model/messages/unread_messages_count_response.dart';
import 'package:bzabcflutter/app/data/model/messages/message_as_read_response.dart';
import 'package:bzabcflutter/app/data/model/messages/recipients_group_response.dart';
import 'package:bzabcflutter/app/data/model/messages/recipients_groups_response.dart';

abstract class MessagesRepository {
  Future<BaseResponse<GetMessagesResponse>> getAllMessages(
      {String? filterType});

  Future<BaseResponse<GetMessagesResponse>> getAllEvents({String? filterType});
  Future<BaseResponse<PrivateChatsResponse>> getPrivateChats();
  Future<BaseResponse<GroupChatsResponse>> getAllGroupMessages();
  Future<BaseResponse<MessagesByType>> getAllMessagesInChatByTypeAndID(
      String typeId);
  Future<BaseResponse<MessageByType>> sendNewMessageToTheChat(
      String chatId, String message, String type);
  Future<BaseResponse<MessageByTypeResponse>> sendNewMessageToTheEvent(
      String message, int eventId);
  Future<BaseResponse<StudentHistoryResponse>> sendNewMaintenanceMessage(
      String type, String message, int group, String expired);
  Future<BaseResponse<UpdateMessageResponse>> updateMessages(
      String message, String expired);
  Future<BaseResponse<GetMessageResponse>> getMessage(int id);
  Future<BaseResponse<StudentHistoryResponse>> deleteMessageById(int id);
  Future<BaseResponse<UnreadMessagesResponse>> getCountOfUnreadMessages();
  Future<BaseResponse<MarkMessagesReadResponse>> markMessageAsRead(
      int ids0, int ids1);
  Future<BaseResponse<RecipientsGroupsResponse>> getRecipientsGroups();
  Future<BaseResponse<recipientsGroupResponse>> getRecipientsGroupById(int id);
  Future<BaseResponse<StudentHistoryResponse>> createRecipientsGroups(
      String name, String recipients, List<int> ids, List<String> roles);
  Future<BaseResponse<StudentHistoryResponse>> updateRecipientsGroups(
      String name, String recipients, List<int> ids, List<String> roles);
  Future<BaseResponse<StudentHistoryResponse>> deleteRecipientsGroups();
  Future<dynamic> createNewAssignment(bool allowDiscussion, String assigned,
      String expired, int group, String message, String title, String type);

  Future<BaseResponse<MessagesByType>> getAllMessagesInAssignmentByID(
      int messageId);

  // Future<BaseResponse<PrivateChatsResponse>> getAssignments();
  // Future<BaseResponse<PrivateChatsResponse>> getAnnouncements();
  // messages/event
}
