// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surveys_result_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurveysResultResponse _$SurveysResultResponseFromJson(
        Map<String, dynamic> json) =>
    SurveysResultResponse(
      id: json['id'] as int?,
      surveyId: json['surveyId'] as int?,
      survey: json['survey'] as String?,
      teacherId: json['teacherId'] as int?,
      teacher: json['teacher'] as String?,
      studentId: json['studentId'] as int?,
      student: json['student'] as String?,
      homeroomId: json['homeroomId'],
      answers: (json['answers'] as List<dynamic>?)
          ?.map(
              (e) => SurveysAnswersResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'],
      notes: json['notes'],
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$SurveysResultResponseToJson(
        SurveysResultResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'surveyId': instance.surveyId,
      'survey': instance.survey,
      'teacherId': instance.teacherId,
      'teacher': instance.teacher,
      'studentId': instance.studentId,
      'student': instance.student,
      'homeroomId': instance.homeroomId,
      'answers': instance.answers,
      'status': instance.status,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
    };
