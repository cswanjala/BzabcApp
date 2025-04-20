// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_from_parent_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentFromParentListResponse _$StudentFromParentListResponseFromJson(
        Map<String, dynamic> json) =>
    StudentFromParentListResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              StudentFromParentResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StudentFromParentListResponseToJson(
        StudentFromParentListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
