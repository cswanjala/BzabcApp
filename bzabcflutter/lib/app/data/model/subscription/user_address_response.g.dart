// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_address_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserAddressResponse _$UserAddressResponseFromJson(Map<String, dynamic> json) =>
    UserAddressResponse(
      billingAddress: BillingAddress.fromJson(
          json['billingAddress'] as Map<String, dynamic>),
      shippingAddress: json['shippingAddress'] as List<dynamic>,
    );

Map<String, dynamic> _$UserAddressResponseToJson(
        UserAddressResponse instance) =>
    <String, dynamic>{
      'billingAddress': instance.billingAddress,
      'shippingAddress': instance.shippingAddress,
    };

BillingAddress _$BillingAddressFromJson(Map<String, dynamic> json) =>
    BillingAddress(
      id: json['id'] as int,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      telephone: json['telephone'] as String,
      addressLine1: json['addressLine1'] as String,
      addressLine2: json['addressLine2'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
      country: json['country'] as String,
      countryName: json['countryName'] as String,
      zip: json['zip'] as String,
      type: json['type'] as int,
    );

Map<String, dynamic> _$BillingAddressToJson(BillingAddress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'telephone': instance.telephone,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'city': instance.city,
      'region': instance.region,
      'country': instance.country,
      'countryName': instance.countryName,
      'zip': instance.zip,
      'type': instance.type,
    };
