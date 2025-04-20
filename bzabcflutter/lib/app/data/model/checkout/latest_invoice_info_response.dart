import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part "latest_invoice_info_response.g.dart";

@JsonSerializable()
class LatestInvoiceInfoResponse extends Data {
  LatestInvoiceInfoResponse({
    required this.id,
    required this.userId,
    required this.schoolId,
    required this.distributorId,
    required this.total,
    required this.paymentId,
    required this.paymentType,
    required this.invoiceNo,
    required this.status,
    required this.type,
    required this.currency,
    required this.shippingAddress_1,
    required this.shippingAddress_2,
    required this.shippingCountry,
    required this.shippingRegion,
    required this.shippingCity,
    required this.shippingZip,
    required this.shippingName,
    required this.shippingEmail,
    required this.shippingPhone,
    required this.billingAddress_1,
    required this.billingAddress_2,
    required this.billingCountry,
    required this.billingRegion,
    required this.billingCity,
    required this.billingZip,
    required this.billingName,
    required this.billingEmail,
    required this.billingPhone,
    this.notes,
    this.meta,
    required this.createdAt,
    this.authorizedAt,
    this.declinedAt,
    required this.items,
    this.distributor,
    required this.pdfUrl,
  });
  late final int id;
  late final int userId;
  late final int schoolId;
  late final int distributorId;
  late final String total;
  late final int paymentId;
  late final String paymentType;
  late final String invoiceNo;
  late final String status;
  late final String type;
  late final String currency;
  late final String shippingAddress_1;
  late final String shippingAddress_2;
  late final String shippingCountry;
  late final String shippingRegion;
  late final String shippingCity;
  late final String shippingZip;
  late final String shippingName;
  late final String shippingEmail;
  late final String shippingPhone;
  late final String billingAddress_1;
  late final String billingAddress_2;
  late final String billingCountry;
  late final String billingRegion;
  late final String billingCity;
  late final String billingZip;
  late final String billingName;
  late final String billingEmail;
  late final String billingPhone;
  late final String? notes;
  late final String? meta;
  late final String createdAt;
  late final DateTime? authorizedAt;
  late final DateTime? declinedAt;
  late final List<Items> items;
  late final String? distributor;
  late final String pdfUrl;

  factory LatestInvoiceInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$LatestInvoiceInfoResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LatestInvoiceInfoResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) =>
      _$LatestInvoiceInfoResponseFromJson(json);
}

@JsonSerializable()
class Items {
  Items({
    required this.id,
    required this.transactionId,
    required this.itemId,
    required this.isInvoice,
    required this.title,
    required this.description,
    required this.price,
    required this.discount,
    required this.totalPrice,
    required this.quantity,
    required this.createdAt,
    required this.updatedAt,
  });
  late final int id;
  late final int transactionId;
  late final int itemId;
  late final int isInvoice;
  late final String title;
  late final String description;
  late final String price;
  late final String discount;
  late final String totalPrice;
  late final int quantity;
  late final String createdAt;
  late final String updatedAt;

  factory Items.fromJson(Map<String, dynamic> json) => _$ItemsFromJson(json);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);
}
