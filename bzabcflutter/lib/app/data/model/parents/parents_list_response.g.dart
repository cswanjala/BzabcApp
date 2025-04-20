// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parents_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentsListResponse _$ParentsListResponseFromJson(Map<String, dynamic> json) =>
    ParentsListResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => ParentResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ParentsListResponseToJson(
        ParentsListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
