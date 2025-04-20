// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_report_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentReportsDetailsResponse _$StudentReportsDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    StudentReportsDetailsResponse(
      courseId: json['courseId'] as int,
      classroomId: json['classroomId'] as int,
      studentId: json['studentId'] as int,
      courseTemplate: json['courseTemplate'] as String,
      pdfUrl: json['pdfUrl'] as String,
      attempts: (json['attempts'] as List<dynamic>)
          .map((e) => Attempt.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StudentReportsDetailsResponseToJson(
        StudentReportsDetailsResponse instance) =>
    <String, dynamic>{
      'courseId': instance.courseId,
      'classroomId': instance.classroomId,
      'studentId': instance.studentId,
      'courseTemplate': instance.courseTemplate,
      'pdfUrl': instance.pdfUrl,
      'attempts': instance.attempts,
    };

Attempt _$AttemptFromJson(Map<String, dynamic> json) => Attempt(
      unitId: json['unitId'] as int,
      lessons: (json['lessons'] as List<dynamic>)
          .map((e) => Lesson.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AttemptToJson(Attempt instance) => <String, dynamic>{
      'unitId': instance.unitId,
      'lessons': instance.lessons,
    };

Lesson _$LessonFromJson(Map<String, dynamic> json) => Lesson(
      lessonId: json['lessonId'] as int,
      results: (json['results'] as List<dynamic>)
          .map((e) => Result.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LessonToJson(Lesson instance) => <String, dynamic>{
      'lessonId': instance.lessonId,
      'results': instance.results,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      scoredPoints: json['scoredPoints'] as int,
      attemptNo: json['attemptNo'] as int,
      attDate: json['attDate'] as String?,
      pass: json['pass'] as int?,
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'scoredPoints': instance.scoredPoints,
      'attemptNo': instance.attemptNo,
      'attDate': instance.attDate,
      'pass': instance.pass,
    };
