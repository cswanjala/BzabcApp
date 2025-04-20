import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_response.g.dart';

@JsonSerializable()
class StudentResponse extends Data {
  late final int id;
  late final String username;
  late final String firstName;
  String? lastName;
  late final String name;
  String? email;
  late final int schoolId;
  int? homeroomId;

  StudentResponse(
      {required this.id,
      required this.username,
      required this.firstName,
      this.lastName,
      required this.name,
      this.email,
      required this.schoolId,
      this.homeroomId});

  factory StudentResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    name = json['name'];
    email = json['email'];
    schoolId = json['schoolId'];
    homeroomId = json['homeroomId'];
  }
}
