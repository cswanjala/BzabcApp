import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'homerooms_response.g.dart';

@JsonSerializable()
class HomeroomsResponse extends Data {
  HomeroomsResponse({
    required this.data,
  });
  final List<HomeroomResponse> data;

  factory HomeroomsResponse.fromJson(json) => _$HomeroomsResponseFromJson(json);

  @override
  fromJson(Map<String, dynamic> json) => _$HomeroomsResponseFromJson(json);

  @override
  toJson() => _$HomeroomsResponseToJson(this);
}

@JsonSerializable()
class HomeroomResponse {
  HomeroomResponse({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.name,
    required this.enrollmentStartDate,
    required this.enrollmentEndDate,
    required this.schoolId,
    this.teacherId,
    required this.school,
    required this.teacher,
    required this.studentsCount,
    required this.avatar,
    required this.avatarSmall,
  });
  final int id;
  final String startDate;
  final String endDate;
  final String name;
  final String enrollmentStartDate;
  final String enrollmentEndDate;
  final int schoolId;
  final int? teacherId;
  final School school;
  final Teacher teacher;
  final int studentsCount;
  final String avatar;
  final String avatarSmall;

  factory HomeroomResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeroomResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HomeroomResponseToJson(this);
}

@JsonSerializable()
class School {
  School({
    required this.schId,
    required this.schName,
    required this.schCode,
  });
  final int schId;
  final String schName;
  final String schCode;

  factory School.fromJson(Map<String, dynamic> json) => _$SchoolFromJson(json);

  Map<String, dynamic> toJson() => _$SchoolToJson(this);
}

@JsonSerializable()
class Teacher {
  Teacher({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    this.title,
    required this.name,
    required this.avatar,
    required this.avatarSmall,
  });
  final int id;
  final String email;
  final String username;
  final String phone;
  final String? title;
  final String name;
  final String avatar;
  final String avatarSmall;

  factory Teacher.fromJson(Map<String, dynamic> json) =>
      _$TeacherFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherToJson(this);
}
