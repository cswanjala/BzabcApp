import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_from_parent_list_response.g.dart';

@JsonSerializable()
class StudentFromParentListResponse extends Data {
  StudentFromParentListResponse({
    required this.data,
  });

  final List<StudentFromParentResponse> data;

  factory StudentFromParentListResponse.fromJson(json) {
    return _$StudentFromParentListResponseFromJson(json);
  }

  @override
  toJson() => _$StudentFromParentListResponseToJson(this);

  @override
  fromJson(dynamic json) => _$StudentFromParentListResponseFromJson(json);
}
