// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipients_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

recipientsGroupResponse _$recipientsGroupResponseFromJson(
        Map<String, dynamic> json) =>
    recipientsGroupResponse(
      id: json['id'] as int,
      userId: json['userId'] as int,
      name: json['name'] as String,
      recipients: json['recipients'] as String,
      recipientIds: (json['recipientIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
      created: json['created'] as String,
    );

Map<String, dynamic> _$recipientsGroupResponseToJson(
        recipientsGroupResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'recipients': instance.recipients,
      'recipientIds': instance.recipientIds,
      'roles': instance.roles,
      'created': instance.created,
    };
