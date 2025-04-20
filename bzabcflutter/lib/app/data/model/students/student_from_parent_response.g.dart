// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_from_parent_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentFromParentResponse _$StudentFromParentResponseFromJson(
        Map<String, dynamic> json) =>
    StudentFromParentResponse(
      id: json['id'] as int,
      accepted: json['accepted'] as int,
      declined: json['declined'] as int,
      sentAt: json['sentAt'] as String,
      autoguide: json['autoguide'],
      student:
          StudentResponse.fromJson(json['student'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StudentFromParentResponseToJson(
        StudentFromParentResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accepted': instance.accepted,
      'declined': instance.declined,
      'sentAt': instance.sentAt,
      'autoguide': instance.autoguide,
      'student': instance.student,
    };
