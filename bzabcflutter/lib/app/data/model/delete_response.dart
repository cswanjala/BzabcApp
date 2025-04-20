import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'delete_response.g.dart';

@JsonSerializable()
class DeleteResponse extends Data {
  DeleteResponse({
    required this.deleted,
  });
  late final int deleted;

  factory DeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeleteResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
    deleted = json['deleted'];
  }
}
