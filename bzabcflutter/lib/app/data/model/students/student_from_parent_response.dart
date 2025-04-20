import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_from_parent_response.g.dart';

@JsonSerializable()
class StudentFromParentResponse {
  StudentFromParentResponse({
    required this.id,
    required this.accepted,
    required this.declined,
    required this.sentAt,
    required this.autoguide,
    required this.student,
  });
  final int id;
  final int accepted;
  final int declined;
  final String sentAt;
  dynamic autoguide;
  final StudentResponse student;

  factory StudentFromParentResponse.fromJson(Map<String, dynamic> json) {
    return _$StudentFromParentResponseFromJson(json);
  }

  set setAutoGuide(bool autoGuide) => autoguide = autoGuide;

  Map<String, dynamic> toJson() => _$StudentFromParentResponseToJson(this);
}
