
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'transaction_list_response.g.dart';

@JsonSerializable()
class TransactionListResponse extends Data {
  List<TransactionDataResponse> data;
  TransactionListResponse({required this.data});

  factory TransactionListResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionListResponseFromJson(json);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$TransactionListResponseFromJson(json);

  @override
  toJson() => _$TransactionListResponseToJson(this);
}

@JsonSerializable()
class TransactionDataResponse {
  int? userId;
  int? total;
  String? currency;
  String? paymentType;
  String? status;
  String? createdAt;
  String? authorizedAt;
  String? declinedAt;
  String? invoiceNo;
  String? invoiceUrl;
  bool? isDeclined;
  bool? isAuthorized;
  List<Items>? items;

  TransactionDataResponse(
      {this.userId,
      this.total,
      this.currency,
      this.paymentType,
      this.status,
      this.createdAt,
      this.authorizedAt,
      this.declinedAt,
      this.invoiceNo,
      this.invoiceUrl,
      this.isDeclined,
      this.isAuthorized,
      this.items});

  factory TransactionDataResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionDataResponseFromJson(json);

  toJson() => _$TransactionDataResponseToJson(this);
}

@JsonSerializable()
class Items {
  int? quantity;
  int? itemId;
  int? transactionId;
  String? title;
  String? description;
  String? thumbnail;
  double? price;
  int? discount;
  int? totalPrice;
  bool? isFree;
  bool? isDigitalOnly;
  String? downloadUrl;
  String? currency;

  Items(
      {this.quantity,
      this.itemId,
      this.transactionId,
      this.title,
      this.description,
      this.thumbnail,
      this.price,
      this.discount,
      this.totalPrice,
      this.isFree,
      this.isDigitalOnly,
      this.downloadUrl,
      this.currency});

  factory Items.fromJson(Map<String, dynamic> json) => _$ItemsFromJson(json);

  toJson() => _$ItemsToJson(this);
}
