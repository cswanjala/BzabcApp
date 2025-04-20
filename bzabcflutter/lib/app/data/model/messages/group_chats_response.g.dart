// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_chats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GroupChatsResponse _$GroupChatsResponseFromJson(Map<String, dynamic> json) =>
    GroupChatsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => GroupChat.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GroupChatsResponseToJson(GroupChatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

GroupChat _$GroupChatFromJson(Map<String, dynamic> json) => GroupChat(
      id: json['id'] as int,
      userId: json['userId'] as int,
      chatId: json['chatId'] as String,
      userName: json['userName'] as String,
      userAvatar: json['userAvatar'] as String,
      name: json['name'] as String,
      newMessages: json['newMessages'],
      isMine: json['isMine'] as bool,
      lastActivity: json['lastActivity'] as String,
      created: json['created'] as String,
      disabledByOwner: json['disabledByOwner'] as bool,
      disabledByRecipient: json['disabledByRecipient'] as bool,
    );

Map<String, dynamic> _$GroupChatToJson(GroupChat instance) => <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'chatId': instance.chatId,
      'userName': instance.userName,
      'userAvatar': instance.userAvatar,
      'name': instance.name,
      'newMessages': instance.newMessages,
      'isMine': instance.isMine,
      'lastActivity': instance.lastActivity,
      'created': instance.created,
      'disabledByOwner': instance.disabledByOwner,
      'disabledByRecipient': instance.disabledByRecipient,
    };
