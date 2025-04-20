// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_students_report_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherStudentsReportResponse _$TeacherStudentsReportResponseFromJson(
        Map<String, dynamic> json) =>
    TeacherStudentsReportResponse(
      id: json['id'] as int,
      username: json['username'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
      schoolName: json['schoolName'] as String?,
      avatar: json['avatar'] as String?,
      avatarSmall: json['avatarSmall'] as String?,
      points: json['points'] as int?,
      completed: json['completed'],
      inProgress: json['inProgress'],
      averageGrade: json['averageGrade'],
      gradesCount: json['gradesCount'],
    );

Map<String, dynamic> _$TeacherStudentsReportResponseToJson(
        TeacherStudentsReportResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'name': instance.name,
      'email': instance.email,
      'schoolName': instance.schoolName,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
      'points': instance.points,
      'completed': instance.completed,
      'inProgress': instance.inProgress,
      'averageGrade': instance.averageGrade,
      'gradesCount': instance.gradesCount,
    };
