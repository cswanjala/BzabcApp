import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "unread_messages_count_response.g.dart";

@JsonSerializable()
class UnreadMessagesResponse extends Data {
  UnreadMessagesResponse({
    required this.data,
  });
  late final List<UnreadMessageResponse> data;

  factory UnreadMessagesResponse.fromJson(dynamic json) =>
      _$UnreadMessagesResponseFromJson(json);

  @override
  dynamic toJson() => _$UnreadMessagesResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$UnreadMessagesResponseFromJson(json);
}

@JsonSerializable()
class UnreadMessageResponse {
  UnreadMessageResponse({
    required this.type,
    required this.count,
    this.countGroup,
    this.countPrivate,
  });
  final String type;
  final int count;
  final int? countPrivate;
  final int? countGroup;
  factory UnreadMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$UnreadMessageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UnreadMessageResponseToJson(this);
}
