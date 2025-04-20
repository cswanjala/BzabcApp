import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "qr_code_response.g.dart";

@JsonSerializable()
class QrCodeResponse extends Data {
  QrCodeResponse({required this.code});
  late final String code;

  factory QrCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$QrCodeResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$QrCodeResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$QrCodeResponseFromJson(json);
}
