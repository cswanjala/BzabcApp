// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentInfoResponse _$StudentInfoResponseFromJson(Map<String, dynamic> json) =>
    StudentInfoResponse(
      id: json['id'] as int,
      username: json['username'] as String,
      name: json['name'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String?,
      title: json['title'] as String?,
      gender: json['gender'] as String,
      birthday: json['birthday'] as String?,
      country: json['country'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      active: json['active'] as int,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
      ownerId: json['ownerId'] as int,
      schoolId: json['schoolId'] as int,
      schoolName: json['schoolName'] as String,
      homeroomId: json['homeroomId'] as int?,
      homeroomName: json['homeroomName'] as String?,
      parent: Parent.fromJson(json['parent'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StudentInfoResponseToJson(
        StudentInfoResponse instance) =>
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
      'ownerId': instance.ownerId,
      'schoolId': instance.schoolId,
      'schoolName': instance.schoolName,
      'homeroomId': instance.homeroomId,
      'homeroomName': instance.homeroomName,
      'parent': instance.parent,
    };

Parent _$ParentFromJson(Map<String, dynamic> json) => Parent(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String? ?? '',
      phone: json['phone'] as String?,
      title: json['title'] as String?,
      name: json['name'] as String,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
    );

Map<String, dynamic> _$ParentToJson(Parent instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'phone': instance.phone,
      'title': instance.title,
      'name': instance.name,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
    };
