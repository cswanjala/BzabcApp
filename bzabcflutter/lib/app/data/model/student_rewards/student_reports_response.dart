import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_reports_response.g.dart';

@JsonSerializable()
class StudentReportsDataResponse extends Data {
  final List<StudentReportsResponse> data;

  StudentReportsDataResponse(this.data);

  factory StudentReportsDataResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentReportsDataResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentReportsDataResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$StudentReportsDataResponseFromJson(json);
}

@JsonSerializable()
class StudentReportsResponse {
  int? id;
  int? studentId;
  int? classroomId;
  String? classroomName;
  String? classroomAvatar;
  int? courseId;
  String? courseName;
  String? courseTemplate;
  Progress? progress;
  int? totalPossiblePoint;
  int? scoredPoints;
  int? averageGrade;
  String? passRate;

  StudentReportsResponse({
    this.id,
    this.studentId,
    this.classroomId,
    this.classroomName,
    this.classroomAvatar,
    this.courseId,
    this.courseName,
    this.courseTemplate,
    this.progress,
    this.totalPossiblePoint,
    this.scoredPoints,
    this.averageGrade,
    this.passRate,
  });

  factory StudentReportsResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentReportsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StudentReportsResponseToJson(this);
}

@JsonSerializable()
class Progress {
  num completedProgress;
  num inprogressProgress;
  num notStarted;

  Progress(
      {required this.completedProgress,
      required this.inprogressProgress,
      required this.notStarted});

  factory Progress.fromJson(Map<String, dynamic> json) =>
      _$ProgressFromJson(json);

  Map<String, dynamic> toJson() => _$ProgressToJson(this);
}
