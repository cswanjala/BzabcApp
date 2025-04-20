import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/lesson_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "schedule_response.g.dart";

@JsonSerializable()
class SchedulesResponse extends Data {
  SchedulesResponse({
    this.crmName,
    this.crsName,
    this.schedule,
  });

  String? crmName;
  String? crsName;
  List<Schedule>? schedule;

  factory SchedulesResponse.fromJson(Map<String, dynamic> json) =>
      _$SchedulesResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SchedulesResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
<<<<<<< HEAD
    // 
=======
    // : implement fromJson
>>>>>>> review
    throw UnimplementedError();
  }
}

@JsonSerializable()
class Schedule {
  Schedule({
    this.unitId,
    this.unitName,
    this.lessons,
  });

  int? unitId;
  String? unitName;
  List<LessonResponse>? lessons;

  factory Schedule.fromJson(Map<String, dynamic> json) =>
      _$ScheduleFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduleToJson(this);
}

// -lesson

//-attempt

enum AttNextEnum { empty, waiting, done }
