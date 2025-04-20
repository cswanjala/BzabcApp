// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surveys_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SurveysResponse _$SurveysResponseFromJson(Map<String, dynamic> json) =>
    SurveysResponse(
      id: json['id'] as int?,
      userId: json['userId'] as int?,
      title: json['title'] as String?,
      status: json['status'] as String?,
      description: json['description'] as String?,
      questions: json['questions'] as int?,
      teacherIds:
          (json['teacherIds'] as List<dynamic>?)?.map((e) => e as int).toList(),
      teachers: json['teachers'] as int?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$SurveysResponseToJson(SurveysResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'status': instance.status,
      'description': instance.description,
      'questions': instance.questions,
      'teacherIds': instance.teacherIds,
      'teachers': instance.teachers,
      'createdAt': instance.createdAt,
    };
