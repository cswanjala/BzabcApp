// import 'package:bzabcflutter/app/core/model/base_response.dart';
// import 'package:json_annotation/json_annotation.dart';

// @JsonSerializable()
// class ReportsHomeroomsStaticsResponse extends Data {
//   ReportsHomeroomsStaticsResponse({
//     required this.data,
//   });
//   late final List<HomeroomStatics> data;

//   factory ReportsHomeroomsStaticsResponse.fromJson(Map<String, dynamic> json) =>
//       _$ReportsHomeroomsStaticsResponseFromJson(json);

//   @override
//   fromJson(Map<String, dynamic> json) =>
//       _$ReportsHomeroomsStaticsResponseFromJson(json);

//   @override
//   toJson() => _$ReportsHomeroomsStaticsResponseToJson(this);
// }

// @JsonSerializable()
// class HomeroomStatics {
//   HomeroomStatics({
//     required this.id,
//     required this.startDate,
//     required this.endDate,
//     required this.name,
//     required this.schoolName,
//     required this.enrollmentStartDate,
//     required this.enrollmentEndDate,
//     required this.studentsCount,
//     required this.avatar,
//     required this.passRate,
//     required this.completed,
//     required this.inProgress,
//     required this.averageGrade,
//     required this.notStarted,
//   });
//   late final int id;
//   late final String startDate;
//   late final String endDate;
//   late final String name;
//   late final String schoolName;
//   late final String enrollmentStartDate;
//   late final String enrollmentEndDate;
//   late final int studentsCount;
//   late final String avatar;
//   late final String passRate;
//   late final String completed;
//   late final String inProgress;
//   late final String averageGrade;
//   late final int notStarted;

//   HomeroomStatics.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     startDate = json['startDate'];
//     endDate = json['endDate'];
//     name = json['name'];
//     schoolName = json['schoolName'];
//     enrollmentStartDate = json['enrollmentStartDate'];
//     enrollmentEndDate = json['enrollmentEndDate'];
//     studentsCount = json['studentsCount'];
//     avatar = json['avatar'];
//     passRate = json['passRate'];
//     completed = json['completed'];
//     inProgress = json['inProgress'];
//     averageGrade = json['averageGrade'];
//     notStarted = json['notStarted'];
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['id'] = id;
//     _data['startDate'] = startDate;
//     _data['endDate'] = endDate;
//     _data['name'] = name;
//     _data['schoolName'] = schoolName;
//     _data['enrollmentStartDate'] = enrollmentStartDate;
//     _data['enrollmentEndDate'] = enrollmentEndDate;
//     _data['studentsCount'] = studentsCount;
//     _data['avatar'] = avatar;
//     _data['passRate'] = passRate;
//     _data['completed'] = completed;
//     _data['inProgress'] = inProgress;
//     _data['averageGrade'] = averageGrade;
//     _data['notStarted'] = notStarted;
//     return _data;
//   }
// }
