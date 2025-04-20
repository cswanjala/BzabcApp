import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'teachers_response.g.dart';

@JsonSerializable()
class TeachersResponse extends Data {
  late final int id;
  late final String username;
  late final String firstName;
  late final String lastName;
  late final String name;
  late final String email;
  late final int schoolId;
  String? schoolName;
  late final int homeroomId;
  String? homeroomName;
  String? title;
  String? gender;
  String? birthday;
  String? country;
  String? phoneNumber;
  int? active;
  String? avatar;
  String? avatarSmall;

  TeachersResponse({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.name,
    required this.email,
    required this.schoolId,
    this.schoolName,
    required this.homeroomId,
    this.homeroomName,
    this.title,
    this.gender,
    this.birthday,
    this.country,
    this.phoneNumber,
    this.active,
    this.avatar,
    this.avatarSmall,
  });

  TeachersResponse.fromJson(Map<String, dynamic> json) {
    fromJson(json);
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['username'] = username;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['name'] = name;
    data['email'] = email;
    data['schoolId'] = schoolId;
    data['schoolName'] = schoolName;
    data['homeroomId'] = homeroomId;
    data['homeroomName'] = homeroomName;
    data['title'] = title;
    data['gender'] = gender;
    data['birthday'] = birthday;
    data['country'] = country;
    data['phoneNumber'] = phoneNumber;
    data['active'] = active;
    data['avatar'] = avatar;
    data['avatarSmall'] = avatarSmall;
    return data;
  }

  @override
  fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    name = json['name'];
    email = json['email'];
    schoolId = json['schoolId'];
    schoolName = json['schoolName'];
    homeroomId = json['homeroomId'] != null
        ? int.parse(json['homeroomId'].toString())
        : 0;
    homeroomName = json['homeroomName'];
    title = json['title'];
    gender = json['gender'];
    birthday = json['birthday'];
    country = json['country'];
    phoneNumber = json['phoneNumber'];
    active = json['active'];
    avatar = json['avatar'];
    avatarSmall = json['avatarSmall'];
  }
}
