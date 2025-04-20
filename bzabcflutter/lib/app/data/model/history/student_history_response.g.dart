// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_history_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentHistoryResponse _$StudentHistoryResponseFromJson(
        Map<String, dynamic> json) =>
    StudentHistoryResponse(
      history: History.fromJson(json['history']),
      maxCount: json['maxCount'] as int,
    );

Map<String, dynamic> _$StudentHistoryResponseToJson(
        StudentHistoryResponse instance) =>
    <String, dynamic>{
      'history': instance.history,
      'maxCount': instance.maxCount,
    };

History _$HistoryFromJson(Map<String, dynamic> json) => History(
      data: Map<String, int>.from(json['data'] as Map),
    );

Map<String, dynamic> _$HistoryToJson(History instance) => <String, dynamic>{
      'data': instance.data,
    };
