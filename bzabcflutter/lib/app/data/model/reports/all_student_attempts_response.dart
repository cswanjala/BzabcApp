import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'all_student_attempts_response.g.dart';

@JsonSerializable()
class AllStudentAttempts extends Data {
  AllStudentAttempts({
    required this.data,
  });
  final List<StudentAttempt> data;

  factory AllStudentAttempts.fromJson(Map<String, dynamic> json) =>
      _$AllStudentAttemptsFromJson(json);

  @override
  fromJson(Map<String, dynamic> json) => _$AllStudentAttemptsFromJson(json);

  @override
  toJson() => _$AllStudentAttemptsToJson(this);
}

class StudentAttempt {
  StudentAttempt({
    required this.id,
    required this.attDate,
    required this.classroomId,
    required this.studentId,
    required this.lessonId,
    required this.lessonInstId,
    required this.courseId,
    required this.unitId,
    required this.scoredPoints,
    required this.lessonPoints,
    required this.passWeight,
    required this.pass,
    required this.metadata,
    required this.classroomName,
    required this.username,
    required this.courseName,
    required this.attemptDuration,
    required this.lesson,
    required this.unit,
  });

  late final int id;
  late final String attDate;
  late final int classroomId;
  late final int studentId;
  late final int lessonId;
  late final int lessonInstId;
  late final int courseId;
  late final int unitId;
  late final int scoredPoints;
  late final int lessonPoints;
  late final int passWeight;
  late final int pass;
  late final String metadata;
  late final String classroomName;
  late final String username;
  late final String courseName;
  late final String attemptDuration;
  late final String lesson;
  late final String? unit;

  StudentAttempt.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attDate = json['attDate'];
    classroomId = json['classroomId'];
    studentId = json['studentId'];
    lessonId = json['lessonId'];
    lessonInstId = json['lessonInstId'];
    courseId = json['courseId'];
    unitId = json['unitId'];
    scoredPoints = json['scoredPoints'];
    lessonPoints = json['lessonPoints'];
    passWeight = json['passWeight'];
    pass = json['pass'];
    metadata = json['metadata'] ?? '';
    classroomName = json['classroomName'];
    username = json['username'];
    courseName = json['courseName'];
    attemptDuration = json['attemptDuration'];
    lesson = json['lesson'];
    unit = json['unit'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['attDate'] = attDate;
    _data['classroomId'] = classroomId;
    _data['studentId'] = studentId;
    _data['lessonId'] = lessonId;
    _data['lessonInstId'] = lessonInstId;
    _data['courseId'] = courseId;
    _data['unitId'] = unitId;
    _data['scoredPoints'] = scoredPoints;
    _data['lessonPoints'] = lessonPoints;
    _data['passWeight'] = passWeight;
    _data['pass'] = pass;
    _data['metadata'] = metadata;
    _data['classroomName'] = classroomName;
    _data['username'] = username;
    _data['courseName'] = courseName;
    _data['attemptDuration'] = attemptDuration;
    _data['lesson'] = lesson;
    _data['unit'] = unit;
    return _data;
  }
}

class Meta {
  Meta({
    required this.pagination,
  });
  late final Pagination pagination;

  Meta.fromJson(Map<String, dynamic> json) {
    pagination = Pagination.fromJson(json['pagination']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['pagination'] = pagination.toJson();
    return _data;
  }
}

class Pagination {
  Pagination({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
  });
  late final int page;
  late final int perPage;
  late final int total;
  late final int totalPages;

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    perPage = json['perPage'];
    total = json['total'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['page'] = page;
    _data['perPage'] = perPage;
    _data['total'] = total;
    _data['totalPages'] = totalPages;
    return _data;
  }
}
