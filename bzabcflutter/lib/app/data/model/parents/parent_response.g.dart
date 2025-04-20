// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentResponse _$ParentResponseFromJson(Map<String, dynamic> json) =>
    ParentResponse(
      id: json['id'] as int,
      username: json['username'] as String?,
      name: json['name'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      title: json['title'] as String?,
      gender: json['gender'] as String,
      birthday: json['birthday'] as String?,
      country: json['country'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      active: json['active'] as int,
      avatar: json['avatar'] as String?,
      avatarSmall: json['avatarSmall'] as String?,
      students: json['students'] as int?,
    );

Map<String, dynamic> _$ParentResponseToJson(ParentResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'title': instance.title,
      'gender': instance.gender,
      'birthday': instance.birthday,
      'country': instance.country,
      'phoneNumber': instance.phoneNumber,
      'active': instance.active,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
      'students': instance.students,
    };
