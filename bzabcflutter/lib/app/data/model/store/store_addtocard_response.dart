import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/store/add_to_card_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "store_addtocard_response.g.dart";

@JsonSerializable()
class StoreAddToCardResponse extends Data {
  int? id;
  StoreItem? storeItem;
  int? count;
  String? invoiceNo;
  bool? isInvoice;
  String? classroom;

  StoreAddToCardResponse(
      {this.id,
      this.storeItem,
      this.count,
      this.invoiceNo,
      this.isInvoice,
      this.classroom});

  factory StoreAddToCardResponse.fromJson(Map<String, dynamic> json) =>
      _$StoreAddToCardResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StoreAddToCardResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$StoreAddToCardResponseFromJson(json);
}
