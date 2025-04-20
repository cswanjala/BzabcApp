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

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class MessageRemoteDataSourceImpl extends BaseRemoteSource
    implements MessageRemoteDataSource {
  @override
  Future<BaseResponse<StudentHistoryResponse>> createRecipientsGroups(
      String name, String recipients, List<int> ids, List<String> roles) {
    var endpoint = "${DioProvider.baseUrl}/message-groups";
    var dioCall = dioClient.post(endpoint, data: {
      "name": name,
      "recipients": recipients,
      "ids": ids.toString(),
      "roles": roles,
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> deleteMessageById(int id) {
    var endpoint = "${DioProvider.baseUrl}/messages/delete/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> deleteRecipientsGroups() {
    var endpoint = "${DioProvider.baseUrl}/message-groups/";
    var dioCall = dioClient.delete(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<GroupChatsResponse>> getAllGroupMessages() {
    var endpoint = "${DioProvider.baseUrl}/messages/group-chats";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<GroupChatsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<GetMessagesResponse>> getAllMessages(
      {String? filterType = ""}) {
    var endpoint = "${DioProvider.baseUrl}/messages/all";
    var dioCall = dioClient.get(
      endpoint,
      queryParameters: {
        "filter[type]": filterType,
      },
    );

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<GetMessagesResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<GetMessagesResponse>> getAllEvents(
      {String? filterType = ""}) {
    var endpoint = "${DioProvider.baseUrl}/events/all";
    var dioCall = dioClient.get(
      endpoint,
      queryParameters: {
        "filter[type]": filterType,
      },
    );

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<GetMessagesResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<MessagesByType>> getAllMessagesInChatByTypeAndID(
      String typeId) {
    var endpoint = "${DioProvider.baseUrl}/messages/chat/$typeId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<MessagesByType>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UnreadMessagesResponse>> getCountOfUnreadMessages() {
    var endpoint = "${DioProvider.baseUrl}/messages/unread";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UnreadMessagesResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<GetMessageResponse>> getMessage(int id) {
    var endpoint = "${DioProvider.baseUrl}/messages/view/$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<GetMessageResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<PrivateChatsResponse>> getPrivateChats() {
    var endpoint = "${DioProvider.baseUrl}/messages/private-chats";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<PrivateChatsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<recipientsGroupResponse>> getRecipientsGroupById(int id) {
    var endpoint = "${DioProvider.baseUrl}/message-$id";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<recipientsGroupResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<RecipientsGroupsResponse>> getRecipientsGroups() {
    var endpoint = "${DioProvider.baseUrl}/message-groups";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<RecipientsGroupsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<MarkMessagesReadResponse>> markMessageAsRead(
      int ids0, int ids1) {
    var endpoint = "${DioProvider.baseUrl}/messages/read";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<MarkMessagesReadResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> sendNewMaintenanceMessage(
      String type, String message, int group, String expired) {
    var endpoint = "${DioProvider.baseUrl}/messages/send";
    var dioCall = dioClient.put(endpoint, data: {
      "type": type,
      "message": message,
      group: group,
      expired: expired
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<MessageByType>> sendNewMessageToTheChat(
      String chatId, String message, String type) {
    var endpoint = "${DioProvider.baseUrl}/messages/send-chat-message";
    var dioCall = dioClient.post(endpoint, data: {
      "chatId": chatId,
      "message": message,
      "type": type,
    });
    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<MessageByType>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<MessageByTypeResponse>> sendNewMessageToTheEvent(
      String message, int eventId) {
    var endpoint = "${DioProvider.baseUrl}/messages/send-event-message";
    var dioCall = dioClient.post(endpoint, data: {
      "message": message,
      "eventId": eventId,
    });
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<MessageByTypeResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UpdateMessageResponse>> updateMessages(
      String message, String expired) {
    var endpoint = "${DioProvider.baseUrl}/messages/update/";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UpdateMessageResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<StudentHistoryResponse>> updateRecipientsGroups(
      String name, String recipients, List<int> ids, List<String> roles) {
    var endpoint = "${DioProvider.baseUrl}/message-groups/";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future createNewAssignment(bool allowDiscussion, String assigned,
      String expired, int group, String message, String title, String type) {
    var endpoint = "${DioProvider.baseUrl}/events/send";
    var dioCall = dioClient.post(endpoint, data: {
      "group": group,
      "title": title,
      "message": message,
      "expired": expired,
      "allowDiscussion": allowDiscussion,
      "type": type
    });
    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StudentHistoryResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<MessagesByType>> getAllMessagesInAssignmentByID(
      int messageId) {
    var endpoint = "${DioProvider.baseUrl}/messages/event/$messageId";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<MessagesByType>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

<<<<<<< HEAD
=======
  // @override
  // Future<BaseResponse<StudentHistoryResponse>> deleteMessageById(int id) {
  //   var endpoint = "${DioProvider.baseUrl}messages/delete/{id}";
  //   var dioCall = dioClient.get(endpoint);
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> deleteRecipientsGroups() {
  //  var endpoint = "${DioProvider.baseUrl}/user";
  //   var dioCall = dioClient.get(endpoint);
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getAllGroupMessages() {
  //   var endpoint = "${DioProvider.baseUrl}messages/group-chats";
  //   var dioCall = dioClient.get(endpoint);

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getAllMessages() {
  //   var endpoint = "${DioProvider.baseUrl}messages/all";
  //   var dioCall = dioClient.get(endpoint);

  //   try {
  //     return callApiWithErrorParser(dioCall).then((response) {
  //       print(response.data);
  //       return BaseResponse<StudentHistoryResponse>.fromJson(response.data);
  //     });
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getAllMessagesInChatByTypeAndID(
  //     String type, int id) {
  //   var endpoint = "${DioProvider.baseUrl}messages/chat/${type}-${id}";
  //   var dioCall = dioClient.get(endpoint);

  //   try {
  //     return callApiWithErrorParser(dioCall).then((response) {
  //       print(response.data);
  //       return BaseResponse<StudentHistoryResponse>.fromJson(response.data);
  //     });
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getCountOfUnreadMessages(
  //     String chatId, String messages) {
  //        var endpoint = "${DioProvider.baseUrl}messages/unread";
  //   var dioCall = dioClient.get(endpoint);

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getMessage(int id) {
  //  var endpoint = "${DioProvider.baseUrl}messages/view/202";
  //   var dioCall = dioClient.get(endpoint);

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getNumberOfOnlineStudents() {
  //   // : implement getNumberOfOnlineStudents
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getPrivateChats() {
  //   var endpoint = "${DioProvider.baseUrl}messages/private-chats";
  //   var dioCall = dioClient.get(endpoint);

  //   try {
  //     return callApiWithErrorParser(dioCall).then((response) =>
  //         BaseResponse<StudentHistoryResponse>.fromJson(response.data));
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getRecipientsGroupById(int id) {
  //    var endpoint = "${DioProvider.baseUrl}message-groups/12";
  //   var dioCall = dioClient.get(endpoint);

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getRecipientsGroups() {
  //    var endpoint = "${DioProvider.baseUrl}message-groups";
  //   var dioCall = dioClient.get(endpoint);
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getSchoolClassrooms() {
  //   // : implement getSchoolClassrooms
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getSchoolDetails(int schoolId) {
  //   // : implement getSchoolDetails
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getSchoolHomerooms() {
  //   // : implement getSchoolHomerooms
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getSchoolStudents() {
  //   // : implement getSchoolStudents
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getSchoolTeachers() {
  //   // : implement getSchoolTeachers
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> getSchoolsList() {
  //   // : implement getSchoolsList
  //   throw UnimplementedError();
  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> markMessageAsRead(
  //     int ids0, int ids1) {
  //       var endpoint = "${DioProvider.baseUrl}messages/read";
  //   var dioCall = dioClient.get(endpoint);

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> sendNewMaintenanceMessage(
  //     String type, String message, int group, String expired) {
  //       // : implement markMessageAsRead
  //   throw UnimplementedError();

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> updateMessages(
  //     String message, String expired) {
  //       var endpoint = "${DioProvider.baseUrl}messages/update/204";
  //   var dioCall = dioClient.get(endpoint);

  // }

  // @override
  // Future<BaseResponse<StudentHistoryResponse>> updateRecipientsGroups(
  //     String name, String recipients, List<int> ids, List<String> roles) {
  //   // : implement updateRecipientsGroups
  //   throw UnimplementedError();
  // }
>>>>>>> review
}
