// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classroom_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClassroomDetailsResponse _$ClassroomDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    ClassroomDetailsResponse(
      id: json['id'] as int,
      crmName: json['crmName'] as String,
      crmStartDate: json['crmStartDate'] as String,
      crmEndDate: json['crmEndDate'] as String,
      crmEnrollmentStartDate: json['crmEnrollmentStartDate'] as String,
      crmEnrollmentEndDate: json['crmEnrollmentEndDate'] as String,
      crmCourse: json['crmCourse'] as int,
      maxStudent: json['maxStudent'],
      schoolId: json['schoolId'] as int,
      courseId: json['courseId'] as int,
      teacherId: json['teacherId'],
      studentsCount: json['studentsCount'] as int,
      school: CurrentSchoolResponse.fromJson(
          json['school'] as Map<String, dynamic>),
      course: CourseResponse.fromJson(json['course'] as Map<String, dynamic>),
      teacher: TeacherDetailsResponse.fromJson(
          json['teacher'] as Map<String, dynamic>),
      homerooms: json['homerooms'] == null
          ? null
          : HomeroomsResponse.fromJson(json['homerooms']),
      students: json['students'] == null
          ? null
          : StudentResponse.fromJson(json['students'] as Map<String, dynamic>),
      avatar: json['avatar'] as String,
    );

Map<String, dynamic> _$ClassroomDetailsResponseToJson(
        ClassroomDetailsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'crmName': instance.crmName,
      'crmStartDate': instance.crmStartDate,
      'crmEndDate': instance.crmEndDate,
      'crmEnrollmentStartDate': instance.crmEnrollmentStartDate,
      'crmEnrollmentEndDate': instance.crmEnrollmentEndDate,
      'crmCourse': instance.crmCourse,
      'maxStudent': instance.maxStudent,
      'schoolId': instance.schoolId,
      'courseId': instance.courseId,
      'teacherId': instance.teacherId,
      'studentsCount': instance.studentsCount,
      'school': instance.school,
      'course': instance.course,
      'teacher': instance.teacher,
      'homerooms': instance.homerooms,
      'students': instance.students,
      'avatar': instance.avatar,
    };
