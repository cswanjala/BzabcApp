// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_items_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreItemsResponse _$StoreItemsResponseFromJson(Map<String, dynamic> json) =>
    StoreItemsResponse(
      id: json['id'] as int?,
      age: json['age'],
      videoLink: json['videoLink'],
      title: json['title'] as String?,
      description: json['description'] as String?,
      thumbnail: json['thumbnail'] as String?,
      price: json['price'] as String?,
      discount: json['discount'] as String?,
      discountPrice: (json['discountPrice'] as num?)?.toDouble(),
      count: json['count'] as int?,
      type: json['type'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      credit: json['credit'] as int?,
      courseId: json['courseId'],
      category: json['category'] == null
          ? null
          : StoreItemsCategory.fromJson(
              json['category'] as Map<String, dynamic>),
      target: json['target'] == null
          ? null
          : StoreItemsCategory.fromJson(json['target'] as Map<String, dynamic>),
      subject: json['subject'] as List<dynamic>?,
      courses: json['courses'],
    );

Map<String, dynamic> _$StoreItemsResponseToJson(StoreItemsResponse instance) =>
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
      'createdAt': instance.createdAt?.toIso8601String(),
      'credit': instance.credit,
      'courseId': instance.courseId,
      'category': instance.category,
      'target': instance.target,
      'subject': instance.subject,
      'courses': instance.courses,
    };

StoreItemsCategory _$StoreItemsCategoryFromJson(Map<String, dynamic> json) =>
    StoreItemsCategory(
      id: json['id'] as int?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$StoreItemsCategoryToJson(StoreItemsCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
