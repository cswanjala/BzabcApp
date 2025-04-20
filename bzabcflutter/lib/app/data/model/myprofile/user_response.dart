import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';
part 'user_response.g.dart';

@JsonSerializable(includeIfNull: true)
@HiveType(typeId: 0)
class UserResponse extends Data {
  UserResponse({
    required this.id,
    this.username,
    required this.firstName,
    this.lastName,
    this.email,
    this.title,
    required this.gender,
    this.birthday,
    this.country,
    this.phoneNumber,
    // required this.verified,
    // this.verificationToken,
    required this.active,
    required this.avatar,
    // required this.permissions,
    required this.roles,
    required this.schoolId,
    this.schoolName,
    this.homeroomId,
    required this.homerooms,
    required this.alerts,
    this.unreadMessages,
    required this.name,
    required this.avatarSmall,
    required this.classrooms,
    required this.newMessagesCount,
    // required this.school,
  });

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String? username;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String firstName;
  @HiveField(4)
  final String? lastName;
  @HiveField(5)
  final String? email;
  @HiveField(6)
  final String? title;

  @HiveField(7)
  final String? gender;
  @HiveField(8)
  final String? birthday;
  @HiveField(9)
  final String? country;
  @HiveField(10)
  final String? phoneNumber;
  // final int verified;
  // String? verificationToken;
  @HiveField(11)
  final int active;
  @HiveField(12)
  final String avatar;
  @HiveField(13)
  final String avatarSmall;
  // final List<Permissions> permissions;
  @HiveField(14)
  final List<Roles> roles;
  @HiveField(15)
  final int schoolId;
  @HiveField(16)
  final String? schoolName;
  final int? homeroomId;
  @HiveField(17)
  final List<dynamic> homerooms;
  @HiveField(18)
  final List<dynamic> classrooms;
  @HiveField(19)
  final List<dynamic> alerts;
  @HiveField(20)
  final List<TypeCount> newMessagesCount;

  @HiveField(21)
  final int? unreadMessages;
  // final CurrentSchoolResponse school;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$UserResponseFromJson(json);

  bool get isParentStudent {
    return username == null
        ? false
        : (username!.contains('@') && username!.contains('+'));
  }
}

@JsonSerializable()
class Permissions {
  Permissions({
    required this.permission,
  });

  final Map<String, dynamic> permission;

  factory Permissions.fromJson(Map<String, dynamic> json) =>
      _$PermissionsFromJson(json);

  Map<String, dynamic> toJson() => _$PermissionsToJson(this);
}

@JsonSerializable(includeIfNull: true)
@HiveType(typeId: 1)
class Roles {
  Roles({required this.roleId, required this.name});
  @HiveField(0)
  final int roleId;
  @HiveField(1)
  final String name;

  factory Roles.fromJson(Map<String, dynamic> json) => _$RolesFromJson(json);

  Map<String, dynamic> toJson() => _$RolesToJson(this);
}

@JsonSerializable(includeIfNull: true)
@HiveType(typeId: 2)
class TypeCount {
  TypeCount({
    required this.type,
    required this.count,
    this.countGroup,
    this.countPrivate,
  });
  @HiveField(0)
  final int count;
  @HiveField(1)
  final int? countPrivate;
  @HiveField(2)
  final int? countGroup;
  @HiveField(3)
  final String type;

  factory TypeCount.fromJson(Map<String, dynamic> json) =>
      _$TypeCountFromJson(json);

  Map<String, dynamic> toJson() => _$TypeCountToJson(this);
}
