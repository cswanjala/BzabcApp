import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "report_charts_response.g.dart";

@JsonSerializable()
class ReportsChartsResponse extends Data {
  double? passRate;
  double? completed;
  double? inProgress;
  double? averageGrade;
  double? notStarted;
  int? gradesCount;
  int? totalPossiblePoint;
  int? scoredPoints;

  ReportsChartsResponse(
      {this.passRate,
      this.completed,
      this.inProgress,
      this.averageGrade,
      this.notStarted,
      this.gradesCount,
      this.totalPossiblePoint,
      this.scoredPoints});

  factory ReportsChartsResponse.fromJson(Map<String, dynamic> json) =>
      _$ReportsChartsResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ReportsChartsResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) => _$ReportsChartsResponseFromJson(json);
}
