import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_classroom_reports_response.g.dart';

@JsonSerializable()
class StudentClassroomReportsResponse extends Data {
  StudentClassroomReportsResponse({
    required this.userId,
    required this.classroomId,
    required this.progress,
    required this.avgPerformance,
    required this.courses,
  });
  @JsonKey(name: 'user_id')
  late final int userId;
  @JsonKey(name: 'classroom_id')
  late final int classroomId;
  final List<num> progress;
  @JsonKey(name: 'avg_performance')
  late final String avgPerformance;
  late final Courses courses;

  factory StudentClassroomReportsResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentClassroomReportsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() =>
      _$StudentClassroomReportsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$StudentClassroomReportsResponseFromJson(json);
}

@JsonSerializable()
class Courses {
  Courses({
    required this.courseName,
    required this.units,
    required this.lessons,
  });
  @JsonKey(name: 'course_name')
  late final String courseName;
  late final List<Units> units;
  late final List<Lessons> lessons;

  factory Courses.fromJson(Map<String, dynamic> json) =>
      _$CoursesFromJson(json);

  Map<String, dynamic> toJson() => _$CoursesToJson(this);
}

@JsonSerializable()
class Units {
  Units({
    required this.unitId,
    required this.name,
    required this.status,
    required this.aveGrade,
  });
  @JsonKey(name: 'unit_id')
  late final int unitId;
  late final String name;
  late final int status;
  @JsonKey(name: 'ave_grade')
  late final int aveGrade;

  factory Units.fromJson(Map<String, dynamic> json) => _$UnitsFromJson(json);
  Map<String, dynamic> toJson() => _$UnitsToJson(this);
}

@JsonSerializable()
class Lessons {
  Lessons({
    required this.lessonId,
    required this.status,
    required this.retake,
    required this.pass,
    required this.passWeight,
    required this.max,
    required this.attempts,
  });
  @JsonKey(name: 'lesson_id')
  late final int lessonId;
  late final int status;
  late final int retake;
  late final int pass;
  @JsonKey(name: 'pass_weight')
  late final int passWeight;
  late final int max;
  late final List<Attempts> attempts;

  factory Lessons.fromJson(Map<String, dynamic> json) =>
      _$LessonsFromJson(json);
  Map<String, dynamic> toJson() => _$LessonsToJson(this);
}

@JsonSerializable()
class Attempts {
  Attempts({
    required this.attemptNo,
    required this.score,
    required this.status,
    this.date,
    required this.meta,
  });
  @JsonKey(name: 'attempt_no')
  late final int attemptNo;
  late final int score;
  late final int status;
  late final String? date;
  late final String meta;

  factory Attempts.fromJson(Map<String, dynamic> json) =>
      _$AttemptsFromJson(json);
  Map<String, dynamic> toJson() => _$AttemptsToJson(this);
}
