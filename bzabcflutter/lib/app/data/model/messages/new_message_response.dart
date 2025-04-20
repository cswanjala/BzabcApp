import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "new_message_response.g.dart";

@JsonSerializable()
class NewMessageResponse extends Data {
  NewMessageResponse({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.body,
    required this.isRead,
    required this.isMine,
    required this.created,
  });
  final int id;
  final int userId;
  final String userName;
  final String userAvatar;
  final String body;
  final bool isRead;
  final bool isMine;
  final String created;

  factory NewMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$NewMessageResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NewMessageResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$NewMessageResponseFromJson(json);
}
