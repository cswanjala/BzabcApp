// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_messages_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMessagesResponse _$GetMessagesResponseFromJson(Map<String, dynamic> json) =>
    GetMessagesResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => GetMessageResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetMessagesResponseToJson(
        GetMessagesResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

GetMessageResponse _$GetMessageResponseFromJson(Map<String, dynamic> json) =>
    GetMessageResponse(
      id: json['id'] as int,
      userId: json['userId'] as int,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      type: json['type'] as String,
      title: json['title'] as String?,
      body: json['body'] as String,
      isPrivate: json['isPrivate'] as bool?,
      isMine: json['isMine'] as dynamic,
      isRead: json['isRead'] as dynamic,
      recipients: json['recipients'] as String,
      allowDiscussion: json['allowDiscussion'] as bool? ?? false,
      assigned: json['assigned'] as String?,
      expired: json['expired'] as String?,
      created: json['created'] as String,
    );

Map<String, dynamic> _$GetMessageResponseToJson(GetMessageResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'user': instance.user,
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'isPrivate': instance.isPrivate,
      'isMine': instance.isMine,
      'isRead': instance.isRead,
      'allowDiscussion': instance.allowDiscussion,
      'recipients': instance.recipients,
      'assigned': instance.assigned,
      'expired': instance.expired,
      'created': instance.created,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      phone: json['phone'] as String?,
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
