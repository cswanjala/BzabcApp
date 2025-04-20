// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagesResponse _$MessagesResponseFromJson(Map<String, dynamic> json) =>
    MessagesResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => MessageResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MessagesResponseToJson(MessagesResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

MessageResponse _$MessageResponseFromJson(Map<String, dynamic> json) =>
    MessageResponse(
      id: json['id'] as int,
      userId: json['userId'] as int,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      type: json['type'] as String,
      body: json['body'] as String,
      isPrivate: json['isPrivate'] as bool,
      isMine: json['isMine'] as bool,
      isRead: json['isRead'] as bool,
      recipients: json['recipients'] as String,
      expired: json['expired'] as String,
      created: json['created'] as String,
    );

Map<String, dynamic> _$MessageResponseToJson(MessageResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'user': instance.user,
      'type': instance.type,
      'body': instance.body,
      'isPrivate': instance.isPrivate,
      'isMine': instance.isMine,
      'isRead': instance.isRead,
      'recipients': instance.recipients,
      'expired': instance.expired,
      'created': instance.created,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      phone: json['phone'] as String,
      title: json['title'] as String?,
      name: json['name'] as String,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
      role: json['role'] as String,
      school: json['school'] as String,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'phone': instance.phone,
      'title': instance.title,
      'name': instance.name,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
      'role': instance.role,
      'school': instance.school,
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
