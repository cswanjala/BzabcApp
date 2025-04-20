import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "update_message_response.g.dart";

@JsonSerializable()
class UpdateMessageResponse extends Data {
  UpdateMessageResponse({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.body,
    required this.isRead,
    required this.isMine,
    required this.created,
  });
  late final int id;
  late final int userId;
  late final String userName;
  late final String userAvatar;
  late final String body;
  late final bool isRead;
  late final bool isMine;
  late final String created;

  factory UpdateMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateMessageResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UpdateMessageResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) => _$UpdateMessageResponseFromJson(json);
}
