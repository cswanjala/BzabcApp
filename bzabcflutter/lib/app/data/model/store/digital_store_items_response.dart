import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "digital_store_items_response.g.dart";

@JsonSerializable()
class DigitalStoreItemsResponse extends Data {
  final List<DigitalStoreItemResponse> data;

  DigitalStoreItemsResponse(this.data);

  factory DigitalStoreItemsResponse.fromJson(Map<String, dynamic> json) =>
      _$DigitalStoreItemsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DigitalStoreItemsResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$DigitalStoreItemsResponseFromJson(json);
}

@JsonSerializable()
class DigitalStoreItemResponse {
  DigitalStoreItemResponse({
    required this.quantity,
    required this.itemId,
    required this.transactionId,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.price,
    required this.discount,
    required this.totalPrice,
    required this.isFree,
    required this.isDigitalOnly,
    required this.downloadUrl,
    required this.currency,
    required this.isReady,
    required this.createdAt,
  });
  final int quantity;
  final int itemId;
  final int transactionId;
  final String title;
  final String description;
  final String thumbnail;
  final String price;
  final String discount;
  final String totalPrice;
  final bool isFree;
  final bool isDigitalOnly;
  final String downloadUrl;
  final String currency;
  final bool isReady;
  final String createdAt;

  factory DigitalStoreItemResponse.fromJson(Map<String, dynamic> json) =>
      _$DigitalStoreItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DigitalStoreItemResponseToJson(this);
}
