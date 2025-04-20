// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_rewards_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserRewardAdapter extends TypeAdapter<UserReward> {
  @override
  final int typeId = 3;

  @override
  UserReward read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserReward(
      bzPoints: fields[1] as int,
      walletPoints: fields[2] as int,
      lifetimePoints: fields[3] as int,
      studentId: fields[0] as int,
    );
  }

  @override
  void write(BinaryWriter writer, UserReward obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.studentId)
      ..writeByte(1)
      ..write(obj.bzPoints)
      ..writeByte(2)
      ..write(obj.walletPoints)
      ..writeByte(3)
      ..write(obj.lifetimePoints);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserRewardAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
