// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_student_statics_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsStudentStaticsResponse _$ReportsStudentStaticsResponseFromJson(
        Map<String, dynamic> json) =>
    ReportsStudentStaticsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => StudentStatics.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReportsStudentStaticsResponseToJson(
        ReportsStudentStaticsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

StudentStatics _$StudentStaticsFromJson(Map<String, dynamic> json) =>
    StudentStatics(
      id: json['id'] as int,
      username: json['username'] as String,
      name: json['name'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      avatar: json['avatar'] as String,
      avatarSmall: json['avatarSmall'] as String,
      schoolName: json['schoolName'] as String,
      passRate: (json['passRate'] as num).toDouble(),
      completed: (json['completed'] as num).toDouble(),
      inProgress: (json['inProgress'] as num).toDouble(),
      averageGrade: (json['averageGrade'] as num).toDouble(),
      gradesCount: json['gradesCount'] as int,
    );

Map<String, dynamic> _$StudentStaticsToJson(StudentStatics instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
      'schoolName': instance.schoolName,
      'passRate': instance.passRate,
      'completed': instance.completed,
      'inProgress': instance.inProgress,
      'averageGrade': instance.averageGrade,
      'gradesCount': instance.gradesCount,
    };
