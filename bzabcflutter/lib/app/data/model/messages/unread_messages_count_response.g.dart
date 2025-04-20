// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unread_messages_count_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnreadMessagesResponse _$UnreadMessagesResponseFromJson(
        Map<String, dynamic> json) =>
    UnreadMessagesResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => UnreadMessageResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UnreadMessagesResponseToJson(
        UnreadMessagesResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

UnreadMessageResponse _$UnreadMessageResponseFromJson(
        Map<String, dynamic> json) =>
    UnreadMessageResponse(
      type: json['type'] as String,
      count: json['count'] as int,
      countGroup: json['countGroup'] as int?,
      countPrivate: json['countPrivate'] as int?,
    );

Map<String, dynamic> _$UnreadMessageResponseToJson(
        UnreadMessageResponse instance) =>
    <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
      'countPrivate': instance.countPrivate,
      'countGroup': instance.countGroup,
    };
