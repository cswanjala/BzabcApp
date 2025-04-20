// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homerooms_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeroomsResponse _$HomeroomsResponseFromJson(Map<String, dynamic> json) =>
    HomeroomsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => HomeroomResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HomeroomsResponseToJson(HomeroomsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

HomeroomResponse _$HomeroomResponseFromJson(Map<String, dynamic> json) =>
    HomeroomResponse(
      id: json['id'] as int,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      name: json['name'] as String,
      enrollmentStartDate: json['enrollmentStartDate'] as String,
      enrollmentEndDate: json['enrollmentEndDate'] as String,
      schoolId: json['schoolId'] as int,
      teacherId: json['teacherId'] as int?,
      school: School.fromJson(json['school'] as Map<String, dynamic>),
      teacher: Teacher.fromJson(json['teacher'] as Map<String, dynamic>),
      studentsCount: json['studentsCount'] as int,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
    );

Map<String, dynamic> _$HomeroomResponseToJson(HomeroomResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'name': instance.name,
      'enrollmentStartDate': instance.enrollmentStartDate,
      'enrollmentEndDate': instance.enrollmentEndDate,
      'schoolId': instance.schoolId,
      'teacherId': instance.teacherId,
      'school': instance.school,
      'teacher': instance.teacher,
      'studentsCount': instance.studentsCount,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
    };

School _$SchoolFromJson(Map<String, dynamic> json) => School(
      schId: json['schId'] as int,
      schName: json['schName'] as String,
      schCode: json['schCode'] as String,
    );

Map<String, dynamic> _$SchoolToJson(School instance) => <String, dynamic>{
      'schId': instance.schId,
      'schName': instance.schName,
      'schCode': instance.schCode,
    };

Teacher _$TeacherFromJson(Map<String, dynamic> json) => Teacher(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      phone: json['phone'] as String,
      title: json['title'] as String?,
      name: json['name'] as String,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
    );

Map<String, dynamic> _$TeacherToJson(Teacher instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'phone': instance.phone,
      'title': instance.title,
      'name': instance.name,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
    };
