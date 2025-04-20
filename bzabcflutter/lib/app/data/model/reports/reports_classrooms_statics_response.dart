// import 'package:bzabcflutter/app/core/model/base_response.dart';
// import 'package:json_annotation/json_annotation.dart';
// part 'reports_classrooms_statics_response.dart';

// @JsonSerializable()
// class ReportsClassroomsStaticsResponse extends Data {
//   ReportsClassroomsStaticsResponse({required this.data});
//   late final List<ClassroomsStatics> data;

//   ReportsClassroomsStaticsResponse.fromJson(Map<String, dynamic> json) =>
//       _$ReportsClassroomsStaticsResponseFromJson(json);

//   @override
//   fromJson(Map<String, dynamic> json) =>
//       ReportsClassroomsStaticsResponseFromJson(json);

//   @override
//   toJson() => ReportsClassroomsStaticsResponseToJson(this);
// }

// @JsonSerializable()
// class ClassroomsStatics {
//   ClassroomsStatics({
//     required this.id,
//     required this.crmName,
//     required this.crmCourse,
//     required this.schoolName,
//     required this.isPublic,
//     required this.studentsCount,
//     required this.avatar,
//     required this.passRate,
//     required this.completed,
//     required this.inProgress,
//     required this.averageGrade,
//     required this.notStarted,
//     required this.gradesCount,
//     required this.totalPossiblePoint,
//     required this.scoredPoints,
//   });
//   late final int id;
//   late final String crmName;
//   late final int crmCourse;
//   late final String schoolName;
//   late final int isPublic;
//   late final int studentsCount;
//   late final String avatar;
//   late final double passRate;
//   late final int completed;
//   late final double inProgress;
//   late final int averageGrade;
//   late final double notStarted;
//   late final int gradesCount;
//   late final int totalPossiblePoint;
//   late final int scoredPoints;

//   ClassroomsStatics.fromJson(Map<String, dynamic> json) =>
//       _$ClassroomsStaticsFromJson(json);

//   Map<String, dynamic> toJson() => _$ClassroomsStaticsToJson(this);
// }
