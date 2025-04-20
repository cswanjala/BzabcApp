// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_store_items_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchStoreItemsResponse _$SearchStoreItemsResponseFromJson(
        Map<String, dynamic> json) =>
    SearchStoreItemsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              SearchStoreItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchStoreItemsResponseToJson(
        SearchStoreItemsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

SearchStoreItemResponse _$SearchStoreItemResponseFromJson(
        Map<String, dynamic> json) =>
    SearchStoreItemResponse(
      id: json['id'] as int,
      digitalItemId: json['digitalItemId'] as int?,
      age: json['age'] as int?,
      videoLink: json['videoLink'] as String?,
      publisherId: json['publisherId'] as int?,
      publisher: json['publisher'] as String?,
      currency: json['currency'] as String?,
      prices: json['prices'] as Map<String, dynamic>?,
      isDigitalOnly: json['isDigitalOnly'] as int?,
      isExam: json['isExam'] as int?,
      digitalItem: json['digitalItem'] == null
          ? null
          : DigitalItem.fromJson(json['digitalItem'] as Map<String, dynamic>),
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnail: json['thumbnail'] as String,
      price: json['price'] as num?,
      discount: json['discount'] as num?,
      discountPrice: json['discountPrice'] as num?,
      count: json['count'] as int?,
      type: json['type'] as String?,
      createdAt: json['createdAt'] as String?,
      credit: json['credit'] as int?,
      courseId: json['courseId'] as int?,
      isPremium: json['isPremium'] as int?,
      category: json['category'] == null
          ? null
          : Category.fromJson(json['category'] as Map<String, dynamic>),
      target: json['target'] == null
          ? null
          : Target.fromJson(json['target'] as Map<String, dynamic>),
      subject: json['subject'] == null
          ? null
          : Subject.fromJson(json['subject'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchStoreItemResponseToJson(
        SearchStoreItemResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'digitalItemId': instance.digitalItemId,
      'publisherId': instance.publisherId,
      'age': instance.age,
      'videoLink': instance.videoLink,
      'publisher': instance.publisher,
      'title': instance.title,
      'description': instance.description,
      'thumbnail': instance.thumbnail,
      'price': instance.price,
      'discount': instance.discount,
      'discountPrice': instance.discountPrice,
      'currency': instance.currency,
      'prices': instance.prices,
      'count': instance.count,
      'type': instance.type,
      'isDigitalOnly': instance.isDigitalOnly,
      'createdAt': instance.createdAt,
      'credit': instance.credit,
      'courseId': instance.courseId,
      'isExam': instance.isExam,
      'isPremium': instance.isPremium,
      'digitalItem': instance.digitalItem,
      'category': instance.category,
      'target': instance.target,
      'subject': instance.subject,
    };

DigitalItem _$DigitalItemFromJson(Map<String, dynamic> json) => DigitalItem(
      id: json['id'] as int,
      price: (json['price'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
      discountPrice: (json['discountPrice'] as num).toDouble(),
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$DigitalItemToJson(DigitalItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'price': instance.price,
      'discount': instance.discount,
      'discountPrice': instance.discountPrice,
      'currency': instance.currency,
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
