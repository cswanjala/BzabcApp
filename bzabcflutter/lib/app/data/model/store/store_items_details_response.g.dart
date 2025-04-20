// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_items_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreItemsDetailsResponse _$StoreItemsDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    StoreItemsDetailsResponse(
      id: json['id'] as int,
      age: json['age'] as int?,
      videoLink: json['videoLink'] as String?,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnail: json['thumbnail'] as String,
      price: json['price'] as String,
      discount: json['discount'] as String,
      discountPrice: json['discountPrice'] as int,
      count: json['count'] as int,
      type: json['type'] as String,
      createdAt: json['createdAt'] as String,
      credit: json['credit'] as int,
      courseId: json['courseId'] as String?,
      category: Category.fromJson(json['category'] as Map<String, dynamic>),
      target: Target.fromJson(json['target'] as Map<String, dynamic>),
      subject: Subject.fromJson(json['subject'] as Map<String, dynamic>),
      courses: json['courses'] as String?,
    );

Map<String, dynamic> _$StoreItemsDetailsResponseToJson(
        StoreItemsDetailsResponse instance) =>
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

Subject _$SubjectFromJson(Map<String, dynamic> json) => Subject(
      id: json['id'] as int,
      title: json['title'] as String,
    );

Map<String, dynamic> _$SubjectToJson(Subject instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
