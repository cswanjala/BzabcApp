import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "search_store_items_response.g.dart";

@JsonSerializable()
class SearchStoreItemsResponse extends Data {
  final List<SearchStoreItemResponse> data;

  SearchStoreItemsResponse({required this.data});

  factory SearchStoreItemsResponse.fromJson(dynamic json) =>
      _$SearchStoreItemsResponseFromJson(json);
  @override
  fromJson(dynamic json) => _$SearchStoreItemsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SearchStoreItemsResponseToJson(this);
}

@JsonSerializable()
class SearchStoreItemResponse {
  SearchStoreItemResponse({
    required this.id,
    this.digitalItemId,
    this.age,
    this.videoLink,
    this.publisherId,
    this.publisher,
    this.currency,
    this.prices,
    this.isDigitalOnly,
    this.isExam,
    this.digitalItem,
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
    this.isPremium,
    required this.category,
    required this.target,
    required this.subject,
  });
  final int id;
  final int? digitalItemId;
  final int? publisherId;
  final int? age;
  final String? videoLink;
  final String? publisher;
  final String title;
  final String description;
  final String thumbnail;
  final num? price;
  final num? discount;
  final num? discountPrice;
  final String? currency;
  final Map<String, dynamic>? prices;
  final int? count;
  final String? type;
  final int? isDigitalOnly;
  final String? createdAt;
  final int? credit;
  final int? courseId;
  final int? isExam;
  final int? isPremium;
  final DigitalItem? digitalItem;
  final Category? category;
  final Target? target;
  final Subject? subject;
  factory SearchStoreItemResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchStoreItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SearchStoreItemResponseToJson(this);
}

@JsonSerializable()
class DigitalItem {
  final int id;
  final double price;
  final double discount;
  final double discountPrice;
  final String currency;

  DigitalItem(
      {required this.id,
      required this.price,
      required this.discount,
      required this.discountPrice,
      required this.currency});

  factory DigitalItem.fromJson(Map<String, dynamic> json) =>
      _$DigitalItemFromJson(json);
  Map<String, dynamic> toJson() => _$DigitalItemToJson(this);
}

@JsonSerializable()
class Category {
  Category({
    required this.id,
    required this.title,
  });
  final int id;
  final String title;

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
  final int id;
  final String title;

  factory Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);

  Map<String, dynamic> toJson() => _$TargetToJson(this);
}

@JsonSerializable()
class Subject {
  Subject({
    required this.id,
    required this.title,
  });
  final int id;
  final String title;

  factory Subject.fromJson(Map<String, dynamic> json) =>
      _$SubjectFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectToJson(this);
}

@JsonSerializable()
class Meta {
  Meta({
    required this.pagination,
  });
  final Pagination pagination;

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
  final int page;
  final int perPage;
  final int total;
  final int totalPages;

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
