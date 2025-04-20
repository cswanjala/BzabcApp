import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_details_response.g.dart';

@JsonSerializable()
class StudentDetailsResponse extends Data {
  StudentDetailsResponse({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
    required this.birthday,
    required this.country,
    required this.phoneNumber,
    required this.verified,
    required this.verificationToken,
    required this.active,
    required this.avatar,
    required this.school,
    required this.schoolId,
    required this.homeroomId,
  });
  final int id;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String gender;
  final String birthday;
  final String country;
  final String phoneNumber;
  final int verified;
  final String verificationToken;
  final int active;
  final String avatar;
  final School school;
  final int schoolId;
  final int homeroomId;

  factory StudentDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentDetailsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentDetailsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$StudentDetailsResponseFromJson(json);
}

@JsonSerializable()
class School {
  School({
    required this.schId,
    required this.schName,
    required this.schCode,
    required this.schType,
    required this.schDate,
    required this.schImage,
    required this.schCountry,
    required this.billing,
    required this.shippingAddress,
    required this.pivot,
    required this.logo,
  });
  final int schId;
  final String schName;
  final String schCode;
  final int schType;
  final String schDate;
  final String schImage;
  final String schCountry;
  final String billing;
  final String shippingAddress;
  final String pivot;
  final String logo;

  factory School.fromJson(Map<String, dynamic> json) => _$SchoolFromJson(json);

  Map<String, dynamic> toJson() => _$SchoolToJson(this);
}

@JsonSerializable()
class Pivot {
  Pivot({
    required this.userId,
    required this.schoolId,
  });
  final int userId;
  final int schoolId;

  factory Pivot.fromJson(Map<String, dynamic> json) => _$PivotFromJson(json);

  Map<String, dynamic> toJson() => _$PivotToJson(this);
}
