import 'package:json_annotation/json_annotation.dart';

part 'parent_response.g.dart';

@JsonSerializable()
class ParentResponse {
  ParentResponse({
    required this.id,
    this.username,
    this.name,
    this.firstName,
    this.lastName,
    this.email,
    this.title,
    required this.gender,
    this.birthday,
    this.country,
    this.phoneNumber,
    required this.active,
    this.avatar,
    this.avatarSmall,
    this.students,
  });
  late final int id;
  late final String? username;
  late final String? name;
  late final String? firstName;
  late final String? lastName;
  late final String? email;
  late final String? title;
  late final String gender;
  late final String? birthday;
  late final String? country;
  late final String? phoneNumber;
  late final int active;
  late final String? avatar;
  late final String? avatarSmall;
  late final int? students;

  factory ParentResponse.fromJson(Map<String, dynamic> json) =>
      _$ParentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ParentResponseToJson(this);
}
