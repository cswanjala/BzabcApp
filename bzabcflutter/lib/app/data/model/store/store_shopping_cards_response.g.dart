// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_shopping_cards_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreShoppingCardsResponse _$StoreShoppingCardsResponseFromJson(
        Map<String, dynamic> json) =>
    StoreShoppingCardsResponse(
      (json['data'] as List<dynamic>)
          .map((e) =>
              StoreShoppingCardResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoreShoppingCardsResponseToJson(
        StoreShoppingCardsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

StoreShoppingCardResponse _$StoreShoppingCardResponseFromJson(
        Map<String, dynamic> json) =>
    StoreShoppingCardResponse(
      id: json['id'] as int?,
      storeItem: json['storeItem'] == null
          ? null
          : StoreItem.fromJson(json['storeItem'] as Map<String, dynamic>),
      count: json['count'] as int?,
      invoiceNo: json['invoiceNo'] as String?,
      isInvoice: json['isInvoice'] as bool?,
      classroom: json['classroom'],
    );

Map<String, dynamic> _$StoreShoppingCardResponseToJson(
        StoreShoppingCardResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeItem': instance.storeItem,
      'count': instance.count,
      'invoiceNo': instance.invoiceNo,
      'isInvoice': instance.isInvoice,
      'classroom': instance.classroom,
    };

StoreItem _$StoreItemFromJson(Map<String, dynamic> json) => StoreItem(
      id: json['id'] as int?,
      age: json['age'] as int?,
      videoLink: json['videoLink'] as String?,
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
          : Category.fromJson(json['category'] as Map<String, dynamic>),
      target: json['target'] == null
          ? null
          : Category.fromJson(json['target'] as Map<String, dynamic>),
      subject: json['subject'] as List<dynamic>?,
      courses: json['courses'],
    );

Map<String, dynamic> _$StoreItemToJson(StoreItem instance) => <String, dynamic>{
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

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: json['id'] as int?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
