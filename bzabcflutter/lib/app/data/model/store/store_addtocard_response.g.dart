// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_addtocard_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreAddToCardResponse _$StoreAddToCardResponseFromJson(
        Map<String, dynamic> json) =>
    StoreAddToCardResponse(
      id: json['id'] as int?,
      storeItem: json['storeItem'] == null
          ? null
          : StoreItem.fromJson(json['storeItem'] as Map<String, dynamic>),
      count: json['count'] as int?,
      invoiceNo: json['invoiceNo'] as String?,
      isInvoice: json['isInvoice'] as bool?,
      classroom: json['classroom'] as String?,
    );

Map<String, dynamic> _$StoreAddToCardResponseToJson(
        StoreAddToCardResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeItem': instance.storeItem,
      'count': instance.count,
      'invoiceNo': instance.invoiceNo,
      'isInvoice': instance.isInvoice,
      'classroom': instance.classroom,
    };
