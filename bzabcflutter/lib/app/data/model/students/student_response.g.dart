// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentResponse _$StudentResponseFromJson(Map<String, dynamic> json) =>
    StudentResponse(
      id: json['id'] as int,
      username: json['username'] as String,
      name: json['name'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      gender: json['gender'] as String?,
      birthday: json['birthday'] as String?,
      country: json['country'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      active: json['active'] as int,
      avatar: json['avatar'] as String?,
      avatarSmall: json['avatarSmall'] as String?,
      ownerId: json['ownerId'] as int,
      schoolId: json['schoolId'] as int?,
      schoolName: json['schoolName'] as String,
      homeroomId: json['homeroomId'] as int?,
      homeroomName: json['homeroomName'] as String?,
      points: json['points'] as int?,
      passRate: json['passRate'],
      completed: json['completed'],
      inProgress: json['inProgress'],
      averageGrade: json['averageGrade'],
      gradesCount: json['gradesCount'],
    );

Map<String, dynamic> _$StudentResponseToJson(StudentResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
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
      'points': instance.points,
      'passRate': instance.passRate,
      'completed': instance.completed,
      'inProgress': instance.inProgress,
      'averageGrade': instance.averageGrade,
      'gradesCount': instance.gradesCount,
    };
