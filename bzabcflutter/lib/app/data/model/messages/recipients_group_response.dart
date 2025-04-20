import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "recipients_group_response.g.dart";

@JsonSerializable()
class recipientsGroupResponse extends Data {
  recipientsGroupResponse({
    required this.id,
    required this.userId,
    required this.name,
    required this.recipients,
    required this.recipientIds,
    required this.roles,
    required this.created,
  });
  late final int id;
  late final int userId;
  late final String name;
  late final String recipients;
  late final List<String> recipientIds;
  late final List<String> roles;
  late final String created;

  factory recipientsGroupResponse.fromJson(Map<String, dynamic> json) =>
      _$recipientsGroupResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$recipientsGroupResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$recipientsGroupResponseFromJson(json);
}
