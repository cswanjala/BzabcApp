import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_report_response.g.dart';

@JsonSerializable()
class StudentReportResponse extends Data {
  StudentReportResponse({
    required this.id,
    required this.studentId,
    required this.classroomId,
    required this.classroomName,
    required this.classroomAvatar,
    required this.courseId,
    required this.courseName,
    required this.courseTemplate,
    required this.progress,
    required this.totalPossiblePoint,
    required this.scoredPoints,
    required this.averageGrade,
    required this.passRate,
  });
  final int id;
  final int studentId;
  final int classroomId;
  final String classroomName;
  final String classroomAvatar;
  final int courseId;
  final String courseName;
  final String courseTemplate;
  final Progress progress;
  final int totalPossiblePoint;
  final int scoredPoints;
  final int averageGrade;
  final String passRate;

  factory StudentReportResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentReportResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentReportResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$StudentReportResponseFromJson(json);
}

@JsonSerializable()
class Progress {
  Progress({
    required this.completedProgress,
    required this.inprogressProgress,
    required this.notStarted,
  });
  final int completedProgress;
  final double inprogressProgress;
  final double notStarted;

  factory Progress.fromJson(Map<String, dynamic> json) =>
      _$ProgressFromJson(json);

  Map<String, dynamic> toJson() => _$ProgressToJson(this);
}
