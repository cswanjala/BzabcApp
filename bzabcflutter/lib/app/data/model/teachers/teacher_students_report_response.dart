import 'package:json_annotation/json_annotation.dart';
part 'teacher_students_report_response.g.dart';

@JsonSerializable()
class TeacherStudentsReportResponse {
  late final int id;
  late final String username;
  late final String firstName;
  late final String lastName;
  late final String name;
  late final String? email;
  String? schoolName;
  String? avatar;
  String? avatarSmall;

  late final int? points;
  late final dynamic completed;
  late final dynamic inProgress;
  late final dynamic averageGrade;
  late final dynamic gradesCount;

  TeacherStudentsReportResponse(
      {required this.id,
      required this.username,
      required this.firstName,
      required this.lastName,
      required this.name,
      required this.email,
      required this.schoolName,
      required this.avatar,
      required this.avatarSmall,
      required this.points,
      required this.completed,
      required this.inProgress,
      required this.averageGrade,
      required this.gradesCount});

  bool get isParentStudent {
    return username.contains('@') && username.contains('+');
  }

  factory TeacherStudentsReportResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherStudentsReportResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherStudentsReportResponseToJson(this);
}
