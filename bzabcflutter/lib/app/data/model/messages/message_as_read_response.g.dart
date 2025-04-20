// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_as_read_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkMessagesReadResponse _$MarkMessagesReadResponseFromJson(
        Map<String, dynamic> json) =>
    MarkMessagesReadResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              MarkMessageReadResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MarkMessagesReadResponseToJson(
        MarkMessagesReadResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

MarkMessageReadResponse _$MarkMessageReadResponseFromJson(
        Map<String, dynamic> json) =>
    MarkMessageReadResponse(
      type: json['type'] as String,
      count: json['count'] as int,
    );

Map<String, dynamic> _$MarkMessageReadResponseToJson(
        MarkMessageReadResponse instance) =>
    <String, dynamic>{
      'type': instance.type,
      'count': instance.count,
    };
