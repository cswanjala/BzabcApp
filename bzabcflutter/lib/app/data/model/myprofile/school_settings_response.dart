import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "school_settings_response.g.dart";

@JsonSerializable()
class SchoolSettingResponse extends Data {
  SchoolSettingResponse({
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

  factory SchoolSettingResponse.fromJson(Map<String, dynamic> json) =>
      _$SchoolSettingResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SchoolSettingResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$SchoolSettingResponseFromJson(json);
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
