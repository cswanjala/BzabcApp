import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "message_as_read_response.g.dart";

@JsonSerializable()
class MarkMessagesReadResponse extends Data {
  MarkMessagesReadResponse({
    required this.data,
  });
  late final List<MarkMessageReadResponse> data;

  factory MarkMessagesReadResponse.fromJson(dynamic json) =>
      _$MarkMessagesReadResponseFromJson(json);

  @override
  dynamic toJson() => _$MarkMessagesReadResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$MarkMessagesReadResponseFromJson(json);
}

@JsonSerializable()
class MarkMessageReadResponse {
  MarkMessageReadResponse({
    required this.type,
    required this.count,
  });
  late final String type;
  late final int count;

  factory MarkMessageReadResponse.fromJson(Map<String, dynamic> json) =>
      _$MarkMessageReadResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MarkMessageReadResponseToJson(this);
}
