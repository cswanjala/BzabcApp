// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_list_students_report_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherListStudentsReportResponse _$TeacherListStudentsReportResponseFromJson(
        Map<String, dynamic> json) =>
    TeacherListStudentsReportResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              TeacherStudentsReportResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TeacherListStudentsReportResponseToJson(
        TeacherListStudentsReportResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
