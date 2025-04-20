import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'subscriptions_enrollment_autoguide_response.g.dart';

@JsonSerializable()
class SubscriptionEnrollmentAutoguidResponse extends Data {
  int? id;
  bool? autoguide;

  SubscriptionEnrollmentAutoguidResponse({
    this.id,
    this.autoguide,
  });

  factory SubscriptionEnrollmentAutoguidResponse.fromJson(
          Map<String, dynamic> json) =>
      _$SubscriptionEnrollmentAutoguidResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() =>
      _$SubscriptionEnrollmentAutoguidResponseToJson(this);
  @override
  @override
  fromJson(dynamic json) =>
      _$SubscriptionEnrollmentAutoguidResponseFromJson(json);
}
