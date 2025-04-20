import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'surveys_response.g.dart';

@JsonSerializable()
class SurveysResponse extends Data {
  int? id;
  int? userId;
  String? title;
  String? status;
  String? description;
  int? questions;
  List<int>? teacherIds;
  int? teachers;
  String? createdAt;

  SurveysResponse(
      {this.id,
      this.userId,
      this.title,
      this.status,
      this.description,
      this.questions,
      this.teacherIds,
      this.teachers,
      this.createdAt});

  factory SurveysResponse.fromJson(Map<String, dynamic> json) =>
      _$SurveysResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SurveysResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$SurveysResponseFromJson(json);
}
