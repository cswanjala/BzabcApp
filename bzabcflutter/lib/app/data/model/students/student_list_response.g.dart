// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentListResponse _$StudentListResponseFromJson(Map<String, dynamic> json) =>
    StudentListResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => StudentResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StudentListResponseToJson(
        StudentListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
