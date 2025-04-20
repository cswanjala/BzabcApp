import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reports_student_statics_response.g.dart';

@JsonSerializable()
class ReportsStudentStaticsResponse extends Data {
  ReportsStudentStaticsResponse({required this.data});
  late final List<StudentStatics> data;

  factory ReportsStudentStaticsResponse.fromJson(Map<String, dynamic> json) =>
      _$ReportsStudentStaticsResponseFromJson(json);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$ReportsStudentStaticsResponseFromJson(json);

  @override
  toJson() => _$ReportsStudentStaticsResponseToJson(this);
}

@JsonSerializable()
class StudentStatics {
  StudentStatics({
    required this.id,
    required this.username,
    required this.name,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.avatar,
    required this.avatarSmall,
    required this.schoolName,
    required this.passRate,
    required this.completed,
    required this.inProgress,
    required this.averageGrade,
    required this.gradesCount,
  });
  late final int id;
  late final String username;
  late final String name;
  late final String firstName;
  late final String lastName;
  late final String email;
  late final String avatar;
  late final String avatarSmall;
  late final String schoolName;
  late final double passRate;
  late final double completed;
  late final double inProgress;
  late final double averageGrade;
  late final int gradesCount;

  factory StudentStatics.fromJson(Map<String, dynamic> json) =>
      _$StudentStaticsFromJson(json);

  Map<String, dynamic> toJson() => _$StudentStaticsToJson(this);
}
