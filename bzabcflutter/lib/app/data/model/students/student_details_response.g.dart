// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentDetailsResponse _$StudentDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    StudentDetailsResponse(
      id: json['id'] as int,
      username: json['username'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      gender: json['gender'] as String,
      birthday: json['birthday'] as String,
      country: json['country'] as String,
      phoneNumber: json['phoneNumber'] as String,
      verified: json['verified'] as int,
      verificationToken: json['verificationToken'] as String,
      active: json['active'] as int,
      avatar: json['avatar'] as String,
      school: School.fromJson(json['school'] as Map<String, dynamic>),
      schoolId: json['schoolId'] as int,
      homeroomId: json['homeroomId'] as int,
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
    };

School _$SchoolFromJson(Map<String, dynamic> json) => School(
      schId: json['schId'] as int,
      schName: json['schName'] as String,
      schCode: json['schCode'] as String,
      schType: json['schType'] as int,
      schDate: json['schDate'] as String,
      schImage: json['schImage'] as String,
      schCountry: json['schCountry'] as String,
      billing: json['billing'] as String,
      shippingAddress: json['shippingAddress'] as String,
      pivot: json['pivot'] as String,
      logo: json['logo'] as String,
    );

Map<String, dynamic> _$SchoolToJson(School instance) => <String, dynamic>{
      'schId': instance.schId,
      'schName': instance.schName,
      'schCode': instance.schCode,
      'schType': instance.schType,
      'schDate': instance.schDate,
      'schImage': instance.schImage,
      'schCountry': instance.schCountry,
      'billing': instance.billing,
      'shippingAddress': instance.shippingAddress,
      'pivot': instance.pivot,
      'logo': instance.logo,
    };

Pivot _$PivotFromJson(Map<String, dynamic> json) => Pivot(
      userId: json['userId'] as int,
      schoolId: json['schoolId'] as int,
    );

Map<String, dynamic> _$PivotToJson(Pivot instance) => <String, dynamic>{
      'userId': instance.userId,
      'schoolId': instance.schoolId,
    };
