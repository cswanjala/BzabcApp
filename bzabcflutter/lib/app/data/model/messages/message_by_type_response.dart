import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "message_by_type_response.g.dart";

@JsonSerializable()
class MessageByTypeResponse extends Data {
  MessageByTypeResponse({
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
  factory MessageByTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageByTypeResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MessageByTypeResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$MessageByTypeResponseFromJson(json);
}
