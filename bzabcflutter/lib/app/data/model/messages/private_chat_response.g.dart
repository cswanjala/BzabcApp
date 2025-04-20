// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'private_chat_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivateChatsResponse _$PrivateChatsResponseFromJson(
        Map<String, dynamic> json) =>
    PrivateChatsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => PrivateChatResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PrivateChatsResponseToJson(
        PrivateChatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

PrivateChatResponse _$PrivateChatResponseFromJson(Map<String, dynamic> json) =>
    PrivateChatResponse(
      id: json['id'] as int,
      userId: json['userId'] as int,
      userName: json['userName'] as String,
      userAvatar: json['userAvatar'] as String,
      userRole: json['userRole'] as String,
      isPrivate: json['isPrivate'] as int,
      chatId: json['chatId'] as String,
      newMessages: json['newMessages'],
      lastActivity: json['lastActivity'] as String,
      students: (json['students'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      disabledByOwner: json['disabledByOwner'] as bool,
      disabledByRecipient: json['disabledByRecipient'] as bool,
    );

Map<String, dynamic> _$PrivateChatResponseToJson(
        PrivateChatResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userName': instance.userName,
      'userAvatar': instance.userAvatar,
      'userRole': instance.userRole,
      'isPrivate': instance.isPrivate,
      'chatId': instance.chatId,
      'newMessages': instance.newMessages,
      'lastActivity': instance.lastActivity,
      'students': instance.students,
      'disabledByOwner': instance.disabledByOwner,
      'disabledByRecipient': instance.disabledByRecipient,
    };
