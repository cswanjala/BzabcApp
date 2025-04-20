import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/surveys/surveys_answer_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'surveys_result_response.g.dart';

@JsonSerializable()
class SurveysResultResponse extends Data {
  int? id;
  int? surveyId;
  String? survey;
  int? teacherId;
  String? teacher;
  int? studentId;
  String? student;
  dynamic homeroomId;
  List<SurveysAnswersResponse>? answers;
  dynamic status;
  dynamic notes;
  String? createdAt;

  SurveysResultResponse(
      {this.id,
      this.surveyId,
      this.survey,
      this.teacherId,
      this.teacher,
      this.studentId,
      this.student,
      this.homeroomId,
      this.answers,
      this.status,
      this.notes,
      this.createdAt});

  factory SurveysResultResponse.fromJson(Map<String, dynamic> json) =>
      _$SurveysResultResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SurveysResultResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$SurveysResultResponseFromJson(json);
}
