// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_store_items_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DigitalStoreItemsResponse _$DigitalStoreItemsResponseFromJson(
        Map<String, dynamic> json) =>
    DigitalStoreItemsResponse(
      (json['data'] as List<dynamic>)
          .map((e) =>
              DigitalStoreItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DigitalStoreItemsResponseToJson(
        DigitalStoreItemsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

DigitalStoreItemResponse _$DigitalStoreItemResponseFromJson(
        Map<String, dynamic> json) =>
    DigitalStoreItemResponse(
      quantity: json['quantity'] as int,
      itemId: json['itemId'] as int,
      transactionId: json['transactionId'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnail: json['thumbnail'] as String,
      price: json['price'] as String,
      discount: json['discount'] as String,
      totalPrice: json['totalPrice'] as String,
      isFree: json['isFree'] as bool,
      isDigitalOnly: json['isDigitalOnly'] as bool,
      downloadUrl: json['downloadUrl'] as String,
      currency: json['currency'] as String,
      isReady: json['isReady'] as bool,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$DigitalStoreItemResponseToJson(
        DigitalStoreItemResponse instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'itemId': instance.itemId,
      'transactionId': instance.transactionId,
      'title': instance.title,
      'description': instance.description,
      'thumbnail': instance.thumbnail,
      'price': instance.price,
      'discount': instance.discount,
      'totalPrice': instance.totalPrice,
      'isFree': instance.isFree,
      'isDigitalOnly': instance.isDigitalOnly,
      'downloadUrl': instance.downloadUrl,
      'currency': instance.currency,
      'isReady': instance.isReady,
      'createdAt': instance.createdAt,
    };
