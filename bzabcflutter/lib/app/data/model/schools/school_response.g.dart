// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentSchoolResponse _$CurrentSchoolResponseFromJson(
        Map<String, dynamic> json) =>
    CurrentSchoolResponse(
      schId: json['schId'] as int,
      schName: json['schName'] as String,
      schCode: json['schCode'] as String,
      schType: json['schType'] as String,
      schDate: json['schDate'] as String,
      schImage: json['schImage'] as String,
      schCountry: json['schCountry'] as String?,
      billing: json['billing'] as String?,
      shippingAddress: json['shippingAddress'] as String?,
      pivot: json['pivot'] == null
          ? null
          : PivotResponse.fromJson(json['pivot'] as Map<String, dynamic>),
      logo: json['logo'] as String?,
      studentsCount: json['studentsCount'] as int?,
      classroomsCount: json['classroomsCount'] as int?,
      homeroomsCount: json['homeroomsCount'] as int?,
      teachersCount: json['teachersCount'] as int?,
      adminsCount: json['adminsCount'] as int?,
    );

Map<String, dynamic> _$CurrentSchoolResponseToJson(
        CurrentSchoolResponse instance) =>
    <String, dynamic>{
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
      'studentsCount': instance.studentsCount,
      'classroomsCount': instance.classroomsCount,
      'homeroomsCount': instance.homeroomsCount,
      'teachersCount': instance.teachersCount,
      'adminsCount': instance.adminsCount,
    };
