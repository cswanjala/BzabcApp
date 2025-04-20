import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'shopping_card_info_response.g.dart';

@JsonSerializable()
class ShoppingCardInfoResponse extends Data {
  ShoppingCardInfoResponse({
    required this.id,
    required this.storeItem,
    required this.count,
    required this.invoiceNo,
    required this.isInvoice,
    this.classroom,
  });
  late final int id;
  late final StoreItem storeItem;
  late final int count;
  late final String invoiceNo;
  late final bool isInvoice;
  late final String? classroom;

  factory ShoppingCardInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$ShoppingCardInfoResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShoppingCardInfoResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$ShoppingCardInfoResponseFromJson(json);
}

@JsonSerializable()
class StoreItem {
  StoreItem({
    required this.id,
    this.age,
    this.videoLink,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.price,
    required this.discount,
    required this.discountPrice,
    required this.count,
    required this.type,
    required this.createdAt,
    required this.credit,
    this.courseId,
    required this.category,
    required this.target,
    required this.subject,
    this.courses,
  });
  late final int id;
  late final int? age;
  late final String? videoLink;
  late final String title;
  late final String description;
  late final String thumbnail;
  late final String price;
  late final String discount;
  late final double discountPrice;
  late final int count;
  late final String type;
  late final String createdAt;
  late final int credit;
  late final String? courseId;
  late final Category category;
  late final Target target;
  late final List<dynamic> subject;
  late final String? courses;

  factory StoreItem.fromJson(Map<String, dynamic> json) =>
      _$StoreItemFromJson(json);

  Map<String, dynamic> toJson() => _$StoreItemToJson(this);
}

@JsonSerializable()
class Category {
  Category({
    required this.id,
    required this.title,
  });
  late final int id;
  late final String title;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class Target {
  Target({
    required this.id,
    required this.title,
  });
  late final int id;
  late final String title;

  factory Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);

  Map<String, dynamic> toJson() => _$TargetToJson(this);
}

@JsonSerializable()
class Meta {
  Meta({
    required this.pagination,
  });
  late final Pagination pagination;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  Map<String, dynamic> toJson() => _$MetaToJson(this);
}

@JsonSerializable()
class Pagination {
  Pagination({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
  });
  late final int page;
  late final int perPage;
  late final int total;
  late final int totalPages;

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
