import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_students_report_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'teacher_list_students_report_response.g.dart';

@JsonSerializable()
class TeacherListStudentsReportResponse extends Data {
  TeacherListStudentsReportResponse({
    required this.data,
  });

  final List<TeacherStudentsReportResponse> data;

  factory TeacherListStudentsReportResponse.fromJson(json) {
    return _$TeacherListStudentsReportResponseFromJson(json);
  }

  @override
  toJson() => _$TeacherListStudentsReportResponseToJson(this);

  @override
  fromJson(dynamic json) => _$TeacherListStudentsReportResponseFromJson(json);
}
