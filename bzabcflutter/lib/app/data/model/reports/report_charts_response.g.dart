// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_charts_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsChartsResponse _$ReportsChartsResponseFromJson(
        Map<String, dynamic> json) =>
    ReportsChartsResponse(
      passRate: (json['passRate'] as num?)?.toDouble(),
      completed: (json['completed'] as num?)?.toDouble(),
      inProgress: (json['inProgress'] as num?)?.toDouble(),
      averageGrade: (json['averageGrade'] as num?)?.toDouble(),
      notStarted: (json['notStarted'] as num?)?.toDouble(),
      gradesCount: json['gradesCount'] as int?,
      totalPossiblePoint: json['totalPossiblePoint'] as int?,
      scoredPoints: json['scoredPoints'] as int?,
    );

Map<String, dynamic> _$ReportsChartsResponseToJson(
        ReportsChartsResponse instance) =>
    <String, dynamic>{
      'passRate': instance.passRate,
      'completed': instance.completed,
      'inProgress': instance.inProgress,
      'averageGrade': instance.averageGrade,
      'notStarted': instance.notStarted,
      'gradesCount': instance.gradesCount,
      'totalPossiblePoint': instance.totalPossiblePoint,
      'scoredPoints': instance.scoredPoints,
    };
