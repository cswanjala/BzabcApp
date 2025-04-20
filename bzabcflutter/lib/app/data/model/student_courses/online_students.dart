import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'online_students.g.dart';

@JsonSerializable()
class OnlineStudentsResponse extends Data {
  OnlineStudentsResponse({
    required this.total,
    this.online,
  });

  late final int total;
  int? online;

  factory OnlineStudentsResponse.fromJson(Map<String, dynamic> json) =>
      _$OnlineStudentsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OnlineStudentsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
    total = json['total'];
    online = json['online'];
  }
}
