import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "qrcode_result_response.g.dart";

@JsonSerializable()
class QrCodeResultResponse extends Data {
  QrCodeResultResponse({
    required this.token,
  });
  late final String token;

  factory QrCodeResultResponse.fromJson(Map<String, dynamic> json) =>
      _$QrCodeResultResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$QrCodeResultResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$QrCodeResultResponseFromJson(json);
}
