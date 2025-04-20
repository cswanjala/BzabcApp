// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surveys_answer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurveysAnswersResponse _$SurveysAnswersResponseFromJson(
        Map<String, dynamic> json) =>
    SurveysAnswersResponse(
      id: json['id'] as int?,
      srore: json['srore'] as String?,
      notes: json['notes'] as String?,
      questionId: json['questionId'] as int?,
      question: json['question'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$SurveysAnswersResponseToJson(
        SurveysAnswersResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'srore': instance.srore,
      'notes': instance.notes,
      'questionId': instance.questionId,
      'question': instance.question,
      'createdAt': instance.createdAt,
    };
