import 'package:json_annotation/json_annotation.dart';

part 'student_response.g.dart';

@JsonSerializable()
class StudentResponse {
  StudentResponse({
    required this.id,
    required this.username,
    required this.name,
    required this.firstName,
    this.lastName,
    this.email,
    required this.gender,
    this.birthday,
    this.country,
    this.phoneNumber,
    required this.active,
    this.avatar,
    this.avatarSmall,
    required this.ownerId,
    required this.schoolId,
    required this.schoolName,
    this.homeroomId,
    this.homeroomName,
    this.points,
    this.passRate,
    this.completed,
    this.inProgress,
    this.averageGrade,
    this.gradesCount,
  });
  late final int id;
  late final String username;
  late final String name;
  late final String firstName;
  late final String? lastName;
  late final String? email;
  late final String? gender;
  late final String? birthday;
  late final String? country;
  late final String? phoneNumber;
  late final int active;
  late final String? avatar;
  late final String? avatarSmall;
  late final int ownerId;
  late final int? schoolId;
  late final String schoolName;
  late final int? homeroomId;
  late final String? homeroomName;
  late final int? points;
  late final dynamic passRate;
  late final dynamic completed;
  late final dynamic inProgress;
  late final dynamic averageGrade;
  late final dynamic gradesCount;

  bool get isParentStudent {
    return username.contains('@') && username.contains('+');
  }

  factory StudentResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StudentResponseToJson(this);
}
