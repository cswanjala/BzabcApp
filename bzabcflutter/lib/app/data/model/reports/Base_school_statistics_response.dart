// ignore_for_file: file_names

import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "Base_school_statistics_response.g.dart";

@JsonSerializable()
class BaseSchoolStatistics extends Data {
  BaseSchoolStatistics({
    required this.school,
    required this.studentsCount,
    required this.classroomsCount,
    required this.homeroomsCount,
    required this.teachersCount,
    required this.adminsCount,
  });
  late final School school;
  late final int studentsCount;
  late final int classroomsCount;
  late final int homeroomsCount;
  late final int teachersCount;
  late final int adminsCount;

  factory BaseSchoolStatistics.fromJson(Map<String, dynamic> json) =>
      _$BaseSchoolStatisticsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BaseSchoolStatisticsToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$BaseSchoolStatisticsFromJson(json);
}

@JsonSerializable()
class School {
  School({
    required this.schId,
    required this.schName,
    required this.schCode,
    required this.schType,
    required this.schDate,
    required this.schImage,
    this.schCountry,
    this.billing,
    this.shippingAddress,
    required this.pivot,
    required this.logo,
  });
  late final int schId;
  late final String schName;
  late final String schCode;
  late final int schType;
  late final String schDate;
  late final String schImage;
  late final String? schCountry;
  late final String? billing;
  late final String? shippingAddress;
  late final Pivot pivot;
  late final String logo;

  factory School.fromJson(Map<String, dynamic> json) => _$SchoolFromJson(json);

  Map<String, dynamic> toJson() => _$SchoolToJson(this);
}

@JsonSerializable()
class Pivot {
  Pivot({
    required this.userId,
    required this.schoolId,
  });
  late final int userId;
  late final int schoolId;

  factory Pivot.fromJson(Map<String, dynamic> json) => _$PivotFromJson(json);

  Map<String, dynamic> toJson() => _$PivotToJson(this);
}
