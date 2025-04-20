// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_classroom_reports_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentClassroomReportsResponse _$StudentClassroomReportsResponseFromJson(
        Map<String, dynamic> json) =>
    StudentClassroomReportsResponse(
      userId: json['user_id'] as int,
      classroomId: json['classroom_id'] as int,
      progress:
          (json['progress'] as List<dynamic>).map((e) => e as num).toList(),
      avgPerformance: json['avg_performance'] as String,
      courses: Courses.fromJson(json['courses'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StudentClassroomReportsResponseToJson(
        StudentClassroomReportsResponse instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'classroom_id': instance.classroomId,
      'progress': instance.progress,
      'avg_performance': instance.avgPerformance,
      'courses': instance.courses,
    };

Courses _$CoursesFromJson(Map<String, dynamic> json) => Courses(
      courseName: json['course_name'] as String,
      units: (json['units'] as List<dynamic>)
          .map((e) => Units.fromJson(e as Map<String, dynamic>))
          .toList(),
      lessons: (json['lessons'] as List<dynamic>)
          .map((e) => Lessons.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CoursesToJson(Courses instance) => <String, dynamic>{
      'course_name': instance.courseName,
      'units': instance.units,
      'lessons': instance.lessons,
    };

Units _$UnitsFromJson(Map<String, dynamic> json) => Units(
      unitId: json['unit_id'] as int,
      name: json['name'] as String,
      status: json['status'] as int,
      aveGrade: json['ave_grade'] as int,
    );

Map<String, dynamic> _$UnitsToJson(Units instance) => <String, dynamic>{
      'unit_id': instance.unitId,
      'name': instance.name,
      'status': instance.status,
      'ave_grade': instance.aveGrade,
    };

Lessons _$LessonsFromJson(Map<String, dynamic> json) => Lessons(
      lessonId: json['lesson_id'] as int,
      status: json['status'] as int,
      retake: json['retake'] as int,
      pass: json['pass'] as int,
      passWeight: json['pass_weight'] as int,
      max: json['max'] as int,
      attempts: (json['attempts'] as List<dynamic>)
          .map((e) => Attempts.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LessonsToJson(Lessons instance) => <String, dynamic>{
      'lesson_id': instance.lessonId,
      'status': instance.status,
      'retake': instance.retake,
      'pass': instance.pass,
      'pass_weight': instance.passWeight,
      'max': instance.max,
      'attempts': instance.attempts,
    };

Attempts _$AttemptsFromJson(Map<String, dynamic> json) => Attempts(
      attemptNo: json['attempt_no'] as int,
      score: json['score'] as int,
      status: json['status'] as int,
      date: json['date'] as String?,
      meta: json['meta'] as String,
    );

Map<String, dynamic> _$AttemptsToJson(Attempts instance) => <String, dynamic>{
      'attempt_no': instance.attemptNo,
      'score': instance.score,
      'status': instance.status,
      'date': instance.date,
      'meta': instance.meta,
    };
