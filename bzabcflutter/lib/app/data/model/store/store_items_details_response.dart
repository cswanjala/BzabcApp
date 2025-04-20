import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "store_items_details_response.g.dart";

@JsonSerializable()
class StoreItemsDetailsResponse extends Data {
  StoreItemsDetailsResponse({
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
  late final int discountPrice;
  late final int count;
  late final String type;
  late final String createdAt;
  late final int credit;
  late final String? courseId;
  late final Category category;
  late final Target target;
  late final Subject subject;
  late final String? courses;

  factory StoreItemsDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$StoreItemsDetailsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StoreItemsDetailsResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) =>
      _$StoreItemsDetailsResponseFromJson(json);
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
