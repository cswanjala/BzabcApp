import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'user_address_response.g.dart';

@JsonSerializable()
class UserAddressResponse extends Data {
  UserAddressResponse({
    required this.billingAddress,
    required this.shippingAddress,
  });
  final BillingAddress billingAddress;
  final List<dynamic> shippingAddress;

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
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String telephone;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String region;
  final String country;
  final String countryName;
  final String zip;
  final int type;

  factory BillingAddress.fromJson(Map<String, dynamic> json) =>
      _$BillingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$BillingAddressToJson(this);
}
