import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'archived_response.g.dart';

@JsonSerializable()
class ArchievedResponse extends Data {
  ArchievedResponse({
    required this.archived,
  });
  final bool archived;

  factory ArchievedResponse.fromJson(Map<String, dynamic> json) =>
      _$ArchievedResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ArchievedResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$ArchievedResponseFromJson(json);
}
