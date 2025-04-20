import 'package:json_annotation/json_annotation.dart';

part 'surveys_answer_response.g.dart';

@JsonSerializable()
class SurveysAnswersResponse {
  int? id;
  String? srore;
  String? notes;
  int? questionId;
  String? question;
  String? createdAt;

  SurveysAnswersResponse(
      {this.id,
      this.srore,
      this.notes,
      this.questionId,
      this.question,
      this.createdAt});

  factory SurveysAnswersResponse.fromJson(Map<String, dynamic> json) =>
      _$SurveysAnswersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SurveysAnswersResponseToJson(this);
}
