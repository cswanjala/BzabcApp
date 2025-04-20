// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_students.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnlineStudentsResponse _$OnlineStudentsResponseFromJson(
        Map<String, dynamic> json) =>
    OnlineStudentsResponse(
      total: json['total'] as int,
      online: json['online'] as int?,
    );

Map<String, dynamic> _$OnlineStudentsResponseToJson(
        OnlineStudentsResponse instance) =>
    <String, dynamic>{
      'total': instance.total,
      'online': instance.online,
    };
