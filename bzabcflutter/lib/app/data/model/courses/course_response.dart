import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/publisher_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "course_response.g.dart";

@JsonSerializable()
class CoursesResponse extends Data {
  late final List<CourseResponse> data;

  CoursesResponse({required this.data});

  factory CoursesResponse.fromJson(dynamic json) =>
      _$CoursesResponseFromJson(json);

  @override
  fromJson(dynamic json) => _$CoursesResponseFromJson(json);

  @override
  toJson() => _$CoursesResponseToJson(this);
}

@JsonSerializable()
class CourseResponse {
  CourseResponse({
    required this.crsId,
    required this.crsTitle,
    required this.crsDescription,
    required this.crsDate,
    required this.image,
    required this.crsDefaultCredits,
    required this.crsPublisherId,
    required this.crsUserId,
    required this.crsTarget,
    required this.crsSubject,
    required this.crsSchoolId,
    required this.isPrivate,
    required this.crsDescriptionLink,
    required this.deleted,
    required this.seriesCrs,
    required this.courseTemplate,
    required this.courseTemplateFree,
    required this.iSbn,
    required this.consumerRate,
    required this.schoolRate,
    required this.isActive,
    required this.isDraft,
    required this.isDemo,
    required this.publisher,
    required this.credits,
    required this.autoCreateTask,
  });

  final int crsId;
  final String crsTitle;
  late final String crsDescription;
  late final String crsDate;
  late final String image;
  int? crsDefaultCredits;
  int? crsPublisherId;
  int? crsUserId;
  int? crsTarget;
  int? crsSubject;
  dynamic crsSchoolId;
  late final int isPrivate;
  String? crsDescriptionLink;
  int? deleted;
  int? seriesCrs;
  String? courseTemplate;
  String? courseTemplateFree;
  dynamic iSbn;
  String? consumerRate;
  String? schoolRate;
  late final int isActive;
  late final int isDraft;
  late final bool isDemo;
  PublisherResponse? publisher;
  List<dynamic>? credits;
  List<dynamic>? autoCreateTask;

  factory CourseResponse.fromJson(Map<String, dynamic> json) =>
      _$CourseResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CourseResponseToJson(this);
}
