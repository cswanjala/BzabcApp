import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part "checkout_billing_address_response.g.dart";

@JsonSerializable()
class CheckoutBillingAddressResponse extends Data {
  CheckoutBillingAddressResponse({
    required this.billingAddress,
    required this.shippingAddress,
  });
  late final BillingAddress billingAddress;
  late final ShippingAddress shippingAddress;

  factory CheckoutBillingAddressResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckoutBillingAddressResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CheckoutBillingAddressResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) =>
      _$CheckoutBillingAddressResponseFromJson(json);
}

@JsonSerializable()
class BillingAddress {
  BillingAddress({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.telephone,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.region,
    required this.country,
    required this.zip,
    required this.type,
  });
  late final String firstName;
  late final String lastName;
  late final String email;
  late final String telephone;
  late final String addressLine1;
  late final String addressLine2;
  late final String city;
  late final String region;
  late final String country;
  late final String zip;
  late final int type;

  factory BillingAddress.fromJson(Map<String, dynamic> json) =>
      _$BillingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$BillingAddressToJson(this);
}

@JsonSerializable()
class ShippingAddress {
  ShippingAddress({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.telephone,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.region,
    required this.country,
    required this.zip,
    required this.type,
  });
  late final String firstName;
  late final String lastName;
  late final String email;
  late final String telephone;
  late final String addressLine1;
  late final String addressLine2;
  late final String city;
  late final String region;
  late final String country;
  late final String zip;
  late final int type;

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      _$ShippingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$ShippingAddressToJson(this);
}
