import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "student_history_response.g.dart";

@JsonSerializable()
class StudentHistoryResponse extends Data {
  StudentHistoryResponse({
    required this.history,
    required this.maxCount,
  });
  late final History history;
  late final int maxCount;

  factory StudentHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentHistoryResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentHistoryResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$StudentHistoryResponseFromJson(json);
}

@JsonSerializable()
class History {
  History({
    required this.data,
  });
  late final Map<String, int> data;

  factory History.fromJson(json) => _$HistoryFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryToJson(this);
}
