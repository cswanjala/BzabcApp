import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_progress_response.g.dart';

@JsonSerializable()
class StudentProgressResponse extends Data {
  StudentProgressResponse({
    required this.userId,
    required this.classroomId,
    required this.lesssonId,
    required this.nextLessonId,
    required this.pass,
    required this.passWeight,
    required this.max,
    required this.score,
    required this.status,
    required this.retake,
    required this.attempts,
    required this.points,
  });
  late final int userId;
  late final int classroomId;
  late final int lesssonId;
  late final int nextLessonId;
  late final bool pass;
  late final int passWeight;
  late final int max;
  late final int score;
  late final int status;
  late final int retake;
  late final List<Attempts> attempts;
  late final Points points;

  factory StudentProgressResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentProgressResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentProgressResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$StudentProgressResponseFromJson(json);
}

@JsonSerializable()
class Attempts {
  Attempts({
    required this.attemptNo,
    required this.status,
  });
  late final int attemptNo;
  late final int status;

  factory Attempts.fromJson(Map<String, dynamic> json) =>
      _$AttemptsFromJson(json);
}

@JsonSerializable()
class Points {
  late final Previous? previous;
  late final Previous? current;
  late final List<Earned>? earned;

  Points({this.previous, this.current, this.earned});

  factory Points.fromJson(Map<String, dynamic> json) => _$PointsFromJson(json);

  Map<String, dynamic> toJson() => _$PointsToJson(this);
}

@JsonSerializable()
class Previous {
  int? lifetime;
  int? bz;
  int? wallet;

  Previous({this.lifetime, this.bz, this.wallet});

  factory Previous.fromJson(Map<String, dynamic> json) =>
      _$PreviousFromJson(json);

  Map<String, dynamic> toJson() => _$PreviousToJson(this);
}

@JsonSerializable()
class Earned {
  String? name;
  String? code;
  int? amount;

  Earned({this.name, this.code, this.amount});

  factory Earned.fromJson(Map<String, dynamic> json) => _$EarnedFromJson(json);

  Map<String, dynamic> toJson() => _$EarnedToJson(this);
}
