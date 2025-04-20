import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "add_to_card_response.g.dart";

@JsonSerializable()
class AddToCardResponse extends Data {
  AddToCardResponse({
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

  factory AddToCardResponse.fromJson(Map<String, dynamic> json) =>
      _$AddToCardResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$AddToCardResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$AddToCardResponseFromJson(json);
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
  late final double price;
  late final double discount;
  late final int discountPrice;
  late final int count;
  late final String type;
  late final String createdAt;
  late final int credit;
  late final int? courseId;
  late final Category category;
  late final Target target;
  late final Subject subject;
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
class Subject {
  Subject({
    required this.id,
    required this.title,
  });
  late final int id;
  late final String title;

  factory Subject.fromJson(Map<String, dynamic> json) =>
      _$SubjectFromJson(json);
  Map<String, dynamic> toJson() => _$SubjectToJson(this);
}
