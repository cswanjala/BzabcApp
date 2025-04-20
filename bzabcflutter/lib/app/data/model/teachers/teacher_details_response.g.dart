// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherDetailsResponse _$TeacherDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    TeacherDetailsResponse(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      phone: json['phone'] as String,
      title: json['title'] as String?,
      name: json['name'] as String,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
    );

Map<String, dynamic> _$TeacherDetailsResponseToJson(
        TeacherDetailsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'phone': instance.phone,
      'title': instance.title,
      'name': instance.name,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
    };
