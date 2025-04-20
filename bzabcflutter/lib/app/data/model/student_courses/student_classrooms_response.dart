import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_classrooms_response.g.dart';

@JsonSerializable()
class StudentClassRoomsResponse extends Data {
  StudentClassRoomsResponse({
    required this.userId,
    required this.username,
    required this.userAvatar,
    required this.isAutomated,
    this.classroomId,
    required this.classrooms,
  });
  final int userId;
  final String username;
  final String userAvatar;
  final dynamic isAutomated;
  final dynamic classroomId;
  final List<Classrooms> classrooms;

  factory StudentClassRoomsResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentClassRoomsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentClassRoomsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$StudentClassRoomsResponseFromJson(json);
}

@JsonSerializable()
class Classrooms {
  Classrooms({
    required this.classroomId,
    required this.classroomName,
    required this.isExam,
    required this.gmtTimestamp,
    required this.courseImage,
    required this.courseTemplateUrl,
    required this.courseStatus,
  });
  final int classroomId;
  final String classroomName;
  final int isExam;
  final String gmtTimestamp;
  final String courseImage;
  final String courseTemplateUrl;
  final CourseStatus courseStatus;
  CourseTemplate? _courseTemplate;

  factory Classrooms.fromJson(Map<String, dynamic> json) =>
      _$ClassroomsFromJson(json);

  Map<String, dynamic> toJson() => _$ClassroomsToJson(this);

  CourseTemplate getCourseTemplate() => _courseTemplate!;
  setCourseTemplate(value) {
<<<<<<< HEAD
    if (kDebugMode) {
      print(value);
    }
=======
>>>>>>> review
    _courseTemplate = value;
  }
}

@JsonSerializable()
class CourseStatus {
  CourseStatus({
    required this.progress,
    required this.avgPerformance,
    required this.currentLesson,
  });
  final List<double> progress;
  final int avgPerformance;
  final int currentLesson;

  factory CourseStatus.fromJson(Map<String, dynamic> json) =>
      _$CourseStatusFromJson(json);

  Map<String, dynamic> toJson() => _$CourseStatusToJson(this);
}
