import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parent_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'parents_list_response.g.dart';

@JsonSerializable()
class ParentsListResponse extends Data {
  ParentsListResponse({
    required this.data,
  });

  final List<ParentResponse> data;

  factory ParentsListResponse.fromJson(json) {
    return _$ParentsListResponseFromJson(json);
  }

  @override
  toJson() => _$ParentsListResponseToJson(this);

  @override
  fromJson(dynamic json) => _$ParentsListResponseFromJson(json);
}
