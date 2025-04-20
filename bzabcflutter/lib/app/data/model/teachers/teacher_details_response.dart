
import 'package:json_annotation/json_annotation.dart';

part 'teacher_details_response.g.dart';

@JsonSerializable()
class TeacherDetailsResponse {
  late final int id;
  late final String email;
  late final String username;
  late final String phone;
  String? title;
  late final String name;
  late final String avatar;
  late final String avatarSmall;

  TeacherDetailsResponse(
      {required this.id,
      required this.email,
      required this.username,
      required this.phone,
      this.title,
      required this.name,
      required this.avatar,
      required this.avatarSmall});

  factory TeacherDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherDetailsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherDetailsResponseToJson(this);
}
