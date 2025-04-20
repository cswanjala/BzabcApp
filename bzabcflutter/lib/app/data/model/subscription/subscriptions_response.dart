import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'subscriptions_response.g.dart';

@JsonSerializable()
class SubscriptionsResponse extends Data {
  List<SubscriptionResponse> data;

  SubscriptionsResponse({required this.data});

  factory SubscriptionsResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SubscriptionsResponseToJson(this);
  @override
  fromJson(Map<String, dynamic> json) => _$SubscriptionsResponseFromJson(json);
}

@JsonSerializable()
class SubscriptionResponse {
  int id;
  String title;
  String priceMonthly;
  String priceYearly;
  int? discount;
  String? bonuses;
  String currency;
  String appleIdMonthly;
  String appleIdYearly;
  String googleIdMonthly;
  String googleIdYearly;
  int allowedCourses;
  int allowedStudents;
  Map<String, int>? trialDays;
  String? createdAt;

  SubscriptionResponse(
      {required this.id,
      required this.title,
      required this.priceMonthly,
      required this.priceYearly,
      this.discount,
      this.bonuses,
      required this.currency,
      required this.appleIdMonthly,
      required this.appleIdYearly,
      required this.googleIdMonthly,
      required this.googleIdYearly,
      required this.allowedCourses,
      required this.allowedStudents,
      this.trialDays,
      this.createdAt});

  factory SubscriptionResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionResponseToJson(this);

  fromJson(Map<String, dynamic> json) => _$SubscriptionResponseFromJson(json);
}
