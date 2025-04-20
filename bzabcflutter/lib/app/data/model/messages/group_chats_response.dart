import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "group_chats_response.g.dart";

@JsonSerializable()
class GroupChatsResponse extends Data {
  GroupChatsResponse({
    required this.data,
  });

  late final List<GroupChat> data;

  factory GroupChatsResponse.fromJson(json) =>
      _$GroupChatsResponseFromJson(json);

  @override
  toJson() => _$GroupChatsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$GroupChatsResponseFromJson(json);
}

@JsonSerializable()
class GroupChat {
  GroupChat({
    required this.id,
    required this.userId,
    required this.chatId,
    required this.userName,
    required this.userAvatar,
    required this.name,
    required this.newMessages,
    required this.isMine,
    required this.lastActivity,
    required this.created,
    required this.disabledByOwner,
    required this.disabledByRecipient,
  });
  final int id;
  final int userId;
  final String chatId;
  final String userName;
  final String userAvatar;
  final String name;
  final dynamic newMessages;
  final bool isMine;
  final String lastActivity;
  final String created;
  final bool disabledByOwner;
  final bool disabledByRecipient;

  factory GroupChat.fromJson(Map<String, dynamic> json) =>
      _$GroupChatFromJson(json);

  Map<String, dynamic> toJson() => _$GroupChatToJson(this);
}
