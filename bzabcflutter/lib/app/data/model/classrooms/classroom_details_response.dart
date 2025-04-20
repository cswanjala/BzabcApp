import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/courses/course_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/homerooms_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_details_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'classroom_details_response.g.dart';

@JsonSerializable()
class ClassroomDetailsResponse extends Data {
  ClassroomDetailsResponse({
    required this.id,
    required this.crmName,
    required this.crmStartDate,
    required this.crmEndDate,
    required this.crmEnrollmentStartDate,
    required this.crmEnrollmentEndDate,
    required this.crmCourse,
    required this.maxStudent,
    // required this.protected,
    required this.schoolId,
    required this.courseId,
    required this.teacherId,
    required this.studentsCount,
    required this.school,
    required this.course,
    required this.teacher,
    required this.homerooms,
    required this.students,
    required this.avatar,
  });

  late final int id;
  late final String crmName;
  late final String crmStartDate;
  late final String crmEndDate;
  late final String crmEnrollmentStartDate;
  late final String crmEnrollmentEndDate;
  late final int crmCourse;
  late final dynamic maxStudent;
  // late final bool protected;
  late final int schoolId;
  late final int courseId;
  late final dynamic teacherId;
  late final int studentsCount;
  late final CurrentSchoolResponse school;
  late final CourseResponse course;
  late final TeacherDetailsResponse teacher;
  HomeroomsResponse? homerooms;
  StudentResponse? students;
  late final String avatar;

  factory ClassroomDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$ClassroomDetailsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ClassroomDetailsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$ClassroomDetailsResponseFromJson(json);
}
