// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipients_groups_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecipientsGroupsResponse _$RecipientsGroupsResponseFromJson(
        Map<String, dynamic> json) =>
    RecipientsGroupsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              RecipientsGroupResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecipientsGroupsResponseToJson(
        RecipientsGroupsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

RecipientsGroupResponse _$RecipientsGroupResponseFromJson(
        Map<String, dynamic> json) =>
    RecipientsGroupResponse(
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

Map<String, dynamic> _$RecipientsGroupResponseToJson(
        RecipientsGroupResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'recipients': instance.recipients,
      'recipientIds': instance.recipientIds,
      'roles': instance.roles,
      'created': instance.created,
    };

Meta _$MetaFromJson(Map<String, dynamic> json) => Meta(
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MetaToJson(Meta instance) => <String, dynamic>{
      'pagination': instance.pagination,
    };

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
      page: json['page'] as int,
      perPage: json['perPage'] as int,
      total: json['total'] as int,
      totalPages: json['totalPages'] as int,
    );

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'page': instance.page,
      'perPage': instance.perPage,
      'total': instance.total,
      'totalPages': instance.totalPages,
    };
