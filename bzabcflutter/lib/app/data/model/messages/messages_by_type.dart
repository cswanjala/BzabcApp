import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "messages_by_type.g.dart";

@JsonSerializable()
class MessagesByType extends Data {
  MessagesByType({required this.data});

  final List<MessageByType> data;

  factory MessagesByType.fromJson(json) => _$MessagesByTypeFromJson(json);

  @override
  toJson() => _$MessagesByTypeToJson(this);
  @override
  fromJson(dynamic json) => _$MessagesByTypeFromJson(json);
}

@JsonSerializable()
class MessageByType extends Data {
  MessageByType({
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

  factory MessageByType.fromJson(Map<String, dynamic> json) =>
      _$MessageByTypeFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MessageByTypeToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$MessageByTypeFromJson(json);
}
