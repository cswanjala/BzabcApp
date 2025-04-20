// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentDetailsResponse _$StudentDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    StudentDetailsResponse(
      id: json['id'] as int?,
      username: json['username'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'],
      gender: json['gender'] as String?,
      birthday: json['birthday'],
      country: json['country'],
      phoneNumber: json['phoneNumber'],
      verified: json['verified'] as int?,
      verificationToken: json['verificationToken'],
      active: json['active'] as int?,
      avatar: json['avatar'] as String?,
      school: json['school'] == null
          ? null
          : CurrentSchoolResponse.fromJson(
              json['school'] as Map<String, dynamic>),
      schoolId: json['schoolId'] as int?,
      homeroomId: json['homeroomId'],
      passRate: json['passRate'] as int?,
      completed: json['completed'] as int?,
      inProgress: json['inProgress'] as int?,
      averageGrade: json['averageGrade'] as int?,
    );

Map<String, dynamic> _$StudentDetailsResponseToJson(
        StudentDetailsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'gender': instance.gender,
      'birthday': instance.birthday,
      'country': instance.country,
      'phoneNumber': instance.phoneNumber,
      'verified': instance.verified,
      'verificationToken': instance.verificationToken,
      'active': instance.active,
      'avatar': instance.avatar,
      'school': instance.school,
      'schoolId': instance.schoolId,
      'homeroomId': instance.homeroomId,
      'passRate': instance.passRate,
      'completed': instance.completed,
      'inProgress': instance.inProgress,
      'averageGrade': instance.averageGrade,
    };
