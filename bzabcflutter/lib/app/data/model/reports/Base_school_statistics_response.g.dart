// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Base_school_statistics_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseSchoolStatistics _$BaseSchoolStatisticsFromJson(
        Map<String, dynamic> json) =>
    BaseSchoolStatistics(
      school: School.fromJson(json['school'] as Map<String, dynamic>),
      studentsCount: json['studentsCount'] as int,
      classroomsCount: json['classroomsCount'] as int,
      homeroomsCount: json['homeroomsCount'] as int,
      teachersCount: json['teachersCount'] as int,
      adminsCount: json['adminsCount'] as int,
    );

Map<String, dynamic> _$BaseSchoolStatisticsToJson(
        BaseSchoolStatistics instance) =>
    <String, dynamic>{
      'school': instance.school,
      'studentsCount': instance.studentsCount,
      'classroomsCount': instance.classroomsCount,
      'homeroomsCount': instance.homeroomsCount,
      'teachersCount': instance.teachersCount,
      'adminsCount': instance.adminsCount,
    };

School _$SchoolFromJson(Map<String, dynamic> json) => School(
      schId: json['schId'] as int,
      schName: json['schName'] as String,
      schCode: json['schCode'] as String,
      schType: json['schType'] as int,
      schDate: json['schDate'] as String,
      schImage: json['schImage'] as String,
      schCountry: json['schCountry'] as String?,
      billing: json['billing'] as String?,
      shippingAddress: json['shippingAddress'] as String?,
      pivot: Pivot.fromJson(json['pivot'] as Map<String, dynamic>),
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
