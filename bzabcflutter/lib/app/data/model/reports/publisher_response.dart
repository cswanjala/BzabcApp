import 'package:json_annotation/json_annotation.dart';

part "publisher_response.g.dart";

@JsonSerializable()
class PublisherResponse {
  PublisherResponse({
    this.id,
    this.name,
    this.img,
  });

  dynamic id;
  String? name;
  dynamic img;

  factory PublisherResponse.fromJson(Map<String, dynamic> json) =>
      _$PublisherResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PublisherResponseToJson(this);
}
