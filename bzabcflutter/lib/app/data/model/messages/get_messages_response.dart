import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "get_messages_response.g.dart";

@JsonSerializable()
class GetMessagesResponse extends Data {
  GetMessagesResponse({
    required this.data,
  });
  final List<GetMessageResponse> data;

  factory GetMessagesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetMessagesResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$GetMessagesResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$GetMessagesResponseFromJson(json);
}

@JsonSerializable()
class GetMessageResponse extends Data {
  GetMessageResponse({
    required this.id,
    required this.userId,
    required this.user,
    required this.type,
    this.title,
    required this.body,
    required this.isPrivate,
    required this.isMine,
    required this.isRead,
    required this.recipients,
    this.allowDiscussion = false,
    this.assigned,
    this.expired,
    required this.created,
  });
  final int id;
  final int userId;
  final User user;
  final String type;

  final String? title;
  final String body;
  final bool? isPrivate;
  final dynamic isMine;
  final dynamic isRead;
  final bool allowDiscussion;
  final String recipients;
  final String? assigned;
  final String? expired;
  final String created;

  factory GetMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$GetMessageResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$GetMessageResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$GetMessageResponseFromJson(json);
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
  final int id;
  final String email;
  final String username;
  final String? phone;
  final String? title;
  final String name;
  final String avatar;
  final String avatarSmall;
  final String role;
  final String school;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
