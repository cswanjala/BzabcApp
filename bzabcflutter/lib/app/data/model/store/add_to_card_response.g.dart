// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_to_card_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddToCardResponse _$AddToCardResponseFromJson(Map<String, dynamic> json) =>
    AddToCardResponse(
      id: json['id'] as int,
      storeItem: StoreItem.fromJson(json['storeItem'] as Map<String, dynamic>),
      count: json['count'] as int,
      invoiceNo: json['invoiceNo'] as String,
      isInvoice: json['isInvoice'] as bool,
      classroom: json['classroom'] as String?,
    );

Map<String, dynamic> _$AddToCardResponseToJson(AddToCardResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeItem': instance.storeItem,
      'count': instance.count,
      'invoiceNo': instance.invoiceNo,
      'isInvoice': instance.isInvoice,
      'classroom': instance.classroom,
    };

StoreItem _$StoreItemFromJson(Map<String, dynamic> json) => StoreItem(
      id: json['id'] as int,
      age: json['age'] as int?,
      videoLink: json['videoLink'] as String?,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnail: json['thumbnail'] as String,
      price: (json['price'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
      discountPrice: json['discountPrice'] as int,
      count: json['count'] as int,
      type: json['type'] as String,
      createdAt: json['createdAt'] as String,
      credit: json['credit'] as int,
      courseId: json['courseId'] as int?,
      category: Category.fromJson(json['category'] as Map<String, dynamic>),
      target: Target.fromJson(json['target'] as Map<String, dynamic>),
      subject: Subject.fromJson(json['subject'] as Map<String, dynamic>),
      courses: json['courses'] as String?,
    );

Map<String, dynamic> _$StoreItemToJson(StoreItem instance) => <String, dynamic>{
      'id': instance.id,
      'age': instance.age,
      'videoLink': instance.videoLink,
      'title': instance.title,
      'description': instance.description,
      'thumbnail': instance.thumbnail,
      'price': instance.price,
      'discount': instance.discount,
      'discountPrice': instance.discountPrice,
      'count': instance.count,
      'type': instance.type,
      'createdAt': instance.createdAt,
      'credit': instance.credit,
      'courseId': instance.courseId,
      'category': instance.category,
      'target': instance.target,
      'subject': instance.subject,
      'courses': instance.courses,
    };

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: json['id'] as int,
      title: json['title'] as String,
    );

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

Target _$TargetFromJson(Map<String, dynamic> json) => Target(
      id: json['id'] as int,
      title: json['title'] as String,
    );

Map<String, dynamic> _$TargetToJson(Target instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

Subject _$SubjectFromJson(Map<String, dynamic> json) => Subject(
      id: json['id'] as int,
      title: json['title'] as String,
    );

Map<String, dynamic> _$SubjectToJson(Subject instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
