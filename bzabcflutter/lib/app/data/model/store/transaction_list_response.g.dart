// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionListResponse _$TransactionListResponseFromJson(
        Map<String, dynamic> json) =>
    TransactionListResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              TransactionDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TransactionListResponseToJson(
        TransactionListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

TransactionDataResponse _$TransactionDataResponseFromJson(
        Map<String, dynamic> json) =>
    TransactionDataResponse(
      userId: json['userId'] as int?,
      total: json['total'] as int?,
      currency: json['currency'] as String?,
      paymentType: json['paymentType'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String?,
      authorizedAt: json['authorizedAt'] as String?,
      declinedAt: json['declinedAt'] as String?,
      invoiceNo: json['invoiceNo'] as String?,
      invoiceUrl: json['invoiceUrl'] as String?,
      isDeclined: json['isDeclined'] as bool?,
      isAuthorized: json['isAuthorized'] as bool?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TransactionDataResponseToJson(
        TransactionDataResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'total': instance.total,
      'currency': instance.currency,
      'paymentType': instance.paymentType,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'authorizedAt': instance.authorizedAt,
      'declinedAt': instance.declinedAt,
      'invoiceNo': instance.invoiceNo,
      'invoiceUrl': instance.invoiceUrl,
      'isDeclined': instance.isDeclined,
      'isAuthorized': instance.isAuthorized,
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      quantity: json['quantity'] as int?,
      itemId: json['itemId'] as int?,
      transactionId: json['transactionId'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      thumbnail: json['thumbnail'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      discount: json['discount'] as int?,
      totalPrice: json['totalPrice'] as int?,
      isFree: json['isFree'] as bool?,
      isDigitalOnly: json['isDigitalOnly'] as bool?,
      downloadUrl: json['downloadUrl'] as String?,
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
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
    };
