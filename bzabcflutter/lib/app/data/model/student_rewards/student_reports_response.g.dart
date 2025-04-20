// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_reports_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentReportsDataResponse _$StudentReportsDataResponseFromJson(
        Map<String, dynamic> json) =>
    StudentReportsDataResponse(
      (json['data'] as List<dynamic>)
          .map(
              (e) => StudentReportsResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StudentReportsDataResponseToJson(
        StudentReportsDataResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

StudentReportsResponse _$StudentReportsResponseFromJson(
        Map<String, dynamic> json) =>
    StudentReportsResponse(
      id: json['id'] as int?,
      studentId: json['studentId'] as int?,
      classroomId: json['classroomId'] as int?,
      classroomName: json['classroomName'] as String?,
      classroomAvatar: json['classroomAvatar'] as String?,
      courseId: json['courseId'] as int?,
      courseName: json['courseName'] as String?,
      courseTemplate: json['courseTemplate'] as String?,
      progress: json['progress'] == null
          ? null
          : Progress.fromJson(json['progress'] as Map<String, dynamic>),
      totalPossiblePoint: json['totalPossiblePoint'] as int?,
      scoredPoints: json['scoredPoints'] as int?,
      averageGrade: json['averageGrade'] as int?,
      passRate: json['passRate'] as String?,
    );

Map<String, dynamic> _$StudentReportsResponseToJson(
        StudentReportsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'classroomId': instance.classroomId,
      'classroomName': instance.classroomName,
      'classroomAvatar': instance.classroomAvatar,
      'courseId': instance.courseId,
      'courseName': instance.courseName,
      'courseTemplate': instance.courseTemplate,
      'progress': instance.progress,
      'totalPossiblePoint': instance.totalPossiblePoint,
      'scoredPoints': instance.scoredPoints,
      'averageGrade': instance.averageGrade,
      'passRate': instance.passRate,
    };

Progress _$ProgressFromJson(Map<String, dynamic> json) => Progress(
      completedProgress: json['completedProgress'] as num,
      inprogressProgress: json['inprogressProgress'] as num,
      notStarted: json['notStarted'] as num,
    );

Map<String, dynamic> _$ProgressToJson(Progress instance) => <String, dynamic>{
      'completedProgress': instance.completedProgress,
      'inprogressProgress': instance.inprogressProgress,
      'notStarted': instance.notStarted,
    };
