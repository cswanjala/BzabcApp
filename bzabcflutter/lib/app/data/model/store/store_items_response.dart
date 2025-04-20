import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "store_items_response.g.dart";

@JsonSerializable()
class StoreItemsResponse extends Data {
  StoreItemsResponse({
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
  dynamic age;
  dynamic videoLink;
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
  StoreItemsCategory? category;
  StoreItemsCategory? target;
  List<dynamic>? subject;
  dynamic courses;

  factory StoreItemsResponse.fromJson(Map<String, dynamic> json) =>
      _$StoreItemsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StoreItemsResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) => _$StoreItemsResponseFromJson(json);
}

@JsonSerializable()
class StoreItemsCategory {
  StoreItemsCategory({
    this.id,
    this.title,
  });

  int? id;
  String? title;

  factory StoreItemsCategory.fromJson(Map<String, dynamic> json) =>
      _$StoreItemsCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$StoreItemsCategoryToJson(this);
}
