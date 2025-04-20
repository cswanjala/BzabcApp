// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SchedulesResponse _$SchedulesResponseFromJson(Map<String, dynamic> json) =>
    SchedulesResponse(
      crmName: json['crmName'] as String?,
      crsName: json['crsName'] as String?,
      schedule: (json['schedule'] as List<dynamic>?)
          ?.map((e) => Schedule.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SchedulesResponseToJson(SchedulesResponse instance) =>
    <String, dynamic>{
      'crmName': instance.crmName,
      'crsName': instance.crsName,
      'schedule': instance.schedule,
    };

Schedule _$ScheduleFromJson(Map<String, dynamic> json) => Schedule(
      unitId: json['unitId'] as int?,
      unitName: json['unitName'] as String?,
      lessons: (json['lessons'] as List<dynamic>?)
          ?.map((e) => LessonResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ScheduleToJson(Schedule instance) => <String, dynamic>{
      'unitId': instance.unitId,
      'unitName': instance.unitName,
      'lessons': instance.lessons,
    };
