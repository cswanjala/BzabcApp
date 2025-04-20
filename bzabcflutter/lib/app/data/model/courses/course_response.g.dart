// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoursesResponse _$CoursesResponseFromJson(Map<String, dynamic> json) =>
    CoursesResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => CourseResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CoursesResponseToJson(CoursesResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

CourseResponse _$CourseResponseFromJson(Map<String, dynamic> json) =>
    CourseResponse(
      crsId: json['crsId'] as int,
      crsTitle: json['crsTitle'] as String,
      crsDescription: json['crsDescription'] as String,
      crsDate: json['crsDate'] as String,
      image: json['image'] as String,
      crsDefaultCredits: json['crsDefaultCredits'] as int?,
      crsPublisherId: json['crsPublisherId'] as int?,
      crsUserId: json['crsUserId'] as int?,
      crsTarget: json['crsTarget'] as int?,
      crsSubject: json['crsSubject'] as int?,
      crsSchoolId: json['crsSchoolId'],
      isPrivate: json['isPrivate'] as int,
      crsDescriptionLink: json['crsDescriptionLink'] as String?,
      deleted: json['deleted'] as int?,
      seriesCrs: json['seriesCrs'] as int?,
      courseTemplate: json['courseTemplate'] as String?,
      courseTemplateFree: json['courseTemplateFree'] as String?,
      iSbn: json['iSbn'],
      consumerRate: json['consumerRate'] as String?,
      schoolRate: json['schoolRate'] as String?,
      isActive: json['isActive'] as int,
      isDraft: json['isDraft'] as int,
      isDemo: json['isDemo'] as bool,
      publisher: json['publisher'] == null
          ? null
          : PublisherResponse.fromJson(
              json['publisher'] as Map<String, dynamic>),
      credits: json['credits'] as List<dynamic>?,
      autoCreateTask: json['autoCreateTask'] as List<dynamic>?,
    );

Map<String, dynamic> _$CourseResponseToJson(CourseResponse instance) =>
    <String, dynamic>{
      'crsId': instance.crsId,
      'crsTitle': instance.crsTitle,
      'crsDescription': instance.crsDescription,
      'crsDate': instance.crsDate,
      'image': instance.image,
      'crsDefaultCredits': instance.crsDefaultCredits,
      'crsPublisherId': instance.crsPublisherId,
      'crsUserId': instance.crsUserId,
      'crsTarget': instance.crsTarget,
      'crsSubject': instance.crsSubject,
      'crsSchoolId': instance.crsSchoolId,
      'isPrivate': instance.isPrivate,
      'crsDescriptionLink': instance.crsDescriptionLink,
      'deleted': instance.deleted,
      'seriesCrs': instance.seriesCrs,
      'courseTemplate': instance.courseTemplate,
      'courseTemplateFree': instance.courseTemplateFree,
      'iSbn': instance.iSbn,
      'consumerRate': instance.consumerRate,
      'schoolRate': instance.schoolRate,
      'isActive': instance.isActive,
      'isDraft': instance.isDraft,
      'isDemo': instance.isDemo,
      'publisher': instance.publisher,
      'credits': instance.credits,
      'autoCreateTask': instance.autoCreateTask,
    };
