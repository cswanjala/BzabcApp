import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "private_chat_response.g.dart";

@JsonSerializable()
class PrivateChatsResponse extends Data {
  PrivateChatsResponse({
    required this.data,
  });
  late final List<PrivateChatResponse> data;

  factory PrivateChatsResponse.fromJson(Map<String, dynamic> json) =>
      _$PrivateChatsResponseFromJson(json);

  @override
  toJson() => _$PrivateChatsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$PrivateChatsResponseFromJson(json);
}

@JsonSerializable()
class PrivateChatResponse {
  PrivateChatResponse({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.userRole,
    required this.isPrivate,
    required this.chatId,
    required this.newMessages,
    required this.lastActivity,
    required this.students,
    required this.disabledByOwner,
    required this.disabledByRecipient,
  });
  final int id;
  final int userId;
  final String userName;
  final String userAvatar;
  final String userRole;
  final int isPrivate;
  final String chatId;
  final dynamic newMessages;
  final String lastActivity;
  final List<String>? students;
  final bool disabledByOwner;
  final bool disabledByRecipient;

  factory PrivateChatResponse.fromJson(Map<String, dynamic> json) =>
      _$PrivateChatResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PrivateChatResponseToJson(this);
}
