// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publisher_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublisherResponse _$PublisherResponseFromJson(Map<String, dynamic> json) =>
    PublisherResponse(
      id: json['id'],
      name: json['name'] as String?,
      img: json['img'],
    );

Map<String, dynamic> _$PublisherResponseToJson(PublisherResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
    };
