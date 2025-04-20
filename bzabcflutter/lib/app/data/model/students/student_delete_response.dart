import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'student_delete_response.g.dart';

@JsonSerializable()
class StudentDeleteResponse extends Data {
  StudentDeleteResponse({
    required this.deleted,
  });
  late final int deleted;

  factory StudentDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$StudentDeleteResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StudentDeleteResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) {
    deleted = json['deleted'];
  }
}
