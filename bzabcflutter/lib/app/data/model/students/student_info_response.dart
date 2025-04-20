import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_info_response.g.dart';

@JsonSerializable()
class StudentInfoResponse extends Data {
  StudentInfoResponse({
    required this.id,
    required this.username,
    required this.name,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.title,
    required this.gender,
    required this.birthday,
    this.country,
    this.phoneNumber,
    required this.active,
    required this.avatar,
    required this.avatarSmall,
    required this.ownerId,
    required this.schoolId,
    required this.schoolName,
    required this.homeroomId,
    required this.homeroomName,
    required this.parent,
  });
  final int id;
  final String username;
  final String name;
  final String firstName;
  final String lastName;
  final String? email;
  final String? title;
  final String gender;
  final String? birthday;
  final String? country;
  final String? phoneNumber;
  final int active;
  final String avatar;
  final String avatarSmall;
  final int ownerId;
  final int schoolId;
  final String schoolName;
  final int? homeroomId;
  final String? homeroomName;
  final Parent parent;

  factory StudentInfoResponse.fromJson(Map<String, dynamic> json) {
    return _$StudentInfoResponseFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$StudentInfoResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$StudentInfoResponseFromJson(json);
}

@JsonSerializable()
class Parent {
  Parent({
    required this.id,
    required this.email,
    required this.username,
    this.phone,
    this.title,
    required this.name,
    required this.avatar,
    required this.avatarSmall,
  });
  late final int id;
  late final String email;
  @JsonKey(defaultValue: '')
  late final String username;
  late final String? phone;
  late final String? title;
  late final String name;
  late final String avatar;
  late final String avatarSmall;

  factory Parent.fromJson(Map<String, dynamic> json) => _$ParentFromJson(json);

  Map<String, dynamic> toJson() => _$ParentToJson(this);
}
