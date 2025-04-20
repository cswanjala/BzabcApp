import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/pivot_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "school_response.g.dart";

@JsonSerializable()
class CurrentSchoolResponse extends Data {
  CurrentSchoolResponse({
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
    this.studentsCount,
    this.classroomsCount,
    this.homeroomsCount,
    this.teachersCount,
    this.adminsCount,
  });
  late final int schId;
  late final String schName;
  late final String schCode;
  late final String schType;
  late final String schDate;
  late final String schImage;
  late final String? schCountry;
  late final String? billing;
  late final String? shippingAddress;
  PivotResponse? pivot;
  String? logo;
  late int? studentsCount;
  late int? classroomsCount;
  late int? homeroomsCount;
  late int? teachersCount;
  late int? adminsCount;

  factory CurrentSchoolResponse.fromJson(Map<String, dynamic> json) =>
      _$CurrentSchoolResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CurrentSchoolResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$CurrentSchoolResponseFromJson(json);
}
