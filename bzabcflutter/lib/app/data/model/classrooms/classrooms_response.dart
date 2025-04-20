import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "classrooms_response.g.dart";

@JsonSerializable()
class ClassroomsResponse extends Data {
  late final int id;
  late final String name;

  ClassroomsResponse(this.id, this.name);

  @override
  factory ClassroomsResponse.fromJson(Map<String, dynamic> json) =>
      _$ClassroomsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ClassroomsResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) => _$ClassroomsResponseFromJson(json);
}
