// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_billing_address_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutBillingAddressResponse _$CheckoutBillingAddressResponseFromJson(
        Map<String, dynamic> json) =>
    CheckoutBillingAddressResponse(
      billingAddress: BillingAddress.fromJson(
          json['billingAddress'] as Map<String, dynamic>),
      shippingAddress: ShippingAddress.fromJson(
          json['shippingAddress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CheckoutBillingAddressResponseToJson(
        CheckoutBillingAddressResponse instance) =>
    <String, dynamic>{
      'billingAddress': instance.billingAddress,
      'shippingAddress': instance.shippingAddress,
    };

BillingAddress _$BillingAddressFromJson(Map<String, dynamic> json) =>
    BillingAddress(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      telephone: json['telephone'] as String,
      addressLine1: json['addressLine1'] as String,
      addressLine2: json['addressLine2'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
      country: json['country'] as String,
      zip: json['zip'] as String,
      type: json['type'] as int,
    );

Map<String, dynamic> _$BillingAddressToJson(BillingAddress instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'telephone': instance.telephone,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'city': instance.city,
      'region': instance.region,
      'country': instance.country,
      'zip': instance.zip,
      'type': instance.type,
    };

ShippingAddress _$ShippingAddressFromJson(Map<String, dynamic> json) =>
    ShippingAddress(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      telephone: json['telephone'] as String,
      addressLine1: json['addressLine1'] as String,
      addressLine2: json['addressLine2'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
      country: json['country'] as String,
      zip: json['zip'] as String,
      type: json['type'] as int,
    );

Map<String, dynamic> _$ShippingAddressToJson(ShippingAddress instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'telephone': instance.telephone,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'city': instance.city,
      'region': instance.region,
      'country': instance.country,
      'zip': instance.zip,
      'type': instance.type,
    };
