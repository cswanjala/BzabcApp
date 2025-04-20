// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_student_attempts_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllStudentAttempts _$AllStudentAttemptsFromJson(Map<String, dynamic> json) =>
    AllStudentAttempts(
      data: (json['data'] as List<dynamic>)
          .map((e) => StudentAttempt.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllStudentAttemptsToJson(AllStudentAttempts instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
