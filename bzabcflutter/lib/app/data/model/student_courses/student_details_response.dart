import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_details_response.g.dart';

@JsonSerializable()
class StudentDetailsResponse {
  StudentDetailsResponse({
    this.id,
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.gender,
    this.birthday,
    this.country,
    this.phoneNumber,
    this.verified,
    this.verificationToken,
    this.active,
    this.avatar,
    this.school,
    this.schoolId,
    this.homeroomId,
    this.passRate,
    this.completed,
    this.inProgress,
    this.averageGrade,
  });

  int? id;
  String? username;
  String? firstName;
  String? lastName;
  dynamic email;
  String? gender;
  dynamic birthday;
  dynamic country;
  dynamic phoneNumber;
  int? verified;
  dynamic verificationToken;
  int? active;
  String? avatar;
  CurrentSchoolResponse? school;
  int? schoolId;
  dynamic homeroomId;
  int? passRate;
  int? completed;
  int? inProgress;
  int? averageGrade;

  factory StudentDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentDetailsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StudentDetailsResponseToJson(this);
}
