// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unassigned_course_credits_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnassignedCourseCreditsResponse _$UnassignedCourseCreditsResponseFromJson(
        Map<String, dynamic> json) =>
    UnassignedCourseCreditsResponse(
      id: json['id'] as int,
      age: json['age'] as int?,
      videoLink: json['videoLink'] as String?,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnail: json['thumbnail'] as String,
      price: json['price'] as String,
      discount: json['discount'] as String,
      discountPrice: (json['discountPrice'] as num).toDouble(),
      count: json['count'] as int,
      type: json['type'] as String,
      createdAt: json['createdAt'] as String,
      credit: json['credit'] as int,
      courseId: json['courseId'] as String?,
      category: Category.fromJson(json['category'] as Map<String, dynamic>),
      target: Target.fromJson(json['target'] as Map<String, dynamic>),
      subject: json['subject'] as List<dynamic>,
      courses: json['courses'] as String?,
    );

Map<String, dynamic> _$UnassignedCourseCreditsResponseToJson(
        UnassignedCourseCreditsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'age': instance.age,
      'videoLink': instance.videoLink,
      'title': instance.title,
      'description': instance.description,
      'thumbnail': instance.thumbnail,
      'price': instance.price,
      'discount': instance.discount,
      'discountPrice': instance.discountPrice,
      'count': instance.count,
      'type': instance.type,
      'createdAt': instance.createdAt,
      'credit': instance.credit,
      'courseId': instance.courseId,
      'category': instance.category,
      'target': instance.target,
      'subject': instance.subject,
      'courses': instance.courses,
    };

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: json['id'] as int,
      title: json['title'] as String,
    );

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

Target _$TargetFromJson(Map<String, dynamic> json) => Target(
      id: json['id'] as int,
      title: json['title'] as String,
    );

Map<String, dynamic> _$TargetToJson(Target instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

Meta _$MetaFromJson(Map<String, dynamic> json) => Meta(
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MetaToJson(Meta instance) => <String, dynamic>{
      'pagination': instance.pagination,
    };

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
      page: json['page'] as int,
      perPage: json['perPage'] as int,
      total: json['total'] as int,
      totalPages: json['totalPages'] as int,
    );

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'page': instance.page,
      'perPage': instance.perPage,
      'total': instance.total,
      'totalPages': instance.totalPages,
    };
