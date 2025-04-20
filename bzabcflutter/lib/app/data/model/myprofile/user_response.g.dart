// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserResponseAdapter extends TypeAdapter<UserResponse> {
  @override
  final int typeId = 0;

  @override
  UserResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserResponse(
      id: fields[0] as int,
      username: fields[1] as String?,
      firstName: fields[3] as String,
      lastName: fields[4] as String?,
      email: fields[5] as String?,
      title: fields[6] as String?,
      gender: fields[7] as String,
      birthday: fields[8] as String?,
      country: fields[9] as String?,
      phoneNumber: fields[10] as String?,
      active: fields[11] as int,
      avatar: fields[12] as String,
      roles: (fields[14] as List).cast<Roles>(),
      schoolId: fields[15] as int,
      homeroomId: fields[16] as int?,
      homerooms: (fields[17] as List).cast<dynamic>(),
      alerts: (fields[19] as List).cast<dynamic>(),
      unreadMessages: fields[21] as int?,
      name: fields[2] as String,
      avatarSmall: fields[13] as String,
      classrooms: (fields[18] as List).cast<dynamic>(),
      newMessagesCount: (fields[20] as List).cast<TypeCount>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserResponse obj) {
    writer
      ..writeByte(22)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.firstName)
      ..writeByte(4)
      ..write(obj.lastName)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.title)
      ..writeByte(7)
      ..write(obj.gender)
      ..writeByte(8)
      ..write(obj.birthday)
      ..writeByte(9)
      ..write(obj.country)
      ..writeByte(10)
      ..write(obj.phoneNumber)
      ..writeByte(11)
      ..write(obj.active)
      ..writeByte(12)
      ..write(obj.avatar)
      ..writeByte(13)
      ..write(obj.avatarSmall)
      ..writeByte(14)
      ..write(obj.roles)
      ..writeByte(15)
      ..write(obj.schoolId)
      ..writeByte(16)
      ..write(obj.homeroomId)
      ..writeByte(17)
      ..write(obj.homerooms)
      ..writeByte(18)
      ..write(obj.classrooms)
      ..writeByte(19)
      ..write(obj.alerts)
      ..writeByte(20)
      ..write(obj.newMessagesCount)
      ..writeByte(21)
      ..write(obj.unreadMessages);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RolesAdapter extends TypeAdapter<Roles> {
  @override
  final int typeId = 1;

  @override
  Roles read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Roles(
      roleId: fields[0] as int,
      name: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Roles obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.roleId)
      ..writeByte(1)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RolesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TypeCountAdapter extends TypeAdapter<TypeCount> {
  @override
  final int typeId = 2;

  @override
  TypeCount read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TypeCount(
      type: fields[3] as String,
      count: fields[0] as int,
      countGroup: fields[2] as int?,
      countPrivate: fields[1] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, TypeCount obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.count)
      ..writeByte(1)
      ..write(obj.countPrivate)
      ..writeByte(2)
      ..write(obj.countGroup)
      ..writeByte(3)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypeCountAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
      id: json['id'] as int,
      username: json['username'] as String?,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      title: json['title'] as String?,
      gender: json['gender'] as String,
      birthday: json['birthday'] as String?,
      country: json['country'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      active: json['active'] as int,
      avatar: json['avatar'] as String,
      roles: (json['roles'] as List<dynamic>)
          .map((e) => Roles.fromJson(e as Map<String, dynamic>))
          .toList(),
      schoolId: json['schoolId'] as int,
      schoolName:
          (json['school'] as Map<String, dynamic>?)?['schName'] as String?,
      homeroomId: json['homeroomId'] as int?,
      homerooms: json['homerooms'] as List<dynamic>,
      alerts: json['alerts'] as List<dynamic>,
      unreadMessages: json['unreadMessages'] as int?,
      name: json['name'] as String,
      avatarSmall: json['avatarSmall'] as String,
      classrooms: json['classrooms'] as List<dynamic>,
      newMessagesCount: (json['newMessagesCount'] as List<dynamic>)
          .map((e) => TypeCount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'title': instance.title,
      'gender': instance.gender,
      'birthday': instance.birthday,
      'country': instance.country,
      'phoneNumber': instance.phoneNumber,
      'active': instance.active,
      'avatar': instance.avatar,
      'avatarSmall': instance.avatarSmall,
      'roles': instance.roles,
      'schoolId': instance.schoolId,
      'homeroomId': instance.homeroomId,
      'homerooms': instance.homerooms,
      'classrooms': instance.classrooms,
      'alerts': instance.alerts,
      'newMessagesCount': instance.newMessagesCount,
      'unreadMessages': instance.unreadMessages,
    };

Permissions _$PermissionsFromJson(Map<String, dynamic> json) => Permissions(
      permission: json['permission'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$PermissionsToJson(Permissions instance) =>
    <String, dynamic>{
      'permission': instance.permission,
    };

Roles _$RolesFromJson(Map<String, dynamic> json) => Roles(
      roleId: json['roleId'] as int,
      name: json['name'] as String,
    );

Map<String, dynamic> _$RolesToJson(Roles instance) => <String, dynamic>{
      'roleId': instance.roleId,
      'name': instance.name,
    };

TypeCount _$TypeCountFromJson(Map<String, dynamic> json) => TypeCount(
      type: json['type'] as String,
      count: json['count'] as int,
      countGroup: json['countGroup'] as int?,
      countPrivate: json['countPrivate'] as int?,
    );

Map<String, dynamic> _$TypeCountToJson(TypeCount instance) => <String, dynamic>{
      'count': instance.count,
      'countPrivate': instance.countPrivate,
      'countGroup': instance.countGroup,
      'type': instance.type,
    };
