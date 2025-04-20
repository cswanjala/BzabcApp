// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateMessageResponse _$UpdateMessageResponseFromJson(
        Map<String, dynamic> json) =>
    UpdateMessageResponse(
      id: json['id'] as int,
      userId: json['userId'] as int,
      userName: json['userName'] as String,
      userAvatar: json['userAvatar'] as String,
      body: json['body'] as String,
      isRead: json['isRead'] as bool,
      isMine: json['isMine'] as bool,
      created: json['created'] as String,
    );

Map<String, dynamic> _$UpdateMessageResponseToJson(
        UpdateMessageResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userName': instance.userName,
      'userAvatar': instance.userAvatar,
      'body': instance.body,
      'isRead': instance.isRead,
      'isMine': instance.isMine,
      'created': instance.created,
    };
