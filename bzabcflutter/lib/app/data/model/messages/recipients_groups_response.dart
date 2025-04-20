import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "recipients_groups_response.g.dart";

@JsonSerializable()
class RecipientsGroupsResponse extends Data {
  RecipientsGroupsResponse({
    required this.data,
  });
  late final List<RecipientsGroupResponse> data;

  factory RecipientsGroupsResponse.fromJson(dynamic json) =>
      _$RecipientsGroupsResponseFromJson(json);

  @override
  dynamic toJson() => _$RecipientsGroupsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$RecipientsGroupsResponseFromJson(json);
}

@JsonSerializable()
class RecipientsGroupResponse {
  RecipientsGroupResponse({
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

  factory RecipientsGroupResponse.fromJson(Map<String, dynamic> json) =>
      _$RecipientsGroupResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RecipientsGroupResponseToJson(this);
}

@JsonSerializable()
class Meta {
  Meta({
    required this.pagination,
  });
  late final Pagination pagination;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  Map<String, dynamic> toJson() => _$MetaToJson(this);
}

@JsonSerializable()
class Pagination {
  Pagination({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
  });
  late final int page;
  late final int perPage;
  late final int total;
  late final int totalPages;

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
