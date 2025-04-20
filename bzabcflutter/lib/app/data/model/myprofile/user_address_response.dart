import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part "user_address_response.g.dart";

@JsonSerializable()
class UserAddressResponse extends Data {
  UserAddressResponse({
    required this.billingAddress,
    required this.shippingAddress,
  });
  late final BillingAddress billingAddress;
  late final List<dynamic> shippingAddress;

  factory UserAddressResponse.fromJson(Map<String, dynamic> json) =>
      _$UserAddressResponseFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserAddressResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$UserAddressResponseFromJson(json);
}

@JsonSerializable()
class BillingAddress {
  BillingAddress({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.telephone,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.region,
    required this.country,
    required this.countryName,
    required this.zip,
    required this.type,
  });
  late final int id;
  late final String firstName;
  late final String lastName;
  late final String email;
  late final String telephone;
  late final String addressLine1;
  late final String addressLine2;
  late final String city;
  late final String region;
  late final String country;
  late final String countryName;
  late final String zip;
  late final int type;

  factory BillingAddress.fromJson(Map<String, dynamic> json) =>
      _$BillingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$BillingAddressToJson(this);
}
