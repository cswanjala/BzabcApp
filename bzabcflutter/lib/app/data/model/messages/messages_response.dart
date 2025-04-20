import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "messages_response.g.dart";

@JsonSerializable()
class MessagesResponse extends Data {
  final List<MessageResponse> data;

  factory MessagesResponse.fromJson(dynamic json) =>
      _$MessagesResponseFromJson(json);

  MessagesResponse({required this.data});

  @override
  Map<String, dynamic> toJson() => _$MessagesResponseToJson(this);

  @override
  fromJson(dynamic json) => _$MessagesResponseFromJson(json);
}

@JsonSerializable()
class MessageResponse {
  MessageResponse({
    required this.id,
    required this.userId,
    required this.user,
    required this.type,
    required this.body,
    required this.isPrivate,
    required this.isMine,
    required this.isRead,
    required this.recipients,
    required this.expired,
    required this.created,
  });
  late final int id;
  late final int userId;
  late final User user;
  late final String type;
  late final String body;
  late final bool isPrivate;
  late final bool isMine;
  late final bool isRead;
  late final String recipients;
  late final String expired;
  late final String created;

  factory MessageResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MessageResponseToJson(this);
}

@JsonSerializable()
class User {
  User({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    this.title,
    required this.name,
    required this.avatar,
    required this.avatarSmall,
    required this.role,
    required this.school,
  });
  late final int id;
  late final String email;
  late final String username;
  late final String phone;
  late final String? title;
  late final String name;
  late final String avatar;
  late final String avatarSmall;
  late final String role;
  late final String school;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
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
