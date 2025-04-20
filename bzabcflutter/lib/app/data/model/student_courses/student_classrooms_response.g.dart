// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_classrooms_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentClassRoomsResponse _$StudentClassRoomsResponseFromJson(
        Map<String, dynamic> json) =>
    StudentClassRoomsResponse(
      userId: json['user_id'] as int,
      username: json['user_name'] as String,
      userAvatar: json['user_avatar'] as String,
      isAutomated: json['is_automated'],
      classroomId: json['classroom_id'],
      classrooms: (json['classrooms'] as List<dynamic>)
          .map((e) => Classrooms.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StudentClassRoomsResponseToJson(
        StudentClassRoomsResponse instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'user_name': instance.username,
      'user_avatar': instance.userAvatar,
      'is_automated': instance.isAutomated,
      'classroom_id': instance.classroomId,
      'classrooms': instance.classrooms,
    };

Classrooms _$ClassroomsFromJson(Map<String, dynamic> json) => Classrooms(
      classroomId: json['classroom_id'] as int,
      classroomName: json['classroom_name'] as String,
      isExam: json['is_exam'] as int,
      gmtTimestamp: json['GMT_timestamp'] as String,
      courseImage: json['course_image'] as String,
      courseTemplateUrl: json['course_template_url'] as String,
      courseStatus:
          CourseStatus.fromJson(json['course_status'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ClassroomsToJson(Classrooms instance) =>
    <String, dynamic>{
      'classroom_id': instance.classroomId,
      'classroom_name': instance.classroomName,
      'is_exam': instance.isExam,
      'GMT_timestamp': instance.gmtTimestamp,
      'course_image': instance.courseImage,
      'course_template_url': instance.courseTemplateUrl,
      'course_status': instance.courseStatus,
    };

CourseStatus _$CourseStatusFromJson(Map<String, dynamic> json) => CourseStatus(
      progress: (json['progress'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      avgPerformance: json['avg_performance'] as int,
      currentLesson: json['current_lesson'] as int,
    );

Map<String, dynamic> _$CourseStatusToJson(CourseStatus instance) =>
    <String, dynamic>{
      'progress': instance.progress,
      'avg_performance': instance.avgPerformance,
      'current_lesson': instance.currentLesson,
    };
