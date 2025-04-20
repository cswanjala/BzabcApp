// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_by_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagesByType _$MessagesByTypeFromJson(Map<String, dynamic> json) =>
    MessagesByType(
      data: (json['data'] as List<dynamic>)
          .map((e) => MessageByType.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MessagesByTypeToJson(MessagesByType instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

MessageByType _$MessageByTypeFromJson(Map<String, dynamic> json) =>
    MessageByType(
      id: json['id'] as int,
      userId: json['userId'] as int,
      userName: json['userName'] as String,
      userAvatar: json['userAvatar'] as String,
      body: json['body'] as String,
      isRead: json['isRead'] as bool,
      isMine: json['isMine'] as bool,
      created: json['created'] as String,
    );

Map<String, dynamic> _$MessageByTypeToJson(MessageByType instance) =>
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
