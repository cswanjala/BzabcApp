import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "store_shopping_cards_response.g.dart";

@JsonSerializable()
class StoreShoppingCardsResponse extends Data {
  final List<StoreShoppingCardResponse> data;

  StoreShoppingCardsResponse(this.data);

  factory StoreShoppingCardsResponse.fromJson(json) =>
      _$StoreShoppingCardsResponseFromJson(json);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$StoreShoppingCardsResponseFromJson(json);

  @override
  toJson() => _$StoreShoppingCardsResponseToJson(this);
}

@JsonSerializable()
class StoreShoppingCardResponse {
  StoreShoppingCardResponse({
    this.id,
    this.storeItem,
    this.count,
    this.invoiceNo,
    this.isInvoice,
    this.classroom,
  });

  int? id;
  StoreItem? storeItem;
  int? count;
  String? invoiceNo;
  bool? isInvoice;
  dynamic classroom;

  factory StoreShoppingCardResponse.fromJson(Map<String, dynamic> json) =>
      _$StoreShoppingCardResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StoreShoppingCardResponseToJson(this);

  fromJson(Map<String, dynamic> json) =>
      _$StoreShoppingCardResponseFromJson(json);
}

@JsonSerializable()
class StoreItem {
  StoreItem({
    this.id,
    this.age,
    this.videoLink,
    this.title,
    this.description,
    this.thumbnail,
    this.price,
    this.discount,
    this.discountPrice,
    this.count,
    this.type,
    this.createdAt,
    this.credit,
    this.courseId,
    this.category,
    this.target,
    this.subject,
    this.courses,
  });

  int? id;
  int? age;
  String? videoLink;
  String? title;
  String? description;
  String? thumbnail;
  String? price;
  String? discount;
  double? discountPrice;
  int? count;
  String? type;
  DateTime? createdAt;
  int? credit;
  dynamic courseId;
  Category? category;
  Category? target;
  List<dynamic>? subject;
  dynamic courses;

  factory StoreItem.fromJson(Map<String, dynamic> json) =>
      _$StoreItemFromJson(json);

  Map<String, dynamic> toJson() => _$StoreItemToJson(this);
}

@JsonSerializable()
class Category {
  Category({
    this.id,
    this.title,
  });

  int? id;
  String? title;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
