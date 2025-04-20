import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/template/templatedata.dart';
import 'package:flutter/foundation.dart';
// import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_report_details_response.g.dart';

@JsonSerializable()
class StudentReportsDetailsResponse extends Data {
  StudentReportsDetailsResponse({
    required this.courseId,
    required this.classroomId,
    required this.studentId,
    required this.courseTemplate,
    required this.pdfUrl,
    required this.attempts,
  });
  final int courseId;
  final int classroomId;
  final int studentId;
  final String courseTemplate;
  final String pdfUrl;
  late final List<Attempt> attempts;

  CourseTemplate? _courseTemplate;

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

  factory StudentReportsDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentReportsDetailsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentReportsDetailsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
    return _$StudentReportsDetailsResponseFromJson(json);
  }
}

@JsonSerializable()
class Attempt {
  Attempt({
    required this.unitId,
    required this.lessons,
  });
  late final int unitId;
  late final List<Lesson> lessons;

  factory Attempt.fromJson(Map<String, dynamic> json) =>
      _$AttemptFromJson(json);

  Map<String, dynamic> toJson() => _$AttemptToJson(this);
}

@JsonSerializable()
class Lesson {
  Lesson({
    required this.lessonId,
    required this.results,
  });
  late final int lessonId;
  late final List<Result> results;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);

  Map<String, dynamic> toJson() => _$LessonToJson(this);
}

@JsonSerializable()
class Result {
  Result({
    required this.scoredPoints,
    required this.attemptNo,
    this.attDate,
    required this.pass,
  });
  late final int scoredPoints;
  late final int attemptNo;
  late final String? attDate;
  late final int? pass;

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
