// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'latest_invoice_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LatestInvoiceInfoResponse _$LatestInvoiceInfoResponseFromJson(
        Map<String, dynamic> json) =>
    LatestInvoiceInfoResponse(
      id: json['id'] as int,
      userId: json['userId'] as int,
      schoolId: json['schoolId'] as int,
      distributorId: json['distributorId'] as int,
      total: json['total'] as String,
      paymentId: json['paymentId'] as int,
      paymentType: json['paymentType'] as String,
      invoiceNo: json['invoiceNo'] as String,
      status: json['status'] as String,
      type: json['type'] as String,
      currency: json['currency'] as String,
      shippingAddress_1: json['shippingAddress_1'] as String,
      shippingAddress_2: json['shippingAddress_2'] as String,
      shippingCountry: json['shippingCountry'] as String,
      shippingRegion: json['shippingRegion'] as String,
      shippingCity: json['shippingCity'] as String,
      shippingZip: json['shippingZip'] as String,
      shippingName: json['shippingName'] as String,
      shippingEmail: json['shippingEmail'] as String,
      shippingPhone: json['shippingPhone'] as String,
      billingAddress_1: json['billingAddress_1'] as String,
      billingAddress_2: json['billingAddress_2'] as String,
      billingCountry: json['billingCountry'] as String,
      billingRegion: json['billingRegion'] as String,
      billingCity: json['billingCity'] as String,
      billingZip: json['billingZip'] as String,
      billingName: json['billingName'] as String,
      billingEmail: json['billingEmail'] as String,
      billingPhone: json['billingPhone'] as String,
      notes: json['notes'] as String?,
      meta: json['meta'] as String?,
      createdAt: json['createdAt'] as String,
      authorizedAt: json['authorizedAt'] == null
          ? null
          : DateTime.parse(json['authorizedAt'] as String),
      declinedAt: json['declinedAt'] == null
          ? null
          : DateTime.parse(json['declinedAt'] as String),
      items: (json['items'] as List<dynamic>)
          .map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
      distributor: json['distributor'] as String?,
      pdfUrl: json['pdfUrl'] as String,
    );

Map<String, dynamic> _$LatestInvoiceInfoResponseToJson(
        LatestInvoiceInfoResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'schoolId': instance.schoolId,
      'distributorId': instance.distributorId,
      'total': instance.total,
      'paymentId': instance.paymentId,
      'paymentType': instance.paymentType,
      'invoiceNo': instance.invoiceNo,
      'status': instance.status,
      'type': instance.type,
      'currency': instance.currency,
      'shippingAddress_1': instance.shippingAddress_1,
      'shippingAddress_2': instance.shippingAddress_2,
      'shippingCountry': instance.shippingCountry,
      'shippingRegion': instance.shippingRegion,
      'shippingCity': instance.shippingCity,
      'shippingZip': instance.shippingZip,
      'shippingName': instance.shippingName,
      'shippingEmail': instance.shippingEmail,
      'shippingPhone': instance.shippingPhone,
      'billingAddress_1': instance.billingAddress_1,
      'billingAddress_2': instance.billingAddress_2,
      'billingCountry': instance.billingCountry,
      'billingRegion': instance.billingRegion,
      'billingCity': instance.billingCity,
      'billingZip': instance.billingZip,
      'billingName': instance.billingName,
      'billingEmail': instance.billingEmail,
      'billingPhone': instance.billingPhone,
      'notes': instance.notes,
      'meta': instance.meta,
      'createdAt': instance.createdAt,
      'authorizedAt': instance.authorizedAt?.toIso8601String(),
      'declinedAt': instance.declinedAt?.toIso8601String(),
      'items': instance.items,
      'distributor': instance.distributor,
      'pdfUrl': instance.pdfUrl,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      id: json['id'] as int,
      transactionId: json['transactionId'] as int,
      itemId: json['itemId'] as int,
      isInvoice: json['isInvoice'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as String,
      discount: json['discount'] as String,
      totalPrice: json['totalPrice'] as String,
      quantity: json['quantity'] as int,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'transactionId': instance.transactionId,
      'itemId': instance.itemId,
      'isInvoice': instance.isInvoice,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'discount': instance.discount,
      'totalPrice': instance.totalPrice,
      'quantity': instance.quantity,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
