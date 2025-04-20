// ignore_for_file: file_names

import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "successResponse.g.dart";

@JsonSerializable()
class SuccessResponse extends Data {
  SuccessResponse({
    required this.success,
  });
  late final bool success;

  factory SuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$SuccessResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$SuccessResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$SuccessResponseFromJson(json);
}
